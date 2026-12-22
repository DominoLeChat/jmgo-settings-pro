package com.jmgo.setting.diagnostics;

/** Timing rules for the temperature messages. No Android dependency. Times are in milliseconds since boot. */
final class FeedClock {
    /** Two checks of the service. */
    static final long RECENT=20000;
    private static final long LOST=60000, RETRY=300000, REPLAY=1000;

    private long registered=-1, message=-1;

    /** True when the listener must be registered again: new service, or no message for a while. */
    boolean register(long now,boolean changed) {
        if (changed) message=-1;
        boolean silent=now-Math.max(registered,message)>LOST && now-registered>RETRY;
        if (registered>=0 && !changed && !silent) return false;
        registered=now;
        return true;
    }

    /** Registering repeats the last message at once. It can be old, so its time says nothing. */
    boolean received(long now) {
        if (registered<0 || now-registered<REPLAY) return false;
        message=now;
        return true;
    }

    boolean recent(long now) { return message>=0 && now-message<=RECENT; }

    int age(long now) { return message<0 ? 0 : (int)(Math.max(0,now-message)/1000); }

    static boolean placeholder(double dmd) { return dmd==10 || dmd==11; }
}
