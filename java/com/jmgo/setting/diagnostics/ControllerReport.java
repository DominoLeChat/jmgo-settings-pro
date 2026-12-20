package com.jmgo.setting.diagnostics;

import java.util.Arrays;

/** Only typed getters already used by the KD11CN settings app. */
final class ControllerReport {
    private static final int[] ids={0x380,0x214,0x3b1,0x20a,0x3b3,0x200,0x64,0x213,0x212,0x205,0x202,0x207};
    private static final String[] names={"AI DBL","Dynamic iris","Auto contrast","Anti-rainbow",
        "High-speed MEMC","Brightness","Brightness mode","Aperture","Aperture gears","FPGA version",
        "LSR enable · raw","LSR wheel speed · raw"};
    String nodes="unavailable";
    private final String[] values=new String[ids.length];
    final long start;
    private int count;
    ControllerReport(long now) { start=now; }
    interface Reader { Object get(String method,int index) throws Exception; }
    boolean complete() { return count==ids.length; }
    void next(Reader reader) throws Exception {
        int id=ids[count];
        Object raw=reader.get(id==0x212?"getArray":id==0x205?"getString":"getChecked",id);
        String s="unavailable";
        if (raw instanceof Integer) {
            int v=(Integer)raw;
            if (v==Integer.MIN_VALUE && count<10) throw new IllegalStateException("service unavailable");
            if (count>=10) s=v<0?"unavailable":v+" (unverified)";
            else if (count<5) s=v==1?"ON (1)":v==0?"OFF (0)":"unknown ("+v+")";
            else if (id==0x213 && v>=100 && v<=700) s="F/"+(v/100.0)+" ("+v+")";
            else s=v<0 && id!=0x64 ? "unknown ("+v+")" : Integer.toString(v);
        } else if (raw instanceof int[]) {
            int[] a=(int[])raw;
            if (a.length>0 && a.length<=16) s=Arrays.toString(a);
        } else if (raw instanceof String) {
            String v=((String)raw).trim();
            if (v.matches("[ -~]{1,64}")) s=v;
        }
        values[count++]=s;
    }
    String display(long now,ControllerReport previous) {
        long age=(now-start)/1000;
        StringBuilder b=new StringBuilder("JMGO DLP service · ").append(age).append("s ago");
        if (age>30) b.append(" · STALE");
        if (previous!=null) b.append(" · changes vs mark");
        for (int i=0;i<count;i++) {
            b.append("\n0x").append(Integer.toHexString(ids[i])).append("   ").append(names[i])
                .append("   ").append(values[i]);
            if (previous!=null && !values[i].equals(previous.values[i]))
                b.append("   (was ").append(previous.values[i]).append(")");
        }
        return b.append("\nDriver nodes · ").append(nodes).toString();
    }
}
