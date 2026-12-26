package com.jmgo.setting.diagnostics;

import java.util.Random;

public final class LaserWearTest {
    static void eq(Object a,Object b) {
        if (a==null ? b!=null : !a.equals(b)) throw new AssertionError(a+" != "+b);
    }
    static void check(boolean ok,Object why) { if (!ok) throw new AssertionError(why); }

    static final long STEP=5000, HOUR=3600000;

    static void hours() {
        LaserHours h=new LaserHours(new long[]{0,0,0,1000});
        h.add(0,80); h.add(5000,80); h.add(10000,60); h.add(15000,10);
        eq(java.util.Arrays.toString(h.times()),"[5000, 5000, 0, 6000]");
        h.add(20000,0); h.add(25000,80);                    // off, then back on: neither interval counts
        h.add(25000+LaserHours.GAP+1,80);                   // slept
        eq(h.times()[0],5000L);
        h.add(25000+2*LaserHours.GAP+1,80); eq(h.times()[0],5000L+LaserHours.GAP);
        h.add(10,80); eq(h.times()[0],5000L+LaserHours.GAP);
        eq(LaserHours.band(100),0); eq(LaserHours.band(75),0); eq(LaserHours.band(74.9),1);
        eq(LaserHours.band(25),2); eq(LaserHours.band(0.1),3);
    }

    /**
     * Plays one evening with a projector whose fans work like the JMGO service: 48 °C target, 700 to 1250 rpm, hotter when
     * the fans reach their limit. The heat path has a part that air does not change and another speed exponent than the
     * detector assumes, so that the test does not merely confirm its own formula.
     */
    static CoolingPoint evening(CoolingSession s,long start,long day,double room,double power,double dust,Random r,double drift) {
        s.coldStart(start);
        double lens=room+1+r.nextDouble()*2, hot=room+4, rpm=700;
        for (long t=0;t<2*HOUR;t+=STEP) {
            double air=room+drift*t/HOUR, heat=power*0.22+4;
            double need=(48-air)/heat-0.35, speed=need<=0 ? 9999 : 1000*Math.pow(1.0*dust/need,1/0.65);
            rpm=Math.max(700,Math.min(1250,speed));
            double target=air+heat*(0.35+dust*Math.pow(rpm/1000,-0.65));
            hot+=(target-hot)*(1-Math.exp(-STEP/400000.0));
            double cool=Math.min(lens+t/HOUR*8.0,hot);
            CoolingPoint p=s.add(start+t,day,cool,"0/-1",power+r.nextGaussian(),hot+r.nextGaussian()*0.1,rpm+r.nextGaussian()*8);
            if (p!=null) return p;
        }
        return null;
    }

    static void session() {
        Random r=new Random(1);
        CoolingSession s=new CoolingSession();
        eq(s.add(0,1,20,"0/-1",60,45,900),null);
        CoolingPoint p=evening(s,0,5,21,70,1,r,0.5);
        check(p!=null && p.day==5 && p.room>=21 && p.room<=24.5,p);
        eq(CoolingPoint.parse(p.toString()).toString(),p.toString());
        for (String bad : new String[]{"","1,2","a,b,c,d,e,f","1,0/-1,20,60,45,0"}) eq(CoolingPoint.parse(bad),null);
        eq(s.add(HOUR,5,20,"0/-1",60,45,900),null);         // once per cold start

        // No measurement: hot start, manual fans, unknown fans, lasers interrupted, changing power, no cold start.
        for (int kind=0;kind<6;kind++) {
            s=new CoolingSession();
            if (kind!=5) s.coldStart(0);
            for (long t=0;t<4*HOUR;t+=STEP) {
                double power=kind==3 && t%(20*60000)==0 ? 0 : kind==4 ? 50+30*Math.sin(t/200000.0) : 60;
                eq(s.add(t,1,kind==0 ? 38 : 20,kind==1 ? null : "0/-1",power,48,kind==2 ? 0 : 900),null);
            }
        }
        // A mode change starts the ten minutes again.
        s=new CoolingSession(); s.coldStart(0);
        long found=-1;
        for (long t=0;t<HOUR && found<0;t+=STEP)
            if (s.add(t,1,20,t<35*60000 ? "0/-1" : "1/-1",60,48,900)!=null) found=t;
        eq(found,45*60000L);
    }

    static CoolingTrend year(long seed,double finalDust,int from) {
        Random r=new Random(seed);
        CoolingTrend t=new CoolingTrend();
        for (int day=0;day<330;day+=3) {
            double season=22-4*Math.cos(2*Math.PI*day/365), room=season+r.nextGaussian()*1.2;
            double dust=day<from ? 1 : 1+(finalDust-1)*Math.min(1,(day-from)/90.0);
            CoolingPoint p=evening(new CoolingSession(),0,day,room,45+r.nextInt(50),dust,r,r.nextDouble());
            if (p!=null) t.add(p);
            if (finalDust==1) check(!t.dusty(),"False alert, seed "+seed+" day "+day+" "+t.extra());
            eq(CoolingTrend.parse(t.toString(),t.dusty()).toString(),t.toString());
        }
        return t;
    }

    static void trend() {
        CoolingTrend t=new CoolingTrend();
        eq(t.status(),"Learning 0 of 10"); eq(t.extra(),null); check(!t.dusty(),"");
        for (int i=0;i<200;i++) { t=year(i,1,0); eq(t.status(),"Normal"); }
        for (int i=0;i<100;i++) { t=year(i,1.6,120); check(t.dusty() && t.extra()>=20,"Missed, seed "+i+" "+t.extra()); }
        eq(t.status(),"Dust likely");
        check(t.toString().length()<1200,t.toString().length());
        // Five bad evenings on the same day are not a trend.
        t=new CoolingTrend();
        for (int i=0;i<10;i++) t.add(CoolingPoint.of(i,"0/-1",21,60,48,800));
        eq(t.status(),"Comparing 0 of 5");
        for (int i=0;i<5;i++) t.add(CoolingPoint.of(20,"0/-1",21,60,48,1200));
        check(!t.dusty() && t.extra()>35,t.extra());
        for (int i=21;i<24;i++) t.add(CoolingPoint.of(i,"0/-1",21,60,48,1200));
        check(t.dusty(),"");
        for (int i=24;i<29;i++) t.add(CoolingPoint.of(i,"0/-1",21,60,48,800));
        check(!t.dusty(),"");
        // Another mode learns its own reference.
        t.add(CoolingPoint.of(30,"1/-1",21,60,52,800)); eq(t.status(),"Learning 1 of 10");
        // A room far from the reference is not compared.
        t=new CoolingTrend();
        for (int i=0;i<10;i++) t.add(CoolingPoint.of(i,"0/-1",18,60,48,800));
        for (int i=10;i<20;i++) t.add(CoolingPoint.of(i,"0/-1",31,60,50,1250));
        eq(t.status(),"Conditions too different"); eq(t.extra(),null);
    }

    private static void screen() {
        eq(ScreenTime.parse("  totalScreenOnTime=+41d3h12m5s70ms"),41*86400000L+3*3600000L+12*60000L+5070);
        eq(ScreenTime.parse("totalScreenOnTime=+3h0m0s5ms"),10800005L);
        eq(ScreenTime.parse("totalScreenOnTime=+70ms"),70L);
        eq(ScreenTime.parse("totalScreenOnTime=+1m2s3ms"),62003L);
        eq(ScreenTime.parse("totalScreenOnTime=0"),0L);
        for (String bad:new String[]{null,"","totalElapsedTime=+4d1h","totalScreenOnTime=","totalScreenOnTime=-3h1m","totalScreenOnTime=+","totalScreenOnTime=<unknown>","totalScreenOnTime=+99999999999999999999d"})
            eq(ScreenTime.parse(bad),-1L);
        eq(ScreenTime.earlier(-1,500,120),380L);
        eq(ScreenTime.earlier(-1,-1,120),-1L);   // Not readable: stays unknown.
        eq(ScreenTime.earlier(-1,50,120),0L);
        eq(ScreenTime.earlier(300,500,120),380L); // The complete source corrects the yearly one.
        eq(ScreenTime.earlier(380,480,120),380L);
    }

    public static void main(String[] args) {
        hours(); screen(); session(); trend();
        System.out.println("Laser hours and cooling tests passed");
    }
}
