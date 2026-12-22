package com.jmgo.setting.diagnostics;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/** Compares recent cooling measurements with the first ones made in the same mode. No Android dependency. */
final class CoolingTrend {
    static final int REFERENCE=10, RECENT=5;
    /** Some evenings have no similar reference. Keep enough to find five that do. */
    private static final int KEPT=REFERENCE+2*RECENT;
    private static final int ALIKE=3, DAYS=3, MODES=6;
    /** Percent. The alert needs a clear and repeated rise, and ends when most of it is gone. */
    private static final double RISE=20, EACH=12;

    private final List<CoolingPoint> points=new ArrayList<>();
    private boolean dusty;

    static CoolingTrend parse(String text,boolean dusty) {
        CoolingTrend t=new CoolingTrend();
        for (String s : text.split(";")) {
            CoolingPoint p=CoolingPoint.parse(s);
            if (p!=null) t.points.add(p);
        }
        t.dusty=dusty;
        return t;
    }

    @Override public String toString() {
        StringBuilder b=new StringBuilder();
        for (CoolingPoint p : points) b.append(b.length()==0 ? "" : ";").append(p);
        return b.toString();
    }

    private List<CoolingPoint> in(String mode) {
        List<CoolingPoint> list=new ArrayList<>();
        for (CoolingPoint p : points) if (p.mode.equals(mode)) list.add(p);
        return list;
    }
    private String mode() { return points.isEmpty() ? "" : points.get(points.size()-1).mode; }

    void add(CoolingPoint p) {
        List<CoolingPoint> same=in(p.mode);
        // Keep the reference and the latest measurements of each mode.
        if (same.size()>=KEPT) points.remove(same.get(REFERENCE));
        points.add(p);
        List<String> modes=new ArrayList<>();
        for (int i=points.size()-1;i>=0;i--) if (!modes.contains(points.get(i).mode)) modes.add(points.get(i).mode);
        while (modes.size()>MODES) points.removeAll(in(modes.remove(modes.size()-1)));
        judge();
    }

    /**
     * Rise in percent against reference evenings with a similar room and power, then the same rise less the part that the
     * remaining difference could explain, then the day. Null when no reference evening is similar enough.
     */
    private static double[] rise(CoolingPoint p,List<CoolingPoint> reference) {
        List<CoolingPoint> alike=new ArrayList<>();
        for (CoolingPoint r : reference)
            if (Math.abs(r.room-p.room)<=10 && Math.abs(r.power-p.power)<=25) alike.add(r);
        int n=alike.size();
        if (n<ALIKE) return null;
        double[] value=new double[n], room=new double[n], power=new double[n];
        for (int i=0;i<n;i++) {
            CoolingPoint r=alike.get(i);
            value[i]=r.resistance(); room[i]=r.room; power[i]=r.power;
        }
        double rise=100*(p.resistance()/median(value)-1);
        double doubt=1.5*Math.max(0,Math.abs(p.room-median(room))-3)+0.5*Math.max(0,Math.abs(p.power-median(power))-10);
        return new double[]{rise,rise-doubt,p.day};
    }

    /** Rises of the latest comparable measurements in the current mode, newest first. */
    private List<double[]> rises() {
        List<CoolingPoint> same=in(mode());
        List<double[]> list=new ArrayList<>();
        for (int i=same.size()-1;i>=REFERENCE && list.size()<RECENT;i--) {
            double[] r=rise(same.get(i),same.subList(0,REFERENCE));
            if (r!=null) list.add(r);
        }
        return list;
    }

    private void judge() {
        List<double[]> rises=rises();
        if (rises.size()<RECENT) return;
        double[] sure=column(rises,1);
        int high=0;
        for (double v : sure) if (v>=EACH) high++;
        java.util.Set<Double> days=new java.util.HashSet<>();
        for (double[] r : rises) days.add(r[2]);
        double m=median(sure);
        if (dusty) dusty=m>=EACH;
        else dusty=m>=RISE && high>=RECENT-1 && days.size()>=DAYS;
    }

    boolean dusty() { return dusty; }

    /** Percent more cooling than at the reference, null until enough evenings can be compared. */
    Double extra() {
        List<double[]> rises=rises();
        return rises.size()<ALIKE ? null : median(column(rises,0));
    }

    String status() {
        if (dusty) return "Dust likely";
        int n=in(mode()).size();
        if (n<REFERENCE) return "Learning "+n+" of "+REFERENCE;
        int compared=rises().size();
        if (compared>=RECENT) return "Normal";
        return n>=KEPT ? "Conditions too different" : "Comparing "+compared+" of "+RECENT;
    }

    private static double[] column(List<double[]> rows,int i) {
        double[] v=new double[rows.size()];
        for (int k=0;k<v.length;k++) v[k]=rows.get(k)[i];
        return v;
    }
    private static double median(double[] v) {
        double[] s=v.clone();
        Arrays.sort(s);
        int n=s.length;
        return n%2==1 ? s[n/2] : (s[n/2-1]+s[n/2])/2;
    }
}
