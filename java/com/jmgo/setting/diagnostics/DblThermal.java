package com.jmgo.setting.diagnostics;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Turning AI DBL on makes the JMGO service set brightness to 100. The same service lowers brightness, and so turns
 * AI DBL off, when a laser passes 58 °C or the DMD 73 °C. Lasers shut down at 58.5 °C. An automatic ON must
 * therefore wait until the projector has cooled, or it would undo that protection.
 */
public final class DblThermal {
    static final double LASER_MAX=55, DMD_MAX=70;
    private static final Pattern VALUE=
        Pattern.compile("\"(laser\\d+|dmd)_temperatures\"\\s*:\\s*\"?([^\",}]*)");
    private DblThermal() {}

    /** False when a temperature is high, missing or a placeholder. */
    static boolean cool(String table) {
        if (table==null) return false;
        int lasers=0;
        boolean dmd=false;
        Matcher m=VALUE.matcher(table);
        while (m.find()) {
            double t;
            try { t=Double.parseDouble(m.group(2).trim()); }
            catch (NumberFormatException e) { return false; }
            boolean mirror=m.group(1).equals("dmd");
            if (!(t>0 && t<=(mirror ? DMD_MAX : LASER_MAX))) return false;
            // 10 and 11 stand for a chip update and stopped fans.
            if (mirror && (t==10 || t==11)) return false;
            if (mirror) dmd=true; else lasers++;
        }
        return dmd && lasers>0;
    }

    /** Uses the table that the JMGO service already refreshes. No extra sensor or chip access. */
    public static boolean cool() {
        try {
            return cool((String)Class.forName("com.jmgo.setting.recovery.OemDlpBinderClient")
                .getMethod("getString",int.class).invoke(null,0x105));
        } catch (Exception | LinkageError e) { return false; }
    }

    /** Brightness below 100 can be the thermal cut itself. */
    public static boolean fullBrightness() {
        try {
            return (Integer)Class.forName("com.jmgo.setting.recovery.OemDlpBinderClient")
                .getMethod("getChecked",int.class).invoke(null,0x200)==100;
        } catch (Exception | LinkageError e) { return false; }
    }

    /** Called by AutoRestore before it turns AI DBL back on. Adds one blocking condition. */
    public static int conditions(int others) {
        return others!=0 || (fullBrightness() && cool()) ? others : 32;
    }
}
