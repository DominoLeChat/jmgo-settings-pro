package com.jmgo.setting.diagnostics;

/**
 * When to refocus because the lens warmed up or cooled down. JMGO's autofocus app already aims at a position that
 * depends on the lens temperature, but its own check compares two readings 20 s apart, so it misses slow changes.
 * Following the temperature needs no measure: the distance of the last focus is used again, so nobody walking past can
 * change it. The distance is only measured after a start, to notice that the wall is farther than at the last focus.
 */
final class FocusRules {
    /** JMGO's app cuts the temperature to whole degrees, and its table is flat outside this range. */
    private static final double COLD=20, HOT=60;
    /**
     * Follow every second degree: JMGO only counts the steps of the motor, so spare it some movements. The margin is for
     * noise. Cooling makes the motor step back and return, so it gets a little more.
     */
    static final double WARMER=2.3, COOLER=2;
    /** Samples in a row that must agree, about 5 s apart. */
    static final int STEADY=3;
    static final long SETTLE=45000, EVERY=120000, AWAY=600000;

    /**
     * After 80 autofocuses JMGO sends the lens to its end stop to find its zero again. The picture is blurred for a few
     * seconds, so do it at a start and never during a film.
     */
    static final int ZERO_AT_START=60, ZERO_FORCED=79;

    /** JMGO's own margin at a start: a distance within 10 % of the last one is the same wall. */
    static final double SAME_WALL=0.1;
    /** Few and spaced measures, to spare the sensor and the controllers behind it. */
    static final int MEASURES=3, TRIES=8;
    static final double AGREE=0.03;
    static final long APART=30000, RETRY=120000;
    /** JMGO's keystone also stores a distance around a start, without focusing: do not take it for a focus. */
    private static final long KEYSTONE=120000;

    /** ZERO is a focus that first finds the zero of the motor. */
    enum Act { NONE, REMEMBER, FOCUS, ZERO, MEASURE }
    enum Wall { SAME, FARTHER, CLOSER, UNSURE }

    private double reference;
    private int manual;
    private long awake=-1, last=-1, focused=-1, next;
    private boolean started, starting, asked, held, checking;
    private final int[] series=new int[MEASURES];
    private int count, tries, moved;

    /** @param reference lens temperature at the last known focus, NaN if none. @param manual manual steps seen then. */
    FocusRules(double reference,int manual) { this.reference=reference; this.manual=manual; held=manual!=0; }

    static boolean valid(double lens) { return lens>-10 && lens<80; }
    static boolean readable(int distance) { return distance>150 && distance<=5000; }

    /** Would JMGO's app aim at another position than at the reference temperature, clearly enough? */
    static boolean moved(double reference,double lens) {
        double now=Math.max(COLD,Math.min(HOT,lens));
        int then=(int)Math.max(COLD,Math.min(HOT,reference));
        return now>=then+WARMER || now<then-COOLER;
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
     * @param uses autofocuses since the motor last found its zero
     * REMEMBER asks to store reference() and manual(). FOCUS and ZERO ask to refocus at the known distance, then to call
     * done(). MEASURE asks for one distance, then measured().
     */
    Act sample(long now,double lens,int steps,int uses,boolean start) {
        boolean first=last<0;
        if (first ? start : now-last>AWAY) { started=starting=true; held=false; awake=now; }
        else if (first) awake=now-SETTLE;
        last=now;
        if (!valid(lens)) return Act.NONE;
        // A new manual setting is right for the present temperature. Keep it until the next start.
        boolean byHand=steps!=manual && steps!=0;
        if (steps==0) held=false;
        manual=steps;
        if (byHand || !valid(reference) && !asked) {
            held=byHand;
            reference=lens;
            starting=checking=asked=false;
            return Act.REMEMBER;
        }
        if (now-awake<SETTLE) return Act.NONE;
        if (starting) {
            starting=false;
            checking=true;
            count=tries=0;
            next=now;
            if (uses>=ZERO_AT_START) return Act.ZERO;
        }
        moved=!held && valid(reference) && moved(reference,lens) ? moved+1 : 0;
        if (asked || moved>=STEADY && uses<ZERO_FORCED && (focused<0 || now-focused>=EVERY)) return Act.FOCUS;
        return checking && now>=next ? Act.MEASURE : Act.NONE;
    }

    /**
     * @param person JMGO's camera sees someone
     * @param wall distance of the last focus
     * @return the distance to focus at if the wall is farther, or 0
     */
    int measured(long now,int distance,boolean person,int wall) {
        Wall seen=person ? Wall.UNSURE : wall(distance,wall);
        if (++tries>=TRIES) checking=false;
        next=now+APART;
        if (seen==Wall.UNSURE) { count=0; next=now+RETRY; return 0; }
        if (seen!=Wall.FARTHER) { checking=false; return 0; }
        series[count++]=distance;
        if (count<MEASURES) return 0;
        count=0;
        int[] sorted=series.clone();
        java.util.Arrays.sort(sorted);
        int median=sorted[MEASURES/2];
        if (sorted[MEASURES-1]-sorted[0]>median*AGREE) { next=now+RETRY; return 0; }
        checking=false;
        return median;
    }

    /** The refocus was sent, or JMGO's autofocus ran. Autofocus clears the manual steps. */
    void done(long now,double lens) { focused=now; reference=lens; manual=moved=0; asked=held=false; }

    /** Refocus at the next sample, whatever the temperature. */
    void ask(int steps) { asked=true; held=false; manual=steps; }

    /** The motor needs its zero soon and the film goes on: wait for the next start. */
    boolean worn(int uses) { return moved>=STEADY && uses>=ZERO_FORCED; }

    /** JMGO's stored distance may come from its keystone. */
    boolean keystone(long now) { return started && now-awake<KEYSTONE; }

    double reference() { return reference; }
    int manual() { return manual; }
}
