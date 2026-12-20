package com.jmgo.setting.diagnostics;

import java.util.ArrayDeque;
import java.util.Iterator;

/** In-memory history of existing driver samples. No projector calls. */
final class LightTrace {
    private static final class Row {
        final long time;
        final int[] rgb;
        final String state;
        Row(long t,int[] v,String s) { time=t; rgb=v; state=s; }
    }
    private final ArrayDeque<Row> rows=new ArrayDeque<>();
    private long wake=-1,cycle=-1;
    synchronized void wake(long time) { wake=time; cycle=-1; }
    synchronized void sent(long time) { cycle=time; }
    synchronized void add(long t,int[] rgb,String saved,String light,String aperture) {
        if (rgb==null || rgb.length!=3) return;
        for (int v:rgb) if (v<0 || v>65535) return;
        if (rows.size()==180) rows.removeFirst();
        rows.addLast(new Row(t,rgb.clone(),saved+"     "+light+"     "+aperture));
    }
    private static String ago(long now,long time) {
        return time<0?"—":(now-time)/1000+"s ago";
    }
    synchronized String show(long now) {
        StringBuilder b=new StringBuilder("Driver RGB · last 90s · newest first\nMonitor wake  ")
            .append(ago(now,wake)).append("     OFF → ON sent  ").append(ago(now,cycle));
        int[] lo={65536,65536,65536}, hi={0,0,0};
        StringBuilder lines=new StringBuilder();
        int n=0;
        for (Iterator<Row> i=rows.descendingIterator();i.hasNext();) {
            Row r=i.next();
            if (now-r.time>90000) break;
            for (int j=0;j<3;j++) {
                lo[j]=Math.min(lo[j],r.rgb[j]);
                hi[j]=Math.max(hi[j],r.rgb[j]);
            }
            lines.append("\n").append((now-r.time)/1000).append("s     ")
                .append(java.util.Arrays.toString(r.rgb)).append("     ").append(r.state);
            n++;
        }
        if (n==0) return b+"\nNo recent RGB samples · open the quick panel first";
        b.append("\nSamples  ").append(n).append("     Min / max by channel");
        for (int j=0;j<3;j++) b.append("    ").append("RGB".charAt(j)).append(" ").append(lo[j]).append("–").append(hi[j]);
        return b+"\nDriver units · no optical measurement\nAge     [ R, G, B ]      DBL saved   Light %   F/"+lines;
    }
}
