package com.jmgo.setting.diagnostics;

/**
 * When to refocus because the lens warmed up or cooled down. JMGO's autofocus app already aims at a position that
 * depends on the lens temperature, but its own check compares two readings 20 s apart, so it misses slow changes, and
 * nothing refocuses at a start unless the distance to the wall changed by more than 10 %. That distance is a single
 * measure, so someone standing in front at that moment gets the focus. Here the lens moves only after a few
 * measures, half a minute apart, that agree, and never for something closer than the wall. Nothing is measured the
 * rest of the time.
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
    /** Few and spaced measures, to spare the sensor and the controllers behind it. */
    static final int MEASURES=3;
    static final double AGREE=0.03;
    static final long APART=30000, RETRY=120000;
    /** JMGO's keystone also stores a distance around a start, without focusing: do not take it for a focus. */
    private static final long KEYSTONE=120000;

    enum Act { NONE, REMEMBER, MEASURE }
    enum Wall { SAME, FARTHER, CLOSER, UNSURE }

    private double reference;
    private int manual;
    private long awake=-1, last=-1, focused=-1, next;
    private boolean started, starting, atStart, pending, asked, drifted;
    private final int[] series=new int[MEASURES];
    private int count;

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
     * REMEMBER asks to store reference() and manual(). MEASURE asks for one distance, then measured().
     */
    Act sample(long now,double lens,double ratio,int steps,boolean start) {
        boolean first=last<0;
        if (first ? start : now-last>AWAY) { started=starting=true; awake=now; }
        else if (first) awake=now-SETTLE;
        last=now;
        if (!valid(lens)) return Act.NONE;
        // A new manual setting is right for the present temperature. Keep it until the next start.
        boolean byHand=steps!=manual && steps!=0;
        manual=steps;
        if (byHand || !valid(reference) && !asked) {
            reference=lens;
            starting=false;
            clear();
            return Act.REMEMBER;
        }
        if (now-awake<SETTLE) return Act.NONE;
        double drift=Math.abs(steps(lens)-steps(reference))*factor(ratio);
        if (starting) {
            starting=false;
            atStart=pending=true;
            count=0;
            next=now;
        } else if (!pending) {
            if (manual!=0 || drift<=RUN_STEPS || focused>=0 && now-focused<EVERY) return Act.NONE;
            pending=true;
            count=0;
            next=now;
        }
        drifted=asked || drift>(atStart ? START_STEPS : RUN_STEPS);
        return now<next ? Act.NONE : Act.MEASURE;
    }

    /**
     * @param person JMGO's camera sees someone
     * @param wall distance of the last focus
     * @return the distance to focus at, 0 if there is nothing to do for now, -1 if someone may be there: try later
     */
    int measured(long now,int distance,boolean person,int wall) {
        Wall seen=wall(distance,wall);
        if (person || seen==Wall.CLOSER || seen==Wall.UNSURE) return later(now);
        series[count++]=distance;
        next=now+APART;
        if (count<MEASURES) return 0;
        int[] sorted=series.clone();
        java.util.Arrays.sort(sorted);
        int median=sorted[MEASURES/2];
        if (sorted[MEASURES-1]-sorted[0]>median*AGREE) return later(now);
        if (wall(median,wall)==Wall.FARTHER) return median;
        if (drifted) return wall;
        clear();
        return 0;
    }
    private int later(long now) { count=0; next=now+RETRY; return -1; }

    /** The refocus was sent, or JMGO's autofocus ran. Autofocus clears the manual steps. */
    void done(long now,double lens) { focused=now; reference=lens; manual=0; starting=false; clear(); }

    private void clear() { pending=atStart=asked=false; count=0; }

    /** Refocus as soon as nobody is there, whatever the temperature. */
    void ask(long now,int steps) { asked=pending=true; manual=steps; count=0; next=now; }

    /** A correction is due and waits for its measures. */
    boolean pending() { return pending; }

    /** The zoom only matters once the temperature has changed. */
    boolean zoomMatters(double lens) { return valid(reference) && Math.abs(steps(lens)-steps(reference))*WIDE_FACTOR>START_STEPS; }

    /** JMGO's stored distance may come from its keystone. */
    boolean keystone(long now) { return started && now-awake<KEYSTONE; }

    double reference() { return reference; }
    int manual() { return manual; }
}
