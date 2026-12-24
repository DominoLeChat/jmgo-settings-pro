package com.jmgo.setting.diagnostics;

public class StabilityTest {
    private static void check(boolean ok,String what) { if (!ok) throw new AssertionError(what); }

    public static void main(String[] args) {
        check(StabilityRules.abrupt(8,7,1000,false),"power lost with the picture on");
        check(!StabilityRules.abrupt(8,7,1000,true),"normal shutdown or standby");
        check(!StabilityRules.abrupt(7,7,1000,false),"only the app restarted");
        check(!StabilityRules.abrupt(7,0,0,false),"first start of this version");

        check(StabilityRules.reason(2,true)==null,"killed by JMGO at standby");
        check("Stopped by the system".equals(StabilityRules.reason(2,false)),"killed with the picture on");
        check("Out of memory".equals(StabilityRules.reason(3,true)),"memory");
        check("App not responding".equals(StabilityRules.reason(6,false)),"frozen");
        check(StabilityRules.reason(10,false)==null && StabilityRules.reason(1,false)==null,"user or own exit");

        check("23 Dec 21:14 · 85 MB free · app 190 MB · watchdog".equals(StabilityRules.restart("23 Dec 21:14",85,190,"watchdog")),"restart");
        check("23 Dec 21:14".equals(StabilityRules.restart("23 Dec 21:14",0,0,"")),"restart without values");

        String log="";
        for (int i=0;i<10;i++) log=StabilityRules.append(log,"e"+i,6);
        check(log.equals("e4\ne5\ne6\ne7\ne8\ne9") && "e9".equals(StabilityRules.last(log)),"bounded log");
        check(StabilityRules.last("")==null && StabilityRules.last(null)==null,"empty log");

        long h=3600000,t=1000*h;
        String points="";
        for (int m=0;m<100*60;m++) points=StabilityRules.hourly(points,t+m*60000L,900,140+m/600);
        check(points.split("\n").length==48,"two days of points");
        check("160 MB (3 h ago: 150 MB)".equals(StabilityRules.trend(160,t+",900,150",t+3*h)),"trend");
        check("160 MB".equals(StabilityRules.trend(160,"",t)) && "160 MB".equals(StabilityRules.trend(160,t+",900,150",t+1000)),"no trend yet");
        check(StabilityRules.trend(0,"",t)==null,"unreadable");
        // The clock moved back: start again instead of waiting.
        check(StabilityRules.hourly(t+",1,1",t-h,2,2).endsWith((t-h)+",2,2"),"clock");

        String status="Name:\tx\nVmRSS:\t  145408 kB\nVmSwap:\t    2048 kB\nThreads:\t61\n";
        check(StabilityRules.status(status,"VmRSS")==145408 && StabilityRules.status(status,"VmSwap")==2048,"status");
        check(StabilityRules.status(status,"VmHWM")==0,"missing");

        check(PollRules.delay(100000,-1,false)==PollRules.IDLE,"idle after start");
        check(PollRules.delay(100000,97000,false)==PollRules.FAST,"after a key");
        check(PollRules.delay(100000,90000,false)==PollRules.IDLE,"long after a key");
        check(PollRules.delay(100000,-1,true)==PollRules.FAST,"menu being replaced");
        System.out.println("StabilityTest OK");
    }
}
