package com.jmgo.setting.diagnostics;

import com.jmgo.setting.diagnostics.FocusRules.Act;
import com.jmgo.setting.diagnostics.FocusRules.Wall;

public class FocusRulesTest {
    private static void check(boolean ok,String what) { if (!ok) throw new AssertionError(what); }
    private static final double TELE=1.7;
    private static final int WALL=3000;
    private static int measures;

    /** One sample as FocusDrift does it: the distance to focus at, 0 or -1. */
    private static int step(FocusRules r,long t,double lens,int steps,boolean start,int distance,boolean person) {
        if (r.sample(t,lens,TELE,steps,start)!=Act.MEASURE) return 0;
        measures++;
        int d=r.measured(t,distance,person,WALL);
        if (d>0) r.done(t,lens);
        return d;
    }
    /** Samples every 30 s up to the first refocus: its time, or -1. */
    private static long until(FocusRules r,long from,long to,double lens,int steps,boolean start,int distance) {
        for (long t=from;t<to;t+=30000) if (step(r,t,lens,steps,start,distance,false)>0) return t;
        return -1;
    }

    public static void main(String[] args) {
        check(FocusRules.steps(10)==0 && FocusRules.steps(27.5)==45 && FocusRules.steps(60)==210 && FocusRules.steps(75)==210,"JMGO table");
        check(FocusRules.factor(1.7)==1 && Math.abs(FocusRules.factor(0.88)-2.5)<1e-9 && FocusRules.factor(Double.NaN)==1,"zoom");
        check(FocusRules.wall(2900,WALL)==Wall.SAME && FocusRules.wall(3300,WALL)==Wall.SAME,"the wall");
        check(FocusRules.wall(1500,WALL)==Wall.CLOSER && FocusRules.wall(WALL,1500)==Wall.FARTHER,"person, or last focus on a person");
        check(FocusRules.wall(65534,WALL)==Wall.UNSURE && FocusRules.wall(0,WALL)==Wall.UNSURE && FocusRules.wall(WALL,0)==Wall.UNSURE,"unknown");

        // Cold start after a warm evening: one refocus about two minutes later, after three measures.
        FocusRules r=new FocusRules(42,0);
        long at=until(r,20000,600000,21,0,true,WALL);
        check(at==140000 && measures==3,"cold start at "+at+", measures "+measures);

        // The monitor samples every 5 s: still three measures, half a minute apart.
        FocusRules fast=new FocusRules(42,0); measures=0; long done=-1;
        for (long t=20000;t<600000 && done<0;t+=5000) if (step(fast,t,21,0,true,WALL,false)>0) done=t;
        check(done==125000 && measures==3,"5 s samples: "+done+", measures "+measures);

        // Slow warm-up over two hours: few movements, few measures.
        int moves=0; long lastMove=at; measures=0;
        for (long t=at+30000;t<2*3600000;t+=30000) {
            double lens=21+24*(1-Math.exp(-(t-80000)/1500000.0));
            if (step(r,t,lens,0,true,WALL,false)<=0) continue;
            check(t-lastMove>=FocusRules.EVERY,"spacing");
            lastMove=t; moves++;
        }
        check(moves>=3 && moves<=5 && measures==3*moves,"movements "+moves+", measures "+measures);

        // Same temperature and same wall: three measures, then none for the whole evening.
        r=new FocusRules(30,0); measures=0;
        check(until(r,20000,4*3600000,31,0,true,WALL)<0 && measures==3,"nothing to correct, measures "+measures);

        // Someone sits in front for ten minutes: never on them, one measure every two minutes, corrected once they leave.
        r=new FocusRules(42,0); measures=0;
        check(until(r,20000,620000,21,0,true,1500)<0 && r.pending() && measures<=6,"waiting, measures "+measures);
        at=until(r,620000,1200000,21,0,true,WALL);
        check(at>0 && at<=620000+180000+30000,"they left");
        // The camera sees someone, or people walk past between two measures.
        r=new FocusRules(42,0);
        r.sample(20000,21,TELE,0,true);
        check(step(r,80000,21,0,true,WALL,true)==-1,"camera");
        check(step(r,200000,21,0,true,WALL,false)==0 && step(r,230000,21,0,true,1200,false)==-1,"walked past");
        check(step(r,260000,21,0,true,WALL,false)==0 && until(r,350000,800000,21,0,true,WALL)==410000,"three good measures again");
        r=new FocusRules(42,0);
        r.sample(20000,21,TELE,0,true);
        step(r,80000,21,0,true,2800,false); step(r,110000,21,0,true,3000,false);
        check(step(r,140000,21,0,true,3200,false)==-1,"measures disagree");

        // The last focus was made on someone: the wall is farther at the next start.
        r=new FocusRules(30,0);
        r.sample(20000,30,TELE,0,true);
        step(r,80000,30,0,true,4000,false); step(r,110000,30,0,true,4010,false);
        check(step(r,140000,30,0,true,3990,false)==4000,"back to the wall, median");

        // A manual focus is kept until the next start.
        r=new FocusRules(30,0); measures=0;
        r.sample(1000000,30,TELE,0,false);
        check(r.sample(1030000,30,TELE,48,false)==Act.REMEMBER && r.manual()==48,"manual focus noticed");
        check(until(r,1060000,4000000,45,48,false,WALL)<0 && measures==0,"manual focus kept");
        check(until(r,20000000,20600000,20,48,false,WALL)==20120000,"next start");
        // Autofocus by the user: the steps go back to 0 and the correction resumes.
        r=new FocusRules(30,48);
        r.sample(1000000,30,TELE,48,false);
        check(r.sample(1030000,42,TELE,0,false)==Act.MEASURE,"resumed");

        // Only the app restarted, in the middle of a film. Bad readings do nothing.
        r=new FocusRules(40,0);
        check(r.sample(5000000,43,TELE,0,false)==Act.NONE,"not a start");
        check(r.sample(5330000,-999,TELE,0,false)==Act.NONE && r.sample(5360000,Double.NaN,TELE,0,false)==Act.NONE,"no reading");
        r=new FocusRules(Double.NaN,0);
        check(r.sample(5000000,33,TELE,0,true)==Act.REMEMBER && r.reference()==33,"first use");
        check(!r.zoomMatters(33.5) && r.zoomMatters(36),"zoom read only when useful");
        check(r.keystone(5100000) && !r.keystone(5300000),"JMGO's keystone at a start");

        // Switched on: refocus once, unless the user focuses by hand first.
        r=new FocusRules(Double.NaN,0);
        r.ask(5000000,0);
        check(until(r,5000000,6000000,30,0,false,WALL)==5060000 && !r.pending(),"asked");
        r.ask(5090000,0);
        check(r.sample(5090000,30,TELE,48,false)==Act.REMEMBER && !r.pending(),"focused by hand instead");
        System.out.println("FocusRules OK");
    }
}
