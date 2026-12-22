package com.jmgo.setting.diagnostics;

/** Compares the requested AI DBL state with the chip, then corrects it at most once. */
final class DblCheck {
    /** Anything below zero means that the chip state is not known. */
    static final int UNKNOWN=-1, OTHER=-2, LATER=-3, HOT=-4;

    interface Chip {
        /** Selects the DBL register, then reads it. */
        int read();
        /** Reads without selecting. Only useful right after a DBL command. */
        int peek();
    }

    /** One number is the DBL state. Two are the DMD temperature selected by the JMGO service. */
    static int parse(String raw) {
        if (raw==null) return UNKNOWN;
        String s=raw.trim();
        if (s.matches("-?[0-9]{1,9}([ \\t]+-?[0-9]{1,9})+")) return OTHER;
        if (!s.matches("[0-9]{1,9}")) return UNKNOWN;
        return Integer.parseInt(s)>0 ? 1 : 0;
    }

    static String name(int state) {
        switch (state) {
            case 1: return "ON";
            case 0: return "OFF";
            case OTHER: return "busy with temperature";
            case LATER: return "read less than a minute ago";
            case HOT: return "not read, temperature high or unknown";
            default: return "unreadable";
        }
    }

    static String report(int state) { return state==1 ? "ON" : state==0 ? "OFF" : "unknown"; }

    /** Badge next to the AI DBL switch. Null when there is nothing worth showing. */
    static String badge(int wanted,int actual) {
        if (actual<0 || (wanted!=0 && wanted!=1)) return null;
        if (actual!=wanted) return wanted==1 ? "Not active" : "Still active";
        return wanted==1 ? "Active" : null;
    }
    /** Extra line of the stock help bubble. */
    static String hint(int wanted,int actual) {
        if (badge(wanted,actual)==null) return "";
        return actual==wanted ? "\nConfirmed by the DLP chip" :
            "\nThe DLP chip reports the opposite. See DLP diagnostics for the reason";
    }

    /** Bounded text safe for the panel. */
    static String printable(String raw) {
        String s=raw.trim().replaceAll("[^ -~]"," ");
        return s.isEmpty() ? "(empty)" : s.length()>24 ? s.substring(0,24) : s;
    }

    /** Text at the top of the diagnostics page. A negative age means no reading yet. */
    static String show(int wanted,int actual,long age,String access) {
        String saved=wanted==1 ? "ON" : wanted==0 ? "OFF" : "unknown";
        if (age<0) return "Requested   "+saved+"\nDLP chip   not read yet";
        String verdict=actual<0 || (wanted!=0 && wanted!=1) ? "" : actual==wanted ? " · match" : " · DIFFERENT";
        return "Requested   "+saved+"\nDLP chip   "+name(actual)+verdict+"   ·   "+age+"s ago\nAccess   "+access;
    }

    static String run(DblCycle.Device d,Chip chip) throws Exception {
        if (!d.ready()) return "Skipped · screen inactive or cancelled";
        int wanted=d.saved();
        if (wanted!=0 && wanted!=1) return "Skipped · requested state unknown";
        int actual=chip.read();
        String seen="Requested "+name(wanted)+" · chip "+name(actual);
        if (actual<0 || actual==wanted) return seen;
        String blocked=wanted==1 ? DblCycle.blocked(d) : null;
        if (blocked!=null) return seen+" · not corrected · "+blocked;
        if (d.get(DblCycle.DBL)!=wanted || !d.ready() || !d.unchanged() || d.saved()!=wanted)
            return seen+" · not corrected · state changed";
        if (!d.setDbl(wanted)) return seen+" · correction unconfirmed";
        d.settle();
        int after=chip.peek();
        if (after<0) return seen+" · corrected · result unverified";
        return seen+(after==wanted ? " · corrected · chip " : " · correction failed · chip still ")+name(after);
    }
}
