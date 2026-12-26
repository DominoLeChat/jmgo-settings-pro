package com.jmgo.setting.diagnostics;

import android.app.AppOpsManager;
import android.app.usage.EventStats;
import android.app.usage.UsageEvents;
import android.app.usage.UsageStatsManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.PackageManager;
import android.os.IBinder;
import android.os.ParcelFileDescriptor;
import android.os.Process;
import android.util.Log;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/**
 * Reads the screen-on time that Android has kept since the first setup, once. The JMGO service has a place for the hours
 * of the projector (DLP value 172), but nothing in the firmware ever fills it.
 */
final class ScreenTimeReader {
    private static final String TAG="JMGO_SCREEN_TIME", DUMP="android.permission.DUMP";
    private static final long DUMP_LIMIT=20;
    private ScreenTimeReader() {}

    /** Blocks for a few seconds: not for the main thread. */
    static void run(Context c) {
        try {
            if (!usage(c) || !mayDump(c)) grant(c);
            if (!usage(c)) { Log.w(TAG,"Usage access not granted"); return; }
            long full=dump(c);
            // The yearly statistics lose the part of an evening that follows midnight. Used only until the total is readable.
            long ms=full>=0 ? full : yearly(c);
            Log.i(TAG,"Screen on "+ms+" ms"+(full>=0 ? "" : ", from yearly statistics"));
            if (ms>=0) LaserWear.screenTime(ms,full>=0);
        } catch (Exception | LinkageError e) { Log.w(TAG,"Screen-on time not read",e); }
    }

    private static boolean usage(Context c) {
        AppOpsManager ops=(AppOpsManager)c.getSystemService(Context.APP_OPS_SERVICE);
        return ops!=null && ops.checkOpNoThrow(AppOpsManager.OPSTR_GET_USAGE_STATS,Process.myUid(),c.getPackageName())==AppOpsManager.MODE_ALLOWED;
    }
    private static boolean mayDump(Context c) { return c.checkSelfPermission(DUMP)==PackageManager.PERMISSION_GRANTED; }

    /** The same JMGO service that already gives this app its other permissions. Both commands concern this app only. */
    private static void grant(Context c) throws Exception {
        CountDownLatch bound=new CountDownLatch(1);
        IBinder[] service=new IBinder[1];
        ServiceConnection link=new ServiceConnection() {
            @Override public void onServiceConnected(ComponentName n,IBinder b) { service[0]=b; bound.countDown(); }
            @Override public void onServiceDisconnected(ComponentName n) {}
        };
        Intent i=new Intent().setClassName("com.jmgo.systemapi","com.jmgo.systemapi.SettingService");
        try {
            if (!c.bindService(i,link,Context.BIND_AUTO_CREATE) || !bound.await(10,TimeUnit.SECONDS) || service[0]==null) return;
            Object api=Class.forName("com.jmgo.systemapi.ISettings$Stub").getMethod("asInterface",IBinder.class).invoke(null,service[0]);
            java.lang.reflect.Method exec=Class.forName("com.jmgo.systemapi.ISettings").getMethod("execCommand",String.class);
            exec.invoke(api,"appops set "+c.getPackageName()+" GET_USAGE_STATS allow");
            exec.invoke(api,"pm grant "+c.getPackageName()+" "+DUMP);
            for (int n=0;n<20 && !(usage(c) && mayDump(c));n++) Thread.sleep(500);
        } finally {
            try { c.unbindService(link); } catch (IllegalArgumentException ignored) {}
        }
    }

    private static long dump(Context c) throws Exception {
        if (!mayDump(c)) return -1;
        IBinder usage=(IBinder)Class.forName("android.os.ServiceManager").getMethod("getService",String.class).invoke(null,Context.USAGE_STATS_SERVICE);
        if (usage==null) return -1;
        ParcelFileDescriptor[] pipe=ParcelFileDescriptor.createPipe();
        long[] found={-1};
        // Closing the pipe does not free a blocked read, so the read gets its own thread and a time limit.
        Thread reader=new Thread(() -> {
            try (BufferedReader in=new BufferedReader(new InputStreamReader(new ParcelFileDescriptor.AutoCloseInputStream(pipe[0]),"UTF-8"))) {
                // Read to the end: the service would otherwise write to a closed pipe.
                for (String line;(line=in.readLine())!=null;) {
                    long ms=ScreenTime.parse(line);
                    if (ms>=0) synchronized (found) { found[0]=Math.max(found[0],ms); }
                }
            } catch (java.io.IOException e) { Log.w(TAG,"Usage report cut",e); }
        },"JMGO-ScreenTime-Read");
        reader.setDaemon(true);
        reader.start();
        // A package name keeps the report short.
        try { usage.dumpAsync(pipe[1].getFileDescriptor(),new String[]{c.getPackageName()}); }
        finally { pipe[1].close(); }
        reader.join(TimeUnit.SECONDS.toMillis(DUMP_LIMIT));
        synchronized (found) { return found[0]; }
    }

    private static long yearly(Context c) {
        if (android.os.Build.VERSION.SDK_INT<28) return -1;
        UsageStatsManager u=(UsageStatsManager)c.getSystemService(Context.USAGE_STATS_SERVICE);
        List<EventStats> all=u==null ? null : u.queryEventStats(UsageStatsManager.INTERVAL_YEARLY,0,System.currentTimeMillis());
        if (all==null || all.isEmpty()) return -1;
        long ms=0;
        for (EventStats e:all) if (e.getEventType()==UsageEvents.Event.SCREEN_INTERACTIVE) ms+=e.getTotalTime();
        return ms;
    }
}
