package com.jmgo.setting.diagnostics;

/**
 * Finds one steady cooling measurement per evening. The fan speed depends on the room, the laser power and the brightness
 * mode, so a measurement needs a cold start to estimate the room, then ten minutes in which nothing changes.
 * No Android dependency. Times are in milliseconds since boot.
 */
final class CoolingSession {
    /** After this long without power, every sensor is close to room temperature. */
    static final long COLD=3*3600000L;
    static final long WARM_UP=30*60000L, WINDOW=10*60000L;
    /** The room warms up during a long session, so its first reading stops being useful. */
    private static final long LATEST=3*3600000L, ROOM_TIME=60000;

    private long begin=-1, onSince=-1, last=-1, start;
    private double room;
    private String mode;
    private final double[][] sum=new double[2][3];
    private final int[] count=new int[2];

    void coldStart(long now) { begin=now; room=Double.MAX_VALUE; onSince=last=-1; mode=null; }

    private void restart(long now,String key) {
        start=now; mode=key;
        for (int i=0;i<2;i++) { count[i]=0; java.util.Arrays.fill(sum[i],0); }
    }

    /**
     * @param coolest lowest temperature of the lens and laser sensors
     * @param key brightness mode and fan target, null when the fans are not regulated by the firmware or not readable
     * @return a measurement, at most once after each cold start, otherwise null
     */
    CoolingPoint add(long now,long day,double coolest,String key,double power,double hottest,double rpm) {
        if (begin<0) return null;
        if (now-begin<=ROOM_TIME && coolest>0) room=Math.min(room,coolest);
        boolean on=power>0;
        if (!on || (last>=0 && now-last>LaserHours.GAP)) { onSince=on ? now : -1; mode=null; }
        else if (onSince<0) onSince=now;
        last=now;
        if (now-begin<=ROOM_TIME) return null;
        if (!(room>=5 && room<=35) || now-begin>LATEST+WINDOW) { begin=-1; return null; }
        if (!on || now-onSince<WARM_UP) return null;
        if (key==null || !(hottest>0) || !(rpm>0)) { mode=null; return null; }
        if (!key.equals(mode)) restart(now,key);
        int half=now-start<WINDOW/2 ? 0 : 1;
        double[] s=sum[half];
        s[0]+=power; s[1]+=hottest; s[2]+=rpm;
        count[half]++;
        if (now-start<WINDOW) return null;
        double[] a=mean(0), b=mean(1);
        boolean steady=Math.abs(a[0]-b[0])<=6 && Math.abs(a[1]-b[1])<=0.7 && Math.abs(a[2]-b[2])<=0.06*Math.max(a[2],b[2]);
        CoolingPoint p=steady ? CoolingPoint.of(day,key,room,(a[0]+b[0])/2,(a[1]+b[1])/2,(a[2]+b[2])/2) : null;
        mode=null;
        if (p!=null) begin=-1;
        return p;
    }

    private double[] mean(int half) {
        double[] m=new double[3];
        for (int i=0;i<3;i++) m[i]=count[half]==0 ? -1000*(half+1) : sum[half][i]/count[half];
        return m;
    }
}
