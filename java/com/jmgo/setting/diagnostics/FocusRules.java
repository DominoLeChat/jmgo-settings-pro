package com.jmgo.setting.diagnostics;

/**
 * When to refocus because the lens warmed up or cooled down. JMGO's autofocus app already aims at a position that
 * depends on the lens temperature, but its own check compares two readings 20 s apart, so it misses slow changes, and
 * nothing refocuses at a start unless the distance to the wall changed by more than 10 %.
 */
final class FocusRules {
    /** Lens temperature, motor steps: TEMP_OFFSET of KD11CN in firmware 1.1.52.6. */
    private static final int[][] STEPS={{20,0},{25,30},{30,60},{35,100},{40,130},{45,150},{50,170},{55,190},{60,210}};
    /** Zoom ratio at which the table applies as is, other end of the range, and factor there. */
    private static final double TELE=1.7, WIDE=0.88, WIDE_FACTOR=2.5;
    /** JMGO ignores 16 steps. While a film plays, wait for twice as much. */
    static final double START_STEPS=16, RUN_STEPS=32;
    static final long SETTLE=45000, EVERY=300000, AWAY=600000;

    enum Act { NONE, REMEMBER, FOCUS }

    private double reference;
    private int manual;
    private long awake=-1, last=-1, focused=-1;
    private boolean starting;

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

    /**
     * @param start the projector was off or asleep before the first sample of this process
     * @param steps manual focus steps since the last autofocus, 0 right after an autofocus
     * REMEMBER asks to store reference() and manual(). FOCUS asks to refocus, then to call done().
     */
    Act sample(long now,double lens,double ratio,int steps,boolean start) {
        boolean first=last<0;
        if (first ? start : now-last>AWAY) { starting=true; awake=now; }
        else if (first) awake=now-SETTLE;
        last=now;
        if (!valid(lens)) return Act.NONE;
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
            return drift>START_STEPS ? Act.FOCUS : Act.NONE;
        }
        if (manual!=0 || drift<=RUN_STEPS || focused>=0 && now-focused<EVERY) return Act.NONE;
        return Act.FOCUS;
    }

    /** The refocus was sent. Autofocus clears the manual steps. */
    void done(long now,double lens) { focused=now; reference=lens; manual=0; }

    /** The refocus could not be sent. Try again after the usual delay. */
    void failed(long now) { focused=now; }

    double reference() { return reference; }
    int manual() { return manual; }
}
