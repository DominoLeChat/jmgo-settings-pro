package com.jmgo.setting.diagnostics;

/** Adds up the time the lasers are on, by power level. No Android dependency. Times are in milliseconds since boot. */
final class LaserHours {
    /** Lower limit of each power band, in percent of full power. */
    static final int[] BANDS={75,50,25,0};
    /** Samples come every 5 s. A longer pause means that the projector slept or that the monitor stopped. */
    static final long GAP=30000;

    private final long[] ms;
    private long last=-1;

    LaserHours(long[] ms) { this.ms=ms.clone(); }

    static int band(double percent) {
        int i=0;
        while (i<BANDS.length-1 && percent<BANDS[i]) i++;
        return i;
    }

    /** @param percent laser power, 0 or less when the lasers are off or the level is unknown. */
    synchronized void add(long now,double percent) {
        boolean on=percent>0;
        if (on && last>=0 && now>last && now-last<=GAP) ms[band(percent)]+=now-last;
        last=on ? now : -1;
    }

    synchronized long[] times() { return ms.clone(); }
}
