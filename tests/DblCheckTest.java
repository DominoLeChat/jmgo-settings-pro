package com.jmgo.setting.diagnostics;

public final class DblCheckTest {
    static final class Chip implements DblCheck.Chip {
        final int first, after;
        int reads, peeks;
        Chip(int first,int after) { this.first=first; this.after=after; }
        public int read() { reads++; return first; }
        public int peek() { peeks++; return after; }
    }
    static void run(DblCycleTest.Fake f,Chip c,String writes,String text) throws Exception {
        String status=DblCheck.run(f,c);
        if (!f.writes.equals(writes) || !status.contains(text) || c.reads>1 || c.peeks>1)
            throw new AssertionError(status+" / "+f.writes);
    }
    static DblCycleTest.Fake off() {
        DblCycleTest.Fake f=new DblCycleTest.Fake();
        f.saved=0; f.dbl=0;
        return f;
    }
    static void parse(String raw,int expected) {
        if (DblCheck.parse(raw)!=expected) throw new AssertionError(raw+" "+DblCheck.parse(raw));
    }
    static void same(String actual,String expected) {
        if (!java.util.Objects.equals(actual,expected)) throw new AssertionError(actual+" "+expected);
    }
    static void shows(String text,String part) {
        if (!text.contains(part)) throw new AssertionError(text);
    }
    static void cool(String table,boolean expected) {
        if (DblThermal.cool(table)!=expected) throw new AssertionError(table);
    }
    static String table(String laser,String dmd) {
        return "{\"laser1_temperatures\":\"45.5\",\"laser4_temperatures\":\""+laser+
            "\",\"system_temperatures\":\"-999.0\",\"dmd_temperatures\":\""+dmd+"\"}";
    }
    public static void main(String[] args) throws Exception {
        parse("1\n",1); parse("0\n",0); parse(" 2 ",1);
        parse("52 0\n",DblCheck.OTHER); parse("1 0",DblCheck.OTHER);
        for (String s : new String[]{null,"","\n","-1","error","1x","0x1","99999999999"}) parse(s,DblCheck.UNKNOWN);

        run(new DblCycleTest.Fake(),new Chip(1,1),"","chip ON");
        run(off(),new Chip(0,0),"","chip OFF");
        run(new DblCycleTest.Fake(),new Chip(0,1),"1","corrected · chip ON");
        run(new DblCycleTest.Fake(),new Chip(0,0),"1","correction failed");
        run(new DblCycleTest.Fake(),new Chip(0,DblCheck.OTHER),"1","result unverified");
        run(off(),new Chip(1,0),"0","corrected · chip OFF");
        for (int unknown : new int[]{DblCheck.UNKNOWN,DblCheck.OTHER,DblCheck.LATER,DblCheck.HOT})
            run(new DblCycleTest.Fake(),new Chip(unknown,1),"","Requested ON");

        DblCycleTest.Fake f=new DblCycleTest.Fake(); f.saved=-1; run(f,new Chip(0,1),"","unknown");
        f=new DblCycleTest.Fake(); f.awake=false; run(f,new Chip(0,1),"","Skipped");
        f=new DblCycleTest.Fake(); f.bright=70; run(f,new Chip(0,1),"","brightness");
        f=new DblCycleTest.Fake(); f.mode=0; run(f,new Chip(0,1),"","brightness");
        f=new DblCycleTest.Fake(); f.contrast=1; run(f,new Chip(0,1),"","auto contrast");
        f=new DblCycleTest.Fake(); f.hot=true; run(f,new Chip(0,1),"","temperature");
        f=new DblCycleTest.Fake(); f.changed=true; run(f,new Chip(0,1),"","state changed");
        f=new DblCycleTest.Fake(); f.changeAtRead=true; run(f,new Chip(0,1),"","state changed");
        f=new DblCycleTest.Fake(); f.dbl=0; run(f,new Chip(0,1),"","state changed");
        f=new DblCycleTest.Fake(); f.refuse=true; run(f,new Chip(0,1),"1","unconfirmed");

        shows(DblCheck.show(1,1,5,"driver file · raw 1"),"DLP chip   ON · match");
        shows(DblCheck.show(1,0,5,"x"),"OFF · DIFFERENT");
        shows(DblCheck.show(1,DblCheck.UNKNOWN,5,"read failed · X"),"unreadable   ·");
        shows(DblCheck.show(-1,1,5,"x"),"Requested   unknown\nDLP chip   ON   ·");
        shows(DblCheck.show(0,DblCheck.UNKNOWN,-1,""),"not read yet");
        shows(DblCheck.printable("52\t0\n"),"52 0");
        shows(DblCheck.printable("\n"),"(empty)");

        same(DblCheck.badge(1,1),"Active"); same(DblCheck.badge(1,0),"Not active"); same(DblCheck.badge(0,1),"Still active");
        same(DblCheck.badge(0,0),null); same(DblCheck.badge(1,DblCheck.UNKNOWN),null); same(DblCheck.badge(-1,1),null);
        same(DblCheck.hint(1,DblCheck.UNKNOWN),""); shows(DblCheck.hint(1,1),"Confirmed"); shows(DblCheck.hint(1,0),"opposite");
        same(DblCheck.report(1),"ON"); same(DblCheck.report(0),"OFF"); same(DblCheck.report(DblCheck.OTHER),"unknown");

        cool(table("55.0","60"),true); cool(table("55.1","60"),false); cool(table("50","70.5"),false);
        cool(table("50","10.0"),false); cool(table("50","11.0"),false); cool(table("50","-273.0"),false);
        cool(table("-999.0","60"),false); cool(table("NaN","60"),false); cool(table("","60"),false);
        cool("{\"dmd_temperatures\":\"50\"}",false); cool("{\"laser1_temperatures\":\"50\"}",false);
        cool("{\"laser1_temperatures\":50.0,\"dmd_temperatures\":52}",true);
        cool(null,false); cool("",false);
        System.out.println("DBL check tests passed");
    }
}
