package com.jmgo.setting.mqtt;

/** Decisions of the freeze, black screen and shutdown timer shortcuts. No Android class, so that they can be tested. */
final class RemoteRules {
    static final int FREEZE = 1, BLACK = 2;
    /** Minutes, all present in JMGO's own Shutdown timer list. */
    private static final int[] STEPS = {30, 60, 120, 180};
    private static final long GUARD_MS = 600;

    private int swallowed = -1;     // key whose release still has to be hidden from the apps
    private long since;             // when the picture was frozen or blacked out

    private RemoteRules() { }
    static RemoteRules create() { return new RemoteRules(); }

    void engaged(long now) { since = now; }

    /** PASS leaves the key alone, HIDE swallows it, RESTORE swallows it and brings the picture back. */
    enum Key { PASS, HIDE, RESTORE }

    Key key(int code, boolean down, int repeat, boolean held, long now) {
        if (code == swallowed) {
            if (!down) { swallowed = -1; return Key.HIDE; }
            if (repeat > 0) return Key.HIDE;
            swallowed = -1;
        }
        // One press of some buttons arrives as two key codes. The second one must not undo the shortcut.
        if (!held || !down || repeat > 0 || keeps(code) || now - since < GUARD_MS) return Key.PASS;
        swallowed = code;
        return Key.RESTORE;
    }

    /** Volume, media and power keys keep working while the picture is held. */
    static boolean keeps(int code) {
        return code == 24 || code == 25 || code == 164 || code == 91      // volume, mute
                || code == 79 || code >= 85 && code <= 90 || code >= 126 && code <= 130   // media
                || code == 26 || code == 223 || code == 224;              // power, sleep, wake up
    }

    static boolean active(int seconds) { return seconds > 0; }

    /** Next duration in minutes, 0 for off. */
    static int next(int seconds) {
        int minutes = active(seconds) ? (seconds + 59) / 60 : 0;
        for (int step : STEPS) if (step > minutes) return step;
        return 0;
    }

    static String timer(int minutes) {
        if (minutes <= 0) return "Shutdown timer off";
        int h = minutes / 60, m = minutes % 60;
        return "Shutdown in " + (h == 0 ? m + " min" : m == 0 ? h + " h" : h + " h " + m + " min");
    }
}
