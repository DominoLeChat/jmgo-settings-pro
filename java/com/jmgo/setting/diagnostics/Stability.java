package com.jmgo.setting.diagnostics;

import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.os.Build;
import android.provider.Settings;
import android.util.Log;
import java.io.FileInputStream;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/**
 * Leaves a trace that survives a frozen projector: free memory and app memory once a minute, then at the next start, why
 * the app stopped and whether the projector restarted without a shutdown. Stays on the projector. Reads Android only,
 * never the JMGO service or the hardware, so it cannot hang with them.
 */
public final class Stability {
    private static final String TAG="JMGO_STABILITY";
    private static Context app;
    private static SharedPreferences store;
    private static boolean closed;
    private Stability() {}

    /** Called from App.onCreate. */
    public static synchronized void start(Context c) {
        if (store!=null) return;
        try {
            if (!c.getPackageName().equals(android.app.Application.getProcessName())) return;
            app=c.getApplicationContext()==null ? c : c.getApplicationContext();
            store=app.getSharedPreferences("jmgo_stability",Context.MODE_PRIVATE);
            closed=store.getBoolean("closed",true);
            new Thread(Stability::review,"JMGO-Stability").start();
        } catch (RuntimeException | LinkageError e) { Log.w(TAG,"Stability log unavailable",e); }
    }

    /** Looks at how the previous run ended, before the first new measure replaces its values. */
    private static synchronized void review() {
        try {
            SharedPreferences.Editor edit=store.edit();
            int boot=Settings.Global.getInt(app.getContentResolver(),Settings.Global.BOOT_COUNT,0);
            long seen=store.getLong("seen",0);
            int free=store.getInt("free",0), used=store.getInt("app",0);
            if (StabilityRules.abrupt(boot,store.getInt("boot",0),seen,closed))
                edit.putString("restarts",StabilityRules.append(store.getString("restarts",""),
                    StabilityRules.restart(date(seen),free,used,LaserWear.property("ro.boot.bootreason")),StabilityRules.EVENTS));
            if (Build.VERSION.SDK_INT>=30) exits(edit,free);
            // The app can also start during standby.
            closed=!((android.os.PowerManager)app.getSystemService(Context.POWER_SERVICE)).isInteractive();
            edit.putInt("boot",boot).putBoolean("closed",closed).apply();

            IntentFilter filter=new IntentFilter(Intent.ACTION_SHUTDOWN);
            filter.addAction(Intent.ACTION_SCREEN_OFF);
            filter.addAction(Intent.ACTION_SCREEN_ON);
            app.registerReceiver(new BroadcastReceiver() {
                @Override public void onReceive(Context c,Intent i) { closed(!Intent.ACTION_SCREEN_ON.equals(i.getAction())); }
            },filter);
        } catch (RuntimeException | LinkageError e) { Log.w(TAG,"Previous run not reviewed",e); }
    }

    private static void exits(SharedPreferences.Editor edit,int free) {
        ActivityManager manager=(ActivityManager)app.getSystemService(Context.ACTIVITY_SERVICE);
        List<ApplicationExitInfo> list=manager.getHistoricalProcessExitReasons(app.getPackageName(),0,10);
        long known=store.getLong("exit",0), newest=known;
        String log=store.getString("stops","");
        for (int i=list.size()-1;i>=0;i--) {
            ApplicationExitInfo info=list.get(i);
            if (info.getTimestamp()<=known || !app.getPackageName().equals(info.getProcessName())) continue;
            newest=Math.max(newest,info.getTimestamp());
            // The on or off state is only known for the latest run.
            String reason=StabilityRules.reason(info.getReason(),i>0 || closed);
            if (reason!=null) log=StabilityRules.append(log,date(info.getTimestamp())+" · "+reason+
                StabilityRules.memory(i==0 ? free : 0,(int)(info.getRss()/1024)),StabilityRules.EVENTS);
        }
        edit.putLong("exit",newest).putString("stops",log);
    }

    /** Written at once: the power can go right after. */
    private static synchronized void closed(boolean now) {
        if (closed==now) return;
        closed=now;
        store.edit().putBoolean("closed",now).commit();
    }

    /** Called about once a minute, on the history thread. */
    static synchronized void beat() {
        if (store==null) return;
        try {
            long now=System.currentTimeMillis();
            int free=free(), used=used();
            store.edit().putLong("seen",now).putInt("free",free).putInt("app",used)
                .putString("hours",StabilityRules.hourly(store.getString("hours",""),now,free,used)).apply();
        } catch (Exception e) { Log.w(TAG,"Measure skipped",e); }
    }

    private static int free() {
        ActivityManager.MemoryInfo info=new ActivityManager.MemoryInfo();
        ((ActivityManager)app.getSystemService(Context.ACTIVITY_SERVICE)).getMemoryInfo(info);
        return (int)(info.availMem>>20);
    }
    private static int used() throws java.io.IOException {
        try (FileInputStream in=new FileInputStream("/proc/self/status")) {
            byte[] data=new byte[8192];
            int n=in.read(data);
            String text=new String(data,0,Math.max(0,n),StandardCharsets.US_ASCII);
            return (StabilityRules.status(text,"VmRSS")+StabilityRules.status(text,"VmSwap"))/1024;
        }
    }
    private static String date(long at) { return new SimpleDateFormat("d MMM HH:mm",Locale.ENGLISH).format(new Date(at)); }

    /** For Projector health. */
    public static synchronized String appMemory() {
        try { return store==null ? null : StabilityRules.trend(used(),store.getString("hours",""),System.currentTimeMillis()); }
        catch (Exception e) { return null; }
    }
    public static synchronized String freeMemory() { return store==null ? null : free()+" MB"; }
    public static synchronized String restart() { return store==null ? null : text("restarts"); }
    public static synchronized String stop() { return store==null ? null : text("stops"); }
    private static String text(String key) {
        String last=StabilityRules.last(store.getString(key,""));
        return last==null ? "None recorded" : last;
    }
}
