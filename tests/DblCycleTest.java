package com.jmgo.setting.diagnostics;

public final class DblCycleTest {
    static final class Fake implements DblCycle.Device {
        int saved=1, bright=100, mode=-1, aperture=200, contrast=0, dbl=1, reads;
        boolean awake=true, changed, during, refuse, changeAtRead, hot;
        String writes="";
        public int get(int i) {
            reads++;
            switch(i) {
                case 0x200: return bright;
                case 0x64: return mode;
                case 0x213: return aperture;
                case 0x3b1: return contrast;
                case 0x380: if (changeAtRead) saved=0; return dbl;
                default: throw new AssertionError(i);
            }
        }
        public boolean setDbl(int v) { writes+=v; return !refuse; }
        public boolean ready() { return awake; }
        public boolean unchanged() { return !changed; }
        public boolean cool() { return !hot; }
        public int saved() { return saved; }
        public void settle() { if (during) changed=true; }
    }
    static void run(Fake f,String expected) throws Exception {
        String status=DblCycle.run(f);
        if (!expected.equals(f.writes) || f.reads>5) throw new AssertionError(status+" "+f.writes);
        if (f.refuse && !status.contains("unconfirmed")) throw new AssertionError(status);
    }
    public static void main(String[] args) throws Exception {
        for (int a : new int[]{200,300,400,500}) {
            Fake f=new Fake(); f.aperture=a; run(f,"01");
        }
        for (int a : new int[]{-1,0,2,100,550,599,600,700}) {
            Fake f=new Fake(); f.aperture=a; run(f,"");
        }
        Fake f=new Fake(); f.saved=0; run(f,""); if(f.reads!=0) throw new AssertionError();
        f=new Fake(); f.saved=-1; run(f,"");
        f=new Fake(); f.dbl=0; run(f,"");
        f=new Fake(); f.mode=Integer.MIN_VALUE; run(f,"");
        f=new Fake(); f.mode=0; run(f,"");
        f=new Fake(); f.bright=99; run(f,"");
        f=new Fake(); f.contrast=1; run(f,"");
        f=new Fake(); f.hot=true; run(f,"");
        f=new Fake(); f.awake=false; run(f,"");
        f=new Fake(); f.changed=true; run(f,"");
        f=new Fake(); f.changeAtRead=true; run(f,"");
        f=new Fake(); f.during=true; run(f,"0");
        f=new Fake(); f.refuse=true; run(f,"01");
        System.out.println("DBL cycle tests passed");
    }
}
