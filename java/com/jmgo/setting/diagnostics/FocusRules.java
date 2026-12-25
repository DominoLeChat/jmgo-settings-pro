package com.jmgo.setting.diagnostics;

/**
 * When to refocus because the lens warmed up or cooled down. JMGO's autofocus app already aims at a position that
 * depends on the lens temperature, but its own check compares two readings 20 s apart, so it misses slow changes, and
 * nothing refocuses at a start unless the distance to the wall changed by more than 10 %. That distance is a single
 * measure, so someone standing in front at that moment gets the focus. Here the lens moves only after a series of
 * measures that agree, and never for something closer than the wall.
 */
final class FocusRules {
    /** Lens temperature, motor steps: TEMP_OFFSET of KD11CN in firmware 1.1.52.6. */
    private static final int[][] STEPS={{20,0},{25,30},{30,60},{35,100},{40,130},{45,150},{50,170},{55,190},{60,210}};
    /** Zoom ratio at which the table applies as is, other end of the range, and factor there. */
    private static final double TELE=1.7, WIDE=0.88, WIDE_FACTOR=2.5;
    /** JMGO ignores 16 steps. While a film plays, wait for twice as much. */
    static final double START_STEPS=16, RUN_STEPS=32;
    static final long SETTLE=45000, EVERY=300000, AWAY=600000;

    /** JMGO's own margin at a start: a distance within 10 % of the last one is the same wall. */
    static final double SAME_WALL=0.1;
    /** One series: measures a second apart, how many may be wrong, and how close to the median the others must be. */
    static final int READINGS=15, WRONG=2;
    static final double AGREE=0.03;
    /** JMGO's keystone also stores a distance around a start, without focusing: do not take it for a focus. */
    private static final long KEYSTONE=120000;

    enum Act { NONE, REMEMBER, CHECK }
    enum Wall { SAME, FARTHER, CLOSER, UNSURE }

    private double reference;
    private int manual;
    private long awake=-1, last=-1, focused=-1;
    private boolean started, starting, atStart, asked, drifted;

    /** @param reference lens temperature at the last known focus, NaN if none. @param manual manual steps seen then. */
    FocusRules(double reference,int manual) { this.reference=reference; this.manual=manual; }

    static boolean valid(double lens) { return lens>-10 && lens<80; }

    static double steps(double lens) {
        if (lens<=STEPS[0][0]) return STEPS[0][1];
        for (int i=1;i<STEPS.length;i++) {
            if (lens>=STEPS[i][0]) continue;
            int[] a=STEPS[i-1], b=STEPS[i];
            return a[1]+(lens-a[0])*(b[1]-a[1])/(b[0]-a[0]);
        }
        return STEPS[STEPS.length-1][1];
    }

    /** The same temperature change blurs a wide picture more. Unknown zoom: no correction. */
    static double factor(double ratio) {
        if (!(ratio>=0.5 && ratio<=2.5)) return 1;
        return 1+(WIDE_FACTOR-1)*Math.min(1,Math.abs(ratio-TELE)/(TELE-WIDE));
    }

    static boolean readable(int distance) { return distance>150 && distance<=5000; }

    /** Median of a series, 0 unless nearly all measures are readable and agree with it. */
    static int median(int[] series) {
        int[] ok=new int[series.length];
        int n=0;
        for (int d:series) if (readable(d)) ok[n++]=d;
        if (series.length<READINGS || n<series.length-WRONG) return 0;
        ok=java.util.Arrays.copyOf(ok,n);
        java.util.Arrays.sort(ok);
        int median=ok[n/2], agree=0;
        for (int d:ok) if (Math.abs(d-median)<=median*AGREE) agree++;
        return agree>=series.length-WRONG ? median : 0;
    }

    /**
     * A person can only shorten the distance. So farther than the last focus means that the projector moved, or that
     * the last focus was made on someone. Closer can be a person sitting still: never focus on that.
     */
    static Wall wall(int distance,int wall) {
        if (!readable(distance) || wall<=0) return Wall.UNSURE;
        if (distance<wall*(1-SAME_WALL)) return Wall.CLOSER;
        return distance>wall*(1+SAME_WALL) ? Wall.FARTHER : Wall.SAME;
    }

    /**
     * @param start the projector was off or asleep before the first sample of this process
     * @param steps manual focus steps since the last autofocus, 0 right after an autofocus
     * @param seen one measure against the distance of the last focus
     * REMEMBER asks to store reference() and manual(). CHECK asks for a series of measures, then needed().
     */
    Act sample(long now,double lens,double ratio,int steps,boolean start,Wall seen) {
        boolean first=last<0;
        if (first ? start : now-last>AWAY) { started=starting=true; atStart=false; awake=now; }
        else if (first) awake=now-SETTLE;
        last=now;
        if (!valid(lens)) return Act.NONE;
        if (asked) {
            if (steps==0 || steps==manual) return Act.CHECK;
            asked=false; // focused by hand in the meantime
        }
        if (!valid(reference)) {
            reference=lens;
            manual=steps;
            starting=false;
            return Act.REMEMBER;
        }
        // A new manual setting is right for the present temperature. Keep it until the next start.
        if (steps!=manual) {
            manual=steps;
            if (steps!=0) {
                reference=lens;
                starting=false;
                return Act.REMEMBER;
            }
        }
        if (now-awake<SETTLE) return Act.NONE;
        double drift=Math.abs(steps(lens)-steps(reference))*factor(ratio);
        if (starting) {
            starting=false;
            drifted=drift>START_STEPS;
            atStart=drifted || seen!=Wall.SAME;
            return atStart ? Act.CHECK : Act.NONE;
        }
        drifted=drift>RUN_STEPS;
        if (manual!=0 || !drifted && seen!=Wall.FARTHER || focused>=0 && now-focused<EVERY) return Act.NONE;
        return Act.CHECK;
    }

    /** After a series with this result: move the lens? If not, blocked() or clear() follows. */
    boolean needed(Wall series) { return series==Wall.FARTHER || series==Wall.SAME && (asked || drifted); }

    /** The refocus was sent, or JMGO's autofocus ran. Autofocus clears the manual steps. */
    void done(long now,double lens) { focused=now; reference=lens; manual=0; asked=atStart=starting=drifted=false; }

    /** Not sure that nobody is there: check again at the next sample, with the same threshold. */
    void blocked() { if (atStart) starting=true; atStart=false; }

    /** Nobody there and nothing to correct. */
    void clear() { asked=atStart=false; }

    /** Refocus as soon as nobody is there, whatever the temperature. */
    void ask(int steps) { asked=true; manual=steps; }

    /** JMGO's stored distance may come from its keystone. */
    boolean keystone(long now) { return started && now-awake<KEYSTONE; }

    double reference() { return reference; }
    int manual() { return manual; }
}
