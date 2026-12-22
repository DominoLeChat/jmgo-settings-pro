package com.jmgo.setting.diagnostics;

import java.util.Locale;

/** Wording and state of the cards at the top of DLP diagnostics. No Android dependency, no projector calls. */
final class DlpSummary {
    /** PLAIN is a value that is neither good nor bad. */
    static final int PLAIN=-1, UNKNOWN=0, GOOD=1, WARN=2, HOT=3;
    /** Older readings say nothing about the present. Same limit as the DMD alert. */
    static final long STALE=30;

    static final class Card {
        final String title, value, note;
        final int level;
        /** Short reason for the headline. Null when there is nothing to report. */
        final String alert;
        Card(String title,String value,String note,int level,String alert) {
            this.title=title; this.value=value; this.note=note; this.level=level; this.alert=alert;
        }
    }
    private DlpSummary() {}

    static String number(double v) {
        if (Double.isNaN(v) || Double.isInfinite(v)) return "—";
        String s=String.format(Locale.US,"%.1f",v);
        return s.endsWith(".0") ? s.substring(0,s.length()-2) : s;
    }
    static String ago(long seconds) {
        return seconds<60 ? seconds+" s ago" : seconds<3600 ? seconds/60+" min ago" : seconds/3600+" h ago";
    }
    private static boolean limit(double v) { return v>30 && v<150; }

    /** @param age seconds since the chip was read, negative when it was not. */
    static Card chip(int wanted,int actual,long age) {
        String title="AI DBL", asked=wanted==1 ? "ON" : wanted==0 ? "OFF" : "—";
        if (age<0 || (actual!=0 && actual!=1))
            return new Card(title,asked,age<0 ? "Saved setting · chip not read yet" : "Saved setting · chip state unknown",UNKNOWN,null);
        String chip=actual==1 ? "ON" : "OFF";
        if (wanted!=0 && wanted!=1) return new Card(title,chip,"Read from the chip "+ago(age),UNKNOWN,null);
        if (actual==wanted) return new Card(title,chip,"Confirmed by the chip "+ago(age),GOOD,null);
        return new Card(title,chip,"Requested "+asked+" · chip read "+ago(age),WARN,"AI DBL differs from the setting");
    }

    static Card lasers(boolean fresh,double t,double derate,double shutdown) {
        String title="Lasers";
        if (!fresh || !(t>0 && t<160)) return new Card(title,"—","No recent reading",UNKNOWN,null);
        String value=number(t)+" °C";
        if (!limit(derate)) return new Card(title,value,"Limit not reported",UNKNOWN,null);
        String note="Brightness drops at "+number(derate)+" °C";
        if (limit(shutdown) && t>=shutdown)
            return new Card(title,value,"Shutdown at "+number(shutdown)+" °C",HOT,"Lasers at their shutdown temperature");
        if (t>=derate) return new Card(title,value,note,HOT,"Lasers too hot");
        if (HeatRules.early(t,derate)) return new Card(title,value,note,WARN,"Lasers close to their limit");
        return new Card(title,value,note,GOOD,null);
    }

    static Card dmd(boolean fresh,double t,double shutdown) {
        String title="DMD chip";
        // 10 and 11 stand for a chip update and stopped fans.
        if (!fresh || !(t>0 && t<160) || t==10 || t==11) return new Card(title,"—","No recent reading",UNKNOWN,null);
        String value=number(t)+" °C";
        if (!limit(shutdown)) return new Card(title,value,"Limit not reported",UNKNOWN,null);
        String note="Shutdown at "+number(shutdown)+" °C";
        if (t>=shutdown) return new Card(title,value,note,HOT,"DMD chip at its shutdown temperature");
        if (t>=shutdown-5) return new Card(title,value,note,WARN,"DMD chip close to its limit");
        return new Card(title,value,note,GOOD,null);
    }

    /** Speeds in RPM, negative when missing. */
    static Card fans(boolean fresh,int first,int second,double duty,boolean firstStopped,boolean secondStopped) {
        String title="Fans";
        if (!fresh || (first<0 && second<0)) return new Card(title,"—","No recent reading",UNKNOWN,null);
        String value=(first<0 ? "—" : first)+" / "+(second<0 ? "—" : second)+" RPM";
        if (firstStopped || secondStopped) {
            String which=firstStopped && secondStopped ? "Both fans" : firstStopped ? "Fan 1" : "Fan 2";
            return new Card(title,value,"Let the projector cool, then turn it off",HOT,which+" stopped");
        }
        // One zero can be a missed measurement. Only three in a row count as a stop.
        if (first<=0 || second<=0) return new Card(title,value,"One reading missed · checking again",UNKNOWN,null);
        String note=duty>=0 ? "Running at "+number(duty)+" % power" : "Power not reported";
        return new Card(title,value,note,GOOD,null);
    }

    /** @param stop position of the lens iris as text, or null. @param dynamic 1, 0 or negative when unknown. */
    static Card iris(String stop,int dynamic,String today) {
        String mode=dynamic<0 ? "Mode unknown" : dynamic>0 ? "Dynamic" : "Fixed";
        return new Card("Iris",stop==null ? "—" : stop,mode+(today==null ? "" : " · "+today+("1".equals(today) ? " move" : " moves")+" today"),
            stop==null ? UNKNOWN : PLAIN,null);
    }

    static Card light(boolean fresh,String menu,String estimate) {
        if (!fresh || "—".equals(menu)) return new Card("Brightness","—","No recent reading",UNKNOWN,null);
        // Both use the ten steps of the JMGO brightness menu. The estimate only exists with AI DBL.
        return new Card("Brightness",menu+" / 10","—".equals(estimate) ? "Menu level" : "Menu level · estimated output "+estimate+" / 10",PLAIN,null);
    }

    static int worst(Card... cards) {
        int level=GOOD;
        for (Card c:cards) level=Math.max(level,c.level);
        return level;
    }

    /** Only the temperatures and fans can earn "normal". The other cards add their own reason when they have one. */
    static String headline(Card chip,Card lasers,Card dmd,Card fans) {
        StringBuilder b=new StringBuilder();
        for (int level=HOT;level>=WARN;level--)
            for (Card c:new Card[]{fans,lasers,dmd,chip})
                if (c.level==level && c.alert!=null) b.append(b.length()==0 ? "" : " · ").append(c.alert);
        if (b.length()>0) return b.toString();
        int known=0;
        for (Card c:new Card[]{fans,lasers,dmd}) if (c.level==GOOD) known++;
        return known==3 ? "Temperatures and fans are normal" : known==0 ? "Waiting for readings" : "Some readings are missing";
    }
}
