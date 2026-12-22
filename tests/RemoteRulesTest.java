package com.jmgo.setting.mqtt;

import com.jmgo.setting.mqtt.RemoteRules.Key;

public class RemoteRulesTest {
    private static void check(boolean ok, String what) { if (!ok) throw new AssertionError(what); }

    public static void main(String[] args) {
        RemoteRules r = RemoteRules.create();
        check(r.key(4, true, 0, false, 5000) == Key.PASS && r.key(4, false, 0, false, 5010) == Key.PASS, "normal use");

        // Long press: the shortcut runs while the button is still down. Its release must not restore the picture.
        r.engaged(10000);
        check(r.key(605, true, 3, true, 11000) == Key.PASS, "repeat of the shortcut button");
        check(r.key(605, false, 0, true, 11100) == Key.PASS, "release of the shortcut button");
        // The same button brings the picture back and does not run the shortcut again.
        check(r.key(605, true, 0, true, 12000) == Key.RESTORE, "restore");
        check(r.key(605, true, 1, false, 12400) == Key.HIDE, "held restore key");
        check(r.key(605, false, 0, false, 12500) == Key.HIDE, "release of the restore key");
        check(r.key(605, true, 0, false, 13000) == Key.PASS, "next press");

        r.engaged(20000);
        check(r.key(176, true, 0, true, 20300) == Key.PASS, "second code of the same press");
        for (int code : new int[]{24, 25, 164, 85, 127, 26, 223}) check(r.key(code, true, 0, true, 30000) == Key.PASS, "kept key " + code);
        for (int code : new int[]{3, 4, 19, 23, 66, 82}) {
            check(r.key(code, true, 0, true, 30000) == Key.RESTORE, "restore key " + code);
            check(r.key(code, false, 0, false, 30050) == Key.HIDE, "its release " + code);
        }
        // A release that never arrived does not block the button.
        check(r.key(4, true, 0, true, 40000) == Key.RESTORE && r.key(4, true, 0, false, 50000) == Key.PASS, "lost release");

        check(RemoteRules.next(-1) == 30 && RemoteRules.next(0) == 30, "off to 30");
        check(RemoteRules.next(1799) == 60 && RemoteRules.next(3599) == 120, "30 to 60 to 120");
        check(RemoteRules.next(7199) == 180 && RemoteRules.next(10799) == 0, "180 to off");
        check(RemoteRules.next(600) == 30, "ten minutes left");
        check("Shutdown timer off".equals(RemoteRules.timer(0)) && "Shutdown in 30 min".equals(RemoteRules.timer(30)), "labels");
        check("Shutdown in 2 h".equals(RemoteRules.timer(120)) && "Shutdown in 1 h 5 min".equals(RemoteRules.timer(65)), "hours");
        System.out.println("RemoteRulesTest OK");
    }
}
