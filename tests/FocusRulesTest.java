package com.jmgo.setting.diagnostics;

import com.jmgo.setting.diagnostics.FocusRules.Act;

public class FocusRulesTest {
    private static void check(boolean ok,String what) { if (!ok) throw new AssertionError(what); }
    private static final double TELE=1.7;

    public static void main(String[] args) {
        check(FocusRules.steps(10)==0 && FocusRules.steps(27.5)==45 && FocusRules.steps(60)==210 && FocusRules.steps(75)==210,"JMGO table");
        check(FocusRules.factor(1.7)==1 && Math.abs(FocusRules.factor(0.88)-2.5)<1e-9 && FocusRules.factor(Double.NaN)==1,"zoom");

        // Cold start after a warm evening: one refocus, not before the picture has settled.
        FocusRules r=new FocusRules(42,0);
        check(r.sample(20000,21,TELE,0,true)==Act.NONE,"too early");
        check(r.sample(50000,21,TELE,0,true)==Act.NONE,"45 s after the first sample");
        check(r.sample(80000,21,TELE,0,true)==Act.FOCUS,"cold start");
        r.done(80000,21);

        // Slow warm-up, one sample every 30 s: JMGO's own check never sees it.
        int moves=0; long lastMove=0; double worst=0;
        for (long t=110000;t<2*3600000;t+=30000) {
            double lens=21+24*(1-Math.exp(-(t-80000)/1500000.0));
            worst=Math.max(worst,Math.abs(FocusRules.steps(lens)-FocusRules.steps(r.reference())));
            if (r.sample(t,lens,TELE,0,true)!=Act.FOCUS) continue;
            check(t-Math.max(lastMove,80000)>=FocusRules.EVERY,"spacing");
            r.done(t,lens); lastMove=t; moves++;
        }
        check(moves>=3 && moves<=5,"few movements: "+moves);
        check(worst<60,"drift stays small: "+worst);

        // Same temperature at the next start: leave the lens alone.
        r=new FocusRules(30,0);
        r.sample(20000,31,TELE,0,true);
        check(r.sample(80000,31,TELE,0,true)==Act.NONE,"nothing to correct");

        // A manual focus is kept until the next start.
        r=new FocusRules(30,0);
        r.sample(1000000,30,TELE,0,false);
        check(r.sample(1030000,30,TELE,48,false)==Act.REMEMBER && r.manual()==48,"manual focus noticed");
        for (long t=1060000;t<4000000;t+=30000) check(r.sample(t,45,TELE,48,false)==Act.NONE,"manual focus kept");
        check(r.sample(20000000,20,TELE,48,false)==Act.NONE,"woken up, settling");
        check(r.sample(20060000,20,TELE,48,false)==Act.FOCUS,"next start");
        // Autofocus by the user: the steps go back to 0 and the correction resumes.
        r=new FocusRules(30,48);
        r.sample(1000000,30,TELE,48,false);
        check(r.sample(1030000,42,TELE,0,false)==Act.FOCUS,"resumed");

        // Only the app restarted, in the middle of a film.
        r=new FocusRules(40,0);
        check(r.sample(5000000,43,TELE,0,false)==Act.NONE,"not a start");
        // Failures wait as well. Bad readings do nothing.
        r=new FocusRules(20,0);
        check(r.sample(5000000,40,TELE,0,false)==Act.FOCUS,"drift");
        r.failed(5000000);
        check(r.sample(5030000,40,TELE,0,false)==Act.NONE && r.sample(5300000,40,TELE,0,false)==Act.FOCUS,"retry later");
        check(r.sample(5330000,-999,TELE,0,false)==Act.NONE && r.sample(5360000,Double.NaN,TELE,0,false)==Act.NONE,"no reading");
        r=new FocusRules(Double.NaN,0);
        check(r.sample(5000000,33,TELE,0,true)==Act.REMEMBER && r.reference()==33,"first use");
        System.out.println("FocusRules OK");
    }
}
