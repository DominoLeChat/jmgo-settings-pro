package com.jmgo.setting.diagnostics;

/** How often the settings button service looks for the stock menu. It used to look 20 times a second, all day. */
final class PollRules {
    static final long FAST=50, IDLE=1000;
    /** Longer than every recovery window that follows a key. */
    static final long AFTER_KEY=7000;
    private PollRules() {}

    static long delay(long now,long lastKey,boolean busy) {
        return busy || lastKey>=0 && now-lastKey<=AFTER_KEY ? FAST : IDLE;
    }
}
