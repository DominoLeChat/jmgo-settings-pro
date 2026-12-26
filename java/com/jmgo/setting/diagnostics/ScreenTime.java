package com.jmgo.setting.diagnostics;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** The screen-on time that Android keeps since the first setup, as printed by its usage service. No Android dependency. */
final class ScreenTime {
    static final String KEY="totalScreenOnTime=";
    private static final Pattern FORMAT=Pattern.compile("\\+?(?:(\\d+)d)?(?:(\\d+)h)?(?:(\\d+)m(?!s))?(?:(\\d+)s)?(?:(\\d+)ms)?");
    private static final long[] UNIT={86400000,3600000,60000,1000,1};
    private ScreenTime() {}

    /** @return milliseconds, or -1 when the line holds no screen-on time. Example: "  totalScreenOnTime=+41d3h12m5s70ms". */
    static long parse(String line) {
        int at=line==null ? -1 : line.indexOf(KEY);
        if (at<0) return -1;
        String text=line.substring(at+KEY.length()).trim();
        if (text.equals("0")) return 0;
        Matcher m=FORMAT.matcher(text);
        if (text.length()>40 || !m.matches()) return -1;
        long ms=0; boolean any=false;
        try {
            for (int i=0;i<UNIT.length;i++) if (m.group(i+1)!=null) { ms+=Long.parseLong(m.group(i+1))*UNIT[i]; any=true; }
        } catch (NumberFormatException e) { return -1; }
        return any && ms>=0 ? ms : -1;
    }

    /** Time before our own count: the part of the screen-on time that we have not measured. Never goes down. */
    static long earlier(long known,long screen,long counted) {
        return screen<0 ? known : Math.max(known,Math.max(0,screen-counted));
    }
}
