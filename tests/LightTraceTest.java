package com.jmgo.setting.diagnostics;

public class LightTraceTest {
    static void check(boolean b) { if (!b) throw new AssertionError(); }
    public static void main(String[] args) {
        LightTrace trace=new LightTrace();
        trace.add(0,new int[]{-1,2,3},"ON","100","2");
        trace.add(1,null,"ON","100","2");
        check(trace.show(2).contains("No recent"));
        int[] rgb={900,890,800};
        trace.add(1000,rgb,"ON","100","2");
        rgb[0]=400;
        trace.add(2000,rgb,"OFF","100","3");
        trace.wake(3000);
        trace.sent(15000);
        String out=trace.show(16000);
        check(out.contains("R 400–900") && out.contains("sent  1s ago"));
        check(out.indexOf("[400")<out.indexOf("[900"));
        trace.wake(20000);
        check(trace.show(91001).contains("Samples  1") && trace.show(92001).contains("No recent"));
        for(int i=0;i<200;i++) trace.add(93000+i,rgb,"ON","100","2");
        check(trace.show(94000).contains("Samples  180"));
        System.out.println("Light trace tests passed");
    }
}
