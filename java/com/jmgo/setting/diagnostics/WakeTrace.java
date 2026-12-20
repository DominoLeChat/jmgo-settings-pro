package com.jmgo.setting.diagnostics;

final class WakeTrace {
    private long lastOn=-1, sleepAtOn;
    void reset() { lastOn=-1; }
    // Main thread only. A second vendor ON alone cannot re-arm the cycle.
    boolean accept(boolean boot, boolean androidOn, long now, long sleep) {
        if (!boot && lastOn>=0 && (now-lastOn<60000 || (!androidOn && sleep-sleepAtOn<2000)))
            return false;
        lastOn=now;
        sleepAtOn=sleep;
        return true;
    }
    static long remaining(int boot,int previous,long now,long last) {
        return boot==previous && now>=last ? Math.max(0,60000-(now-last)) : 0;
    }
    static String prepend(String line,String old) {
        String[] rows=old.split("\n",12);
        StringBuilder out=new StringBuilder(line);
        for (int i=0;i<rows.length && i<11;i++)
            if (!rows[i].isEmpty()) out.append('\n').append(rows[i]);
        return out.toString();
    }
}
