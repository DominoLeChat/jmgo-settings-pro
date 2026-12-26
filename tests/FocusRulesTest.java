package com.jmgo.setting.diagnostics;

import com.jmgo.setting.diagnostics.FocusRules.Act;
import com.jmgo.setting.diagnostics.FocusRules.Wall;

public class FocusRulesTest {
    private static void check(boolean ok,String what) { if (!ok) throw new AssertionError(what); }
    private static final int WALL=3000;
    private static int measures, moves, zeros, uses, farther;

    /** One sample as FocusDrift does it. */
    private static void step(FocusRules r,long t,double lens,int steps,boolean start,int distance,boolean person) {
        Act act=r.sample(t,lens,steps,uses,start);
        if (act==Act.MEASURE) { measures++; farther=r.measured(t,distance,person,WALL); if (farther==0) return; }
        else if (act!=Act.FOCUS && act!=Act.ZERO) return;
        moves++;
        if (act==Act.ZERO) { zeros++; uses=0; } else uses++;
        r.done(t,lens);
    }
    private static void run(FocusRules r,long from,long to,double lens,int steps,boolean start,int distance) {
        for (long t=from;t<to;t+=5000) step(r,t,lens,steps,start,distance,false);
    }
    private static void reset() { measures=moves=zeros=uses=farther=0; }

    public static void main(String[] args) {
        check(FocusRules.wall(2900,WALL)==Wall.SAME && FocusRules.wall(3300,WALL)==Wall.SAME,"the wall");
        check(FocusRules.wall(1500,WALL)==Wall.CLOSER && FocusRules.wall(WALL,1500)==Wall.FARTHER,"person, or last focus on a person");
        check(FocusRules.wall(65534,WALL)==Wall.UNSURE && FocusRules.wall(0,WALL)==Wall.UNSURE && FocusRules.wall(WALL,0)==Wall.UNSURE,"unknown");

        // Whole degrees, as JMGO's app sees them.
        check(!FocusRules.moved(31.9,33.2) && FocusRules.moved(31.9,33.3) && FocusRules.moved(31.0,33.3),"warmer");
        check(!FocusRules.moved(31.9,29.1) && FocusRules.moved(31.9,28.9),"cooler");
        check(!FocusRules.moved(12,22.2) && FocusRules.moved(12,22.3) && !FocusRules.moved(61,75) && !FocusRules.moved(15,5),"ends of the table");

        // Cold start after a warm evening: one refocus about a minute later, one measure.
        reset();
        FocusRules r=new FocusRules(42,0);
        run(r,20000,65000,21,0,true,WALL);
        check(moves==0,"too early");
        run(r,65000,600000,21,0,true,WALL);
        check(moves==1 && measures==1,"cold start "+moves+", measures "+measures);

        // Warm-up over three hours, with noise: every second degree, no other measure, and always close.
        reset();
        java.util.Random noise=new java.util.Random(1);
        long lastMove=0; double worst=0;
        for (long t=600000;t<600000+3*3600000L;t+=5000) {
            double real=21+24*(1-Math.exp(-(t-600000)/1500000.0));
            int before=moves;
            step(r,t,real+noise.nextGaussian()*0.1,0,true,WALL,false);
            if (moves>before) { check(t-lastMove>=FocusRules.EVERY,"spacing"); lastMove=t; }
            worst=Math.max(worst,Math.abs(real-r.reference()));
        }
        check(moves>=9 && moves<=12 && measures==0,"warm-up: "+moves+" movements, "+measures+" measures");
        check(worst<2.8,"never far: "+worst);
        System.out.println("Warm-up: "+moves+" movements");
        // Then a steady temperature right on a degree: the lens rests.
        reset();
        for (long t=20000000;t<30000000;t+=5000) step(r,t,45+noise.nextGaussian()*0.15,0,false,WALL,false);
        check(moves<=2,"rests, "+moves);

        // Someone sits in front during the start: the temperature is still followed, never their distance.
        reset();
        r=new FocusRules(42,0);
        run(r,20000,1200000,21,0,true,1500);
        check(moves==1 && farther==0 && measures==1,"person, distance unused");
        // The camera sees someone, or nothing can be read: few tries, then no more.
        reset();
        r=new FocusRules(30,0);
        run(r,20000,2*3600000,30,0,true,65534);
        check(moves==0 && measures==FocusRules.TRIES,"unreadable "+measures);
        r=new FocusRules(30,0);
        r.sample(20000,30,0,0,true);
        check(r.sample(80000,30,0,0,true)==Act.MEASURE && r.measured(80000,4000,true,WALL)==0,"camera");
        check(r.sample(110000,30,0,0,true)==Act.NONE && r.sample(200000,30,0,0,true)==Act.MEASURE,"later");

        // The last focus was made on someone: the wall is farther at the next start, three measures.
        reset();
        r=new FocusRules(30,0);
        run(r,20000,600000,30,0,true,4000);
        check(moves==1 && farther==4000 && measures==3,"back to the wall");
        r=new FocusRules(30,0);
        r.sample(20000,30,0,0,true); r.sample(80000,30,0,0,true);
        check(r.measured(80000,4000,false,WALL)==0 && r.measured(110000,4300,false,WALL)==0 && r.measured(140000,4600,false,WALL)==0,"measures disagree");

        // A manual focus is kept until the next start, or until an autofocus.
        reset();
        r=new FocusRules(30,0);
        r.sample(1000000,30,0,0,false);
        check(r.sample(1030000,30,48,0,false)==Act.REMEMBER && r.manual()==48,"manual focus noticed");
        run(r,1060000,4000000,45,48,false,WALL);
        check(moves==0,"manual focus kept");
        run(r,20000000,20600000,20,48,false,WALL);
        check(moves==1,"next start");
        reset();
        r=new FocusRules(30,48);
        run(r,1000000,1100000,42,48,false,WALL);
        check(moves==0,"kept when only the app restarts");
        run(r,1100000,1200000,42,0,false,WALL);
        check(moves==1,"resumed by an autofocus");

        // Zero of the motor: at a start, never during a film.
        reset(); uses=59;
        r=new FocusRules(30,0);
        run(r,20000,600000,30,0,true,WALL);
        check(moves==0,"not yet");
        uses=60;
        r=new FocusRules(30,0);
        run(r,20000,600000,30,0,true,WALL);
        check(moves==1 && zeros==1 && uses==0,"zero at a start");
        reset(); uses=79;
        r=new FocusRules(30,0);
        run(r,5000000,5600000,40,0,false,WALL);
        check(moves==0 && r.worn(79) && !r.worn(10),"wait for the next start");

        // Bad readings do nothing. First use only remembers, unless asked.
        r=new FocusRules(40,0);
        check(r.sample(5330000,-999,0,0,false)==Act.NONE && r.sample(5360000,Double.NaN,0,0,false)==Act.NONE,"no reading");
        r=new FocusRules(Double.NaN,0);
        check(r.sample(5000000,33,0,0,true)==Act.REMEMBER && r.reference()==33,"first use");
        check(r.keystone(5100000) && !r.keystone(5300000),"JMGO's keystone at a start");
        reset();
        r=new FocusRules(Double.NaN,0);
        r.ask(0);
        run(r,5000000,5600000,30,0,false,WALL);
        check(moves==1,"asked");
        r.ask(0);
        check(r.sample(5605000,30,48,0,false)==Act.REMEMBER && r.sample(5610000,30,48,0,false)==Act.NONE,"focused by hand instead");
        System.out.println("FocusRules OK");
    }
}
