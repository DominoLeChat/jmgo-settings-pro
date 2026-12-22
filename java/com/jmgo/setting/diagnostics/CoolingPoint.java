package com.jmgo.setting.diagnostics;

import java.util.Locale;

/** One steady measurement of the cooling. No Android dependency. */
final class CoolingPoint {
    final long day;
    final String mode;
    final double room, power, laser, rpm;

    private CoolingPoint(long day,String mode,double room,double power,double laser,double rpm) {
        this.day=day; this.mode=mode; this.room=room; this.power=power; this.laser=laser; this.rpm=rpm;
    }

    /** Null when the lasers are too weak or too cool for the comparison to mean anything. */
    static CoolingPoint of(long day,String mode,double room,double power,double laser,double rpm) {
        return power>=15 && laser-room>=8 && rpm>=200 ? new CoolingPoint(day,mode,room,power,laser,rpm) : null;
    }

    /**
     * Laser heating above the room, per unit of power, corrected for the fan speed. Forced air removes heat roughly in
     * proportion to speed^0.8. Dust makes it rise, whether the fans turn faster or the lasers get warmer.
     */
    double resistance() { return (laser-room)/power*Math.pow(rpm/1000,0.8); }

    @Override public String toString() {
        return String.format(Locale.US,"%d,%s,%.1f,%.1f,%.2f,%.0f",day,mode,room,power,laser,rpm);
    }

    /** Null when the text is damaged. */
    static CoolingPoint parse(String text) {
        String[] p=text.split(",");
        if (p.length!=6) return null;
        try {
            return of(Long.parseLong(p[0]),p[1],Double.parseDouble(p[2]),Double.parseDouble(p[3]),
                Double.parseDouble(p[4]),Double.parseDouble(p[5]));
        } catch (NumberFormatException e) { return null; }
    }
}
