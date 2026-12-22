package com.jmgo.setting.diagnostics;

/** Counts iris motor movements from the positions that the JMGO service stores. No Android dependency. */
final class IrisCount {
    long total, steps, day;
    int today;
    private int position;

    IrisCount(long total,long steps,long day,int today,int position) {
        this.total=total; this.steps=steps; this.day=day; this.today=today; this.position=position;
    }

    /** @return true when the motor moved since the last call. */
    synchronized boolean moved(int now,long date) {
        if (now==position) return false;
        roll(date);
        total++; today++;
        steps+=Math.abs((long)now-position);
        position=now;
        return true;
    }

    synchronized int today(long date) { roll(date); return today; }

    /** The clock can be wrong until the network is up. Never go back to an earlier day. */
    private void roll(long date) { if (date>day) { day=date; today=0; } }
}
