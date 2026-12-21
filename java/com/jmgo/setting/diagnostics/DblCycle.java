package com.jmgo.setting.diagnostics;

/** One finite operation. No periodic task, no inference about the chip. */
final class DblCycle {
    static final int DBL=0x380;
    interface Device {
        int get(int index) throws Exception;
        boolean setDbl(int value) throws Exception;
        boolean ready();
        boolean unchanged();
        boolean cool();
        int saved();
        void settle();
    }

    /** Reason not to turn DBL on now, or null. */
    static String blocked(Device d) throws Exception {
        if (d.get(0x200)!=100 || d.get(0x64)!=-1) return "brightness or mode";
        int aperture=d.get(0x213);
        if (aperture<200 || aperture>500 || aperture%100!=0) return "aperture";
        if (d.get(0x3b1)!=0) return "auto contrast or no reading";
        return d.cool() ? null : "temperature high or unknown";
    }

    static String run(Device d) throws Exception {
        if (!d.ready() || d.saved()!=1) return "Skipped · AI DBL off or unavailable";
        String blocked=blocked(d);
        if (blocked!=null) return "Skipped · "+blocked;
        if (d.get(DBL)!=1 || !d.ready() || !d.unchanged() || d.saved()!=1)
            return "Skipped · state changed";
        // Keep both writes on the same worker. Even a failed acknowledgement
        // can follow a successful OFF. Restore the initial choice unless superseded.
        boolean off=false, on=false;
        try {
            off=d.setDbl(0);
            d.settle();
        } finally {
            if (d.unchanged()) on=d.setDbl(1);
        }
        if (!d.unchanged()) return "Superseded by another adjustment";
        if (!on) return "ON unconfirmed · check AI DBL";
        return off ? "OFF → ON sent" : "ON sent · OFF unconfirmed";
    }
}
