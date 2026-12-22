package com.jmgo.setting.diagnostics;

public final class FeedClockTest {
    static void eq(Object a,Object b) { if (!a.equals(b)) throw new AssertionError(a+" != "+b); }
    public static void main(String[] args) {
        FeedClock c=new FeedClock();
        eq(c.received(100000),false);
        eq(c.register(100000,true),true); eq(c.register(105000,false),false);
        // The repeated message is not a new measurement.
        eq(c.received(100500),false); eq(c.recent(100600),false); eq(c.age(100600),0);
        eq(c.received(108000),true); eq(c.recent(128000),true); eq(c.recent(128001),false); eq(c.age(150000),42);
        // Silence, for example after standby: register again, then at most every five minutes.
        eq(c.register(168000,false),false); eq(c.register(900000,false),true);
        eq(c.register(965000,false),false); eq(c.register(1200001,false),true);
        // The age keeps growing until a real measurement arrives.
        eq(c.received(1200500),false); eq(c.age(1208000),1100); eq(c.received(1210001),true); eq(c.age(1210001),0);
        // Regular messages never cause a new registration.
        for (long t=1220000;t<3000000;t+=10000) { c.received(t); eq(c.register(t+5000,false),false); }
        // The service restarted.
        eq(c.register(3000000,true),true); eq(c.recent(3000001),false);
        eq(FeedClock.placeholder(10),true); eq(FeedClock.placeholder(11),true); eq(FeedClock.placeholder(10.5),false);
        eq(FeedClock.placeholder(Double.NaN),false);

        IrisCount i=new IrisCount(5,300,20,3,100);
        eq(i.today(20),3); eq(i.moved(100,20),false);
        eq(i.moved(148,20),true); eq(i.moved(1,20),true);
        eq(i.total,7L); eq(i.steps,495L); eq(i.today(20),5);
        eq(i.today(21),0); eq(i.total,7L); eq(i.moved(100,21),true); eq(i.today(21),1); eq(i.total,8L); eq(i.today(0),1);
        System.out.println("Temperature feed and iris tests passed");
    }
}
