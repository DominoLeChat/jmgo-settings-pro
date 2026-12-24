package com.jmgo.setting.diagnostics;

/** Decisions and texts of the stability log, without Android. */
final class StabilityRules {
    /** Values of ApplicationExitInfo.getReason(). */
    private static final int SIGNALED=2, LOW_MEMORY=3, CRASH=4, CRASH_NATIVE=5, ANR=6, START=7, RESOURCES=9, DEPENDENCY=12;
    static final int EVENTS=6, HOURS=48;
    private static final long HOUR=3600000;
    private StabilityRules() {}

    /** The previous boot ended while the picture was on, without a shutdown or a standby. */
    static boolean abrupt(int boot,int lastBoot,long seen,boolean closed) {
        return boot>0 && lastBoot>0 && boot!=lastBoot && seen>0 && !closed;
    }

    /**
     * Null when the end is normal. The JMGO service kills the app at each standby with a plain signal, so a signal
     * counts only when the picture was on.
     */
    static String reason(int reason,boolean closed) {
        switch (reason) {
            case SIGNALED: return closed ? null : "Stopped by the system";
            case LOW_MEMORY: return "Out of memory";
            case CRASH: case CRASH_NATIVE: return "App crash";
            case ANR: return "App not responding";
            case START: return "App failed to start";
            case RESOURCES: return "Used too many resources";
            case DEPENDENCY: return "Another service stopped";
            default: return null;
        }
    }

    static String restart(String when,int free,int app,String boot) {
        return when+memory(free,app)+(boot==null || boot.isEmpty() ? "" : " · "+boot);
    }
    static String memory(int free,int app) {
        return (free>0 ? " · "+free+" MB free" : "")+(app>0 ? " · app "+app+" MB" : "");
    }

    /** Newest last, one per line. */
    static String append(String log,String line,int max) {
        String all=log==null || log.isEmpty() ? line : log+"\n"+line;
        String[] rows=all.split("\n");
        StringBuilder out=new StringBuilder();
        for (int i=Math.max(0,rows.length-max);i<rows.length;i++) out.append(out.length()==0 ? "" : "\n").append(rows[i]);
        return out.toString();
    }
    static String last(String log) {
        return log==null || log.isEmpty() ? null : log.substring(log.lastIndexOf('\n')+1);
    }

    /** One "time,free,app" point per hour. */
    static String hourly(String points,long now,int free,int app) {
        String last=last(points);
        if (last!=null) {
            long at=time(last);
            if (at<=now && now-at<HOUR) return points;
        }
        return append(points,now+","+free+","+app,HOURS);
    }
    /** App memory of the oldest point, as "142 MB (12 h ago: 138 MB)". */
    static String trend(int app,String points,long now) {
        if (app<=0) return null;
        if (points==null || points.isEmpty()) return app+" MB";
        String first=points.split("\n")[0];
        String[] cells=first.split(",");
        long hours=(now-time(first))/HOUR;
        return cells.length<3 || hours<1 ? app+" MB" : app+" MB ("+hours+" h ago: "+cells[2]+" MB)";
    }
    private static long time(String point) {
        try { return Long.parseLong(point.split(",")[0]); } catch (NumberFormatException e) { return 0; }
    }

    /** A value of /proc/self/status, in kB for memory. */
    static int status(String text,String key) {
        for (String line:text.split("\n")) if (line.startsWith(key+":")) {
            String digits=line.replaceAll("[^0-9]","");
            try { return Integer.parseInt(digits); } catch (NumberFormatException e) { return 0; }
        }
        return 0;
    }
}
