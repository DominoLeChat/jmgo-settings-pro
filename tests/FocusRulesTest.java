package com.jmgo.setting.diagnostics;

import com.jmgo.setting.diagnostics.FocusRules.Act;
import com.jmgo.setting.diagnostics.FocusRules.Wall;

public class FocusRulesTest {
    private static void check(boolean ok,String what) { if (!ok) throw new AssertionError(what); }
    private static final double TELE=1.7;

    public static void main(String[] args) {
        check(FocusRules.steps(10)==0 && FocusRules.steps(27.5)==45 && FocusRules.steps(60)==210 && FocusRules.steps(75)==210,"JMGO table");
        check(FocusRules.factor(1.7)==1 && Math.abs(FocusRules.factor(0.88)-2.5)<1e-9 && FocusRules.factor(Double.NaN)==1,"zoom");

        // Cold start after a warm evening: one refocus, not before the picture has settled.
        FocusRules r=new FocusRules(42,0);
        check(r.sample(20000,21,TELE,0,true,Wall.SAME)==Act.NONE,"too early");
        check(r.sample(50000,21,TELE,0,true,Wall.SAME)==Act.NONE,"45 s after the first sample");
        check(r.sample(80000,21,TELE,0,true,Wall.SAME)==Act.CHECK,"cold start");
        r.done(80000,21);

        // Slow warm-up, one sample every 30 s: JMGO's own check never sees it.
        int moves=0; long lastMove=0; double worst=0;
        for (long t=110000;t<2*3600000;t+=30000) {
            double lens=21+24*(1-Math.exp(-(t-80000)/1500000.0));
            worst=Math.max(worst,Math.abs(FocusRules.steps(lens)-FocusRules.steps(r.reference())));
            if (r.sample(t,lens,TELE,0,true,Wall.SAME)!=Act.CHECK) continue;
            check(t-Math.max(lastMove,80000)>=FocusRules.EVERY,"spacing");
            r.done(t,lens); lastMove=t; moves++;
        }
        check(moves>=3 && moves<=5,"few movements: "+moves);
        check(worst<60,"drift stays small: "+worst);

        // Same temperature at the next start: leave the lens alone.
        r=new FocusRules(30,0);
        r.sample(20000,31,TELE,0,true,Wall.SAME);
        check(r.sample(80000,31,TELE,0,true,Wall.SAME)==Act.NONE,"nothing to correct");

        // A manual focus is kept until the next start.
        r=new FocusRules(30,0);
        r.sample(1000000,30,TELE,0,false,Wall.SAME);
        check(r.sample(1030000,30,TELE,48,false,Wall.SAME)==Act.REMEMBER && r.manual()==48,"manual focus noticed");
        for (long t=1060000;t<4000000;t+=30000) check(r.sample(t,45,TELE,48,false,Wall.SAME)==Act.NONE,"manual focus kept");
        check(r.sample(20000000,20,TELE,48,false,Wall.SAME)==Act.NONE,"woken up, settling");
        check(r.sample(20060000,20,TELE,48,false,Wall.SAME)==Act.CHECK,"next start");
        // Autofocus by the user: the steps go back to 0 and the correction resumes.
        r=new FocusRules(30,48);
        r.sample(1000000,30,TELE,48,false,Wall.SAME);
        check(r.sample(1030000,42,TELE,0,false,Wall.SAME)==Act.CHECK,"resumed");

        // Only the app restarted, in the middle of a film.
        r=new FocusRules(40,0);
        check(r.sample(5000000,43,TELE,0,false,Wall.SAME)==Act.NONE,"not a start");
        r=new FocusRules(20,0);
        check(r.sample(5000000,40,TELE,0,false,Wall.SAME)==Act.CHECK,"drift");
        r.done(5000000,20);
        check(r.sample(5030000,40,TELE,0,false,Wall.SAME)==Act.NONE && r.sample(5300000,40,TELE,0,false,Wall.SAME)==Act.CHECK,"at most every five minutes");
        check(r.sample(5330000,-999,TELE,0,false,Wall.SAME)==Act.NONE && r.sample(5360000,Double.NaN,TELE,0,false,Wall.SAME)==Act.NONE,"no reading");
        r=new FocusRules(Double.NaN,0);
        check(r.sample(5000000,33,TELE,0,true,Wall.SAME)==Act.REMEMBER && r.reference()==33,"first use");

        // Where is the wall?
        check(FocusRules.wall(2900,3000)==Wall.SAME && FocusRules.wall(3300,3000)==Wall.SAME,"the wall");
        check(FocusRules.wall(1500,3000)==Wall.CLOSER && FocusRules.wall(3000,1500)==Wall.FARTHER,"person, or last focus on a person");
        check(FocusRules.wall(65534,3000)==Wall.UNSURE && FocusRules.wall(0,3000)==Wall.UNSURE && FocusRules.wall(3000,0)==Wall.UNSURE,"unknown");

        // Series: a median that nearly all measures agree with.
        int[] s={3000,3010,2990,3005,2995,3000,3010,2990,3005,2995,3000,3010,2990,3005,2995};
        check(FocusRules.median(s)==3000,"steady");
        s[3]=65534; s[9]=1200;
        check(Math.abs(FocusRules.median(s)-3000)<=10,"two wrong measures");
        s[12]=1300;
        check(FocusRules.median(s)==0,"three: someone walked past");
        check(FocusRules.median(new int[]{3000})==0,"stopped early");
        for (int i=0;i<s.length;i++) s[i]=2000+40*i;
        check(FocusRules.median(s)==0,"someone moving");

        // Cold start with someone sitting in front: never on them, and the correction is kept for later.
        r=new FocusRules(42,0);
        r.sample(20000,21,TELE,0,true,Wall.CLOSER);
        for (long t=80000;t<800000;t+=30000) {
            check(r.sample(t,21,TELE,0,true,Wall.CLOSER)==Act.CHECK && !r.needed(Wall.CLOSER) && !r.needed(Wall.UNSURE),"waiting");
            r.blocked();
        }
        check(r.sample(800000,21,TELE,0,true,Wall.SAME)==Act.CHECK && r.needed(Wall.SAME),"they left");
        r.done(800000,21);
        check(r.sample(830000,21,TELE,0,true,Wall.SAME)==Act.NONE,"done once");
        // The last focus was made on someone: the wall is farther, at a start or later.
        r=new FocusRules(30,0);
        r.sample(20000,30,TELE,0,true,Wall.FARTHER);
        check(r.sample(80000,30,TELE,0,true,Wall.FARTHER)==Act.CHECK && r.needed(Wall.FARTHER),"back to the wall");
        r=new FocusRules(30,0);
        check(r.sample(5000000,30,TELE,0,false,Wall.FARTHER)==Act.CHECK,"also later");
        // One wrong measure at a start, then a good series: nothing to do.
        r=new FocusRules(30,0);
        r.sample(20000,30,TELE,0,true,Wall.CLOSER);
        check(r.sample(80000,30,TELE,0,true,Wall.CLOSER)==Act.CHECK && !r.needed(Wall.SAME),"no reason to move");
        r.clear();
        check(r.sample(110000,30,TELE,0,true,Wall.CLOSER)==Act.NONE,"people walking past later do not matter");
        check(r.keystone(100000) && !r.keystone(300000),"JMGO's keystone at a start");
        // Switched on while someone stands there.
        r=new FocusRules(Double.NaN,0);
        r.ask(0);
        check(r.sample(5000000,30,TELE,0,false,Wall.CLOSER)==Act.CHECK,"asked");
        r.blocked();
        check(r.sample(5030000,30,TELE,0,false,Wall.SAME)==Act.CHECK && r.needed(Wall.SAME),"still asked");
        r.done(5030000,30);
        check(r.sample(5060000,30,TELE,0,false,Wall.SAME)==Act.NONE,"answered");
        r.ask(0);
        check(r.sample(5090000,30,TELE,48,false,Wall.SAME)==Act.REMEMBER && r.sample(5120000,30,TELE,48,false,Wall.SAME)==Act.NONE,"focused by hand instead");
        System.out.println("FocusRules OK");
    }
}
