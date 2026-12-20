package com.jmgo.setting.diagnostics;

public final class WakeTraceTest {
    private static void check(boolean value) {
        if (!value) throw new AssertionError();
    }
    public static void main(String[] args) {
        WakeTrace g=new WakeTrace();
        check(g.accept(true,false,1000,0));
        check(!g.accept(false,true,3000,0));
        check(!g.accept(false,false,62000,0));
        check(g.accept(false,true,63000,0)); // missed OFF
        check(!g.accept(false,false,64000,0));
        check(g.accept(false,false,124000,2500)); // sleep evidenced
        g.reset();
        check(g.accept(false,true,125000,2500));
        check(WakeTrace.remaining(1,1,125000,124000)==59000);
        check(WakeTrace.remaining(2,1,125000,124000)==0);
        check(WakeTrace.remaining(1,1,184000,124000)==0);
        check(WakeTrace.remaining(1,1,12000,124000)==0);
        String s="";
        for(int i=1;i<=30;i++) s=WakeTrace.prepend("event"+i,s);
        check(s.split("\n").length==12 && s.startsWith("event30\n") && s.endsWith("event19"));
        System.out.println("Wake trace tests passed");
    }
}
