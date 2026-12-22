package com.jmgo.setting.diagnostics;

import java.util.Locale;

/** Figures from one recording of laser levels and iris positions. No Android dependency, no projector calls. */
final class LightRecord {
    /** Driver values that the JMGO service uses for 100 % brightness on KD11CN. */
    private static final int[] FULL={1023,950,920};
    /** Lens iris motor positions on KD11CN, F/2 to F/7. The dynamic iris uses 1 for F/2, which avoids a motor reset. */
    private static final int[] STOPS={0,100,148,172,216,244};
    /** Lower limit of each level band, in percent. */
    private static final int[] BANDS={75,50,25,10,0};
    /** Smaller changes are not counted as a change of direction. */
    private static final double REVERSAL=2;

    final String title;
    private final long[][] sum=new long[BANDS.length][3];
    private final int[] count=new int[BANDS.length], lo={65536,65536,65536}, hi={0,0,0}, at=new int[STOPS.length];
    private long first=-1, last, stepGap;
    private int samples, zeros, failed, irisSamples, elsewhere, moves, reversals, direction;
    private int position=-1;
    private double min=1000, max=-1, total, previous=-1, step, extreme;
    private long previousAt;
    private final java.util.ArrayList<Double> levels=new java.util.ArrayList<>();

    LightRecord(String title) { this.title=title; }

    /** Percent of the full driver values, all channels together. */
    static double level(int[] rgb) {
        return 100.0*(rgb[0]+rgb[1]+rgb[2])/(FULL[0]+FULL[1]+FULL[2]);
    }

    /** Parses the driver line, for example R1023G950B920C0. Null when it is not one. */
    static int[] parse(String raw) {
        if (raw==null) return null;
        java.util.regex.Matcher m=java.util.regex.Pattern.compile("^R(\\d{1,5})G(\\d{1,5})B(\\d{1,5})(?:\\D.*)?$").matcher(raw.trim());
        return m.matches() ? new int[]{Integer.parseInt(m.group(1)),Integer.parseInt(m.group(2)),
            Integer.parseInt(m.group(3))} : null;
    }

    /** Index of the aperture, or -1 between two apertures. */
    private static int index(int position) {
        for (int i=0;i<STOPS.length;i++) if (STOPS[i]==position || (i==0 && position==1)) return i;
        return -1;
    }

    static String stop(int position) {
        int i=index(position);
        if (i>=0) return "F/"+(i+2);
        return position<0 ? "—" : "position "+position;
    }

    /** @param rgb null when the driver could not be read. @param iris stored motor position, or negative. */
    synchronized void add(long time,int[] rgb,int iris) {
        if (first<0) first=time;
        last=time;
        if (iris>=0) {
            if (position>=0 && iris!=position) moves++;
            position=iris;
            irisSamples++;
            int i=index(iris);
            if (i>=0) at[i]++; else elsewhere++;
        }
        if (rgb==null) { failed++; previous=-1; return; }
        // The driver can also print zeros after a failed chip read. Keep them out of the figures.
        if (rgb[0]==0 && rgb[1]==0 && rgb[2]==0) { zeros++; previous=-1; return; }
        double level=level(rgb);
        samples++;
        total+=level;
        levels.add(level);
        min=Math.min(min,level);
        max=Math.max(max,level);
        int band=0;
        while (band<BANDS.length-1 && level<BANDS[band]) band++;
        count[band]++;
        for (int i=0;i<3;i++) {
            sum[band][i]+=rgb[i];
            lo[i]=Math.min(lo[i],rgb[i]);
            hi[i]=Math.max(hi[i],rgb[i]);
        }
        if (previous>=0 && Math.abs(level-previous)>step) {
            step=Math.abs(level-previous);
            stepGap=time-previousAt;
        }
        if (samples==1) extreme=level;
        else if (direction>=0 ? level>extreme : level<extreme) {
            if (direction==0 && level-extreme>=REVERSAL) direction=1;
            if (direction!=0) extreme=level;
        } else if (Math.abs(level-extreme)>=REVERSAL) {
            if (direction!=0) reversals++;
            direction=level>extreme ? 1 : -1;
            extreme=level;
        }
        previous=level;
        previousAt=time;
    }

    private static String f(String format,Object... values) { return String.format(Locale.US,format,values); }

    private String drift(int band,int reference,int channel) {
        double now=(double)sum[band][channel]/sum[band][1], then=(double)sum[reference][channel]/sum[reference][1];
        return f("%+.1f %%",100*(now/then-1));
    }

    /** Share of samples within one point of the lowest level. A long stay there points to a real floor. */
    private long atLowest() {
        int n=0;
        for (double l:levels) if (l<=min+1) n++;
        return Math.round(100.0*n/samples);
    }

    synchronized String show() {
        StringBuilder b=new StringBuilder(title);
        b.append(f("\n%.0f s · %d samples · %d all zero · %d unreadable",first<0 ? 0 : (last-first)/1000.0,samples,zeros,failed));
        if (samples>0) {
            b.append(f("\nLevel   min %.1f %% · average %.1f %% · max %.1f %%",min,total/samples,max));
            b.append("\nRaw");
            for (int i=0;i<3;i++) b.append("   ").append("RGB".charAt(i)).append(" ").append(lo[i]).append("–").append(hi[i]);
            b.append("\nAt the lowest level   ").append(atLowest()).append(" % of samples");
            if (max-min<0.5) b.append("\nThe level did not move");
            else b.append(f("\nBiggest step   %.1f %% in %.2f s · changes of direction   %.0f per minute",step,stepGap/1000.0,
                last>first ? reversals*60000.0/(last-first) : 0));
            int reference=-1;
            for (int i=0;i<BANDS.length;i++) {
                if (count[i]==0) continue;
                b.append(f("\n%s %%   %d %% of samples   [%d, %d, %d]",i==0 ? "75+" : BANDS[i]+"–"+BANDS[i-1],
                    Math.round(100.0*count[i]/samples),sum[i][0]/count[i],sum[i][1]/count[i],sum[i][2]/count[i]));
                if (reference<0) { reference=i; b.append("   colour reference"); }
                else if (sum[i][1]>0 && sum[reference][1]>0)
                    b.append("   red ").append(drift(i,reference,0)).append(" · blue ").append(drift(i,reference,2));
            }
        }
        if (irisSamples>0) {
            b.append("\nLens iris");
            for (int i=0;i<STOPS.length;i++) if (at[i]>0)
                b.append(f("   F/%d %d %%",i+2,Math.round(100.0*at[i]/irisSamples)));
            if (elsewhere>0) b.append(f("   other %d %%",Math.round(100.0*elsewhere/irisSamples)));
            b.append(" · moves   ").append(moves);
        }
        return b.toString();
    }
}
