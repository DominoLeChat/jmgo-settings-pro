package com.jmgo.setting.diagnostics;

/** Alert and fan rules. No Android dependency, no hardware access. */
final class HeatRules {
    /** The fan driver returns this for every fan while the projector sleeps. */
    static final int ASLEEP=10000;
    /** Three readings, about 30 s apart. The driver can miss a measurement. */
    static final int STALLED=3;
    private static final long READ_GAP=90000;
    /** The firmware dims at 58 °C and the second alert comes at 56.5 °C. This one comes at 55.5 °C. */
    static final double EARLY=2.5;

    private final int[] zeros=new int[2];
    private long lastRead=-1;
    private final long[] lastTrue=new long[7];

    /** The driver reports microseconds per turn. The JMGO service uses the same conversion. */
    static int rpm(int period) { return period<=0 ? 0 : (int)Math.round(6.0E7/period); }

    /** Converts one tachometer line to RPM. Null when it holds no measurement. */
    synchronized String tach(String raw,long now) {
        if (lastRead>=0 && now-lastRead>READ_GAP) zeros[0]=zeros[1]=0;
        if (raw==null || raw.trim().isEmpty()) return null;
        String[] parts=raw.trim().split("\\s+");
        int[] v=new int[parts.length];
        boolean asleep=true;
        try {
            for (int i=0;i<v.length;i++) {
                v[i]=Integer.parseInt(parts[i]);
                asleep&=v[i]==ASLEEP;
            }
        } catch (NumberFormatException e) { return null; }
        lastRead=now;
        if (asleep) { zeros[0]=zeros[1]=0; return null; }
        StringBuilder out=new StringBuilder();
        for (int i=0;i<v.length;i++) {
            if (i<zeros.length) zeros[i]=v[i]>0 ? 0 : zeros[i]+1;
            out.append(i==0 ? "" : " ").append(rpm(v[i]));
        }
        return out.toString();
    }

    /** Only a fan that the firmware asks to turn can be stopped by a fault. */
    synchronized boolean stopped(int fan,double duty) { return duty>0 && zeros[fan]>=STALLED; }

    static boolean early(double laser,double derate) { return derate-laser<=EARLY; }

    /** Keeps an alert active for a while after the last bad sample, so that it is not repeated at the limit. */
    synchronized boolean hold(int index,boolean bad,boolean active,long seconds) {
        if (bad) { lastTrue[index]=seconds; return true; }
        long age=seconds-lastTrue[index];
        return active && age>=0 && age<(index==4 ? 600 : 60);
    }

    /** Processor alerts stay off unless the owner turned the banner on. */
    static boolean banner(boolean chosen,boolean value,String category) {
        return chosen ? value : !"cpu".equals(category) && !"throttle".equals(category);
    }
}
