package com.jmgo.setting.diagnostics;

/** One finite operation. No periodic task, no inference about the chip. */
final class DblCycle {
    static final int DBL=0x380;
    interface Device {
        int get(int index) throws Exception;
        boolean setDbl(int value) throws Exception;
        boolean ready();
        boolean unchanged();
        int saved();
        void settle();
    }

    static String run(Device d) throws Exception {
        if (!d.ready() || d.saved()!=1) return "Skipped · AI DBL off or unavailable";
        if (d.get(0x200)!=100 || d.get(0x64)!=-1) return "Skipped · brightness or mode";
        int aperture=d.get(0x213);
        if (aperture<200 || aperture>500 || aperture%100!=0) return "Skipped · aperture";
        if (d.get(0x3b1)!=0) return "Skipped · auto contrast or no reading";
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
        return off ? "OFF → ON sent · chip unverified" : "ON sent · OFF unconfirmed";
    }
}
