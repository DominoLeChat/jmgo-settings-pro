package com.jmgo.setting.diagnostics;

public final class LightRecordTest {
    static void has(String text,String part) { if (!text.contains(part)) throw new AssertionError(part+" missing in\n"+text); }
    static void no(String text,String part) { if (text.contains(part)) throw new AssertionError(part+" found in\n"+text); }
    static void same(Object actual,Object expected) {
        if (!java.util.Objects.equals(actual,expected)) throw new AssertionError(actual+" "+expected);
    }
    public static void main(String[] args) {
        same(java.util.Arrays.toString(LightRecord.parse("R1023G950B920C0\n")),"[1023, 950, 920]");
        same(java.util.Arrays.toString(LightRecord.parse("R1G2B3")),"[1, 2, 3]");
        for (String bad:new String[]{null,"","R1G2","error","R-1G2B3","R123456G1B1"}) same(LightRecord.parse(bad),null);
        same(LightRecord.stop(0),"F/2"); same(LightRecord.stop(1),"F/2"); same(LightRecord.stop(148),"F/4");
        same(LightRecord.stop(120),"position 120"); same(LightRecord.stop(-1),"—");
        has(new LightRecord("Empty").show(),"0 samples");

        int[] full={1023,950,920}, half={562,475,414};
        LightRecord steady=new LightRecord("Steady");
        for (int i=0;i<10;i++) steady.add(i*250,full,0);
        String s=steady.show();
        has(s,"The level did not move"); has(s,"max 100.0 %"); has(s,"F/2 100 %"); has(s,"moves   0");

        // Full, half, full, half: two changes of direction in one minute, red up 10 %, blue down 10 %.
        LightRecord dbl=new LightRecord("DBL");
        dbl.add(0,full,0);
        dbl.add(20000,half,100);
        dbl.add(40000,full,100);
        dbl.add(60000,half,148);
        s=dbl.show();
        has(s,"4 samples"); has(s,"lowest level   50 %"); has(s,"per minute"); has(s,"direction   2 per minute");
        has(s,"colour reference"); has(s,"50–75 %   50 % of samples   [562, 475, 414]");
        has(s,"red +9.9 %"); has(s,"blue -10.0 %");
        has(s,"F/3 50 %"); has(s,"moves   2"); has(s,"in 20.00 s");

        // Starting downwards, small noise is not a change of direction.
        LightRecord noise=new LightRecord("Noise");
        for (int i=0;i<=40;i++) noise.add(i*1500,new int[]{900-i%2,840,810},-1);
        no(noise.show(),"Lens iris"); has(noise.show(),"did not move");
        LightRecord down=new LightRecord("Down");
        for (int i=0;i<=40;i++) down.add(i*1500,new int[]{1000-10*i,900-9*i,900-9*i},0);
        has(down.show(),"direction   0 per minute");
        LightRecord up=new LightRecord("Up");
        for (int i=0;i<=40;i++) up.add(i*1500,new int[]{400+3*i,400+3*i,400+3*i},0);
        has(up.show(),"direction   0 per minute");

        // The dynamic iris stores 1 at F/2.
        LightRecord open=new LightRecord("Open");
        open.add(0,full,1); open.add(250,full,100);
        has(open.show(),"F/2 50 %"); no(open.show(),"other");

        // A failed read must not look like a black picture or a big step.
        LightRecord gap=new LightRecord("Gap");
        gap.add(0,full,0); gap.add(250,new int[]{0,0,0},0); gap.add(500,null,0); gap.add(750,full,0);
        s=gap.show();
        has(s,"2 samples · 1 all zero · 1 unreadable"); has(s,"min 100.0 %");
        System.out.println("Light record tests passed");
    }
}
