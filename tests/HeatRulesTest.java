package com.jmgo.setting.diagnostics;

public final class HeatRulesTest {
    static void eq(Object a,Object b) {
        if (a==null ? b!=null : !a.equals(b)) throw new AssertionError(a+" != "+b);
    }
    public static void main(String[] args) {
        eq(HeatRules.rpm(20000),3000); eq(HeatRules.rpm(40000),1500); eq(HeatRules.rpm(0),0); eq(HeatRules.rpm(-1),0);

        HeatRules r=new HeatRules();
        eq(r.tach("20000 30000 \n",0),"3000 2000");
        eq(r.tach("20000",30000),"3000");
        eq(r.tach("10000 10000 10000 10000\n",60000),null);
        eq(r.tach("10000 20000",60000),"6000 3000");
        for (String s : new String[]{null,""," \n","error","1x 2"}) eq(r.tach(s,60000),null);

        // A stop needs three readings in a row and a fan that should be turning.
        r=new HeatRules();
        eq(r.tach("0 20000",0),"0 3000"); r.tach("0 20000",30000); eq(r.stopped(0,25),false);
        r.tach("0 20000",60000); eq(r.stopped(0,25),true); eq(r.stopped(1,25),false);
        eq(r.stopped(0,0),false); eq(r.stopped(0,Double.NaN),false);
        r.tach("21000 20000",90000); eq(r.stopped(0,25),false);
        r.tach("0 0",120000); r.tach("0 0",150000); r.tach("10000 10000",180000); r.tach("0 0",210000);
        eq(r.stopped(0,25),false);
        // Readings from before a long pause do not count.
        r=new HeatRules();
        r.tach("0 0",0); r.tach("0 0",30000); r.tach("0 0",500000); eq(r.stopped(0,25),false);

        eq(HeatRules.early(55.4,58),false); eq(HeatRules.early(55.5,58),true);
        eq(HeatRules.early(Double.NaN,58),false); eq(HeatRules.early(57,Double.NaN),false);

        r=new HeatRules();
        eq(r.hold(0,false,false,1000),false);
        eq(r.hold(0,true,false,1000),true); eq(r.hold(0,false,true,1059),true); eq(r.hold(0,false,true,1060),false);
        eq(r.hold(4,true,false,1000),true); eq(r.hold(4,false,true,1599),true); eq(r.hold(4,false,true,1600),false);
        eq(r.hold(0,true,true,2000),true); eq(r.hold(0,false,true,1500),false);

        eq(HeatRules.banner(false,true,"laser_early"),true); eq(HeatRules.banner(false,true,"fan1"),true);
        eq(HeatRules.banner(false,true,"cpu"),false); eq(HeatRules.banner(false,true,"throttle"),false);
        eq(HeatRules.banner(true,false,"laser"),false); eq(HeatRules.banner(true,true,"cpu"),true);
        System.out.println("Heat rules tests passed");
    }
}
