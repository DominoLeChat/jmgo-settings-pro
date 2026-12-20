package com.jmgo.setting.diagnostics;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Handler;
import android.os.PowerManager;
import android.os.SystemClock;
import android.provider.Settings;
import android.util.Log;
import java.lang.reflect.Method;
import java.util.concurrent.atomic.AtomicLong;

/** Non-exported system events only. Runs on the existing AutoRestore worker. */
public final class DblWake extends BroadcastReceiver {
    private static final String TAG="JMGO_DBL_WAKE";
    private static final String STR_ON="com.jmgo.action.STR_SCREEN_ON";
    private static final String STR_OFF="com.jmgo.action.STR_SCREEN_OFF";
    private static final String PREF="dbl_wake_105";
    private static final AtomicLong adjustments=new AtomicLong();
    private static volatile Handler worker;
    private static volatile long generation;
    private static boolean awake;
    private static boolean bootSeen;
    private static Runnable pending;

    public static boolean supported() {
        return "KD11CN".equals(Build.MODEL) && "1.1.52.6".equals(Build.VERSION.INCREMENTAL);
    }
    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREF,Context.MODE_PRIVATE);
    }
    static boolean enabled(Context c) { return supported() && prefs(c).getBoolean("enabled",false); }
    static String status(Context c) { return prefs(c).getString("last","Waiting for boot or wake"); }
    static void enable(Context c, boolean value) {
        cancel();
        prefs(c).edit().putBoolean("enabled",value).remove("last").apply();
    }
    // Called at the normal BrightnessData setter, never by the two temporary writes.
    public static void adjustment() { adjustments.incrementAndGet(); }

    public static void init(Context c,Handler h) {
        if (!supported() || worker!=null) return;
        worker=h;
        IntentFilter filter=new IntentFilter(Intent.ACTION_SCREEN_ON);
        filter.addAction(Intent.ACTION_SCREEN_OFF);
        try {
            c.getApplicationContext().registerReceiver(new DblWake(),filter);
        } catch (RuntimeException e) { Log.w(TAG,"Screen receiver unavailable"); }
    }
    private static void cancel() {
        generation++;
        if (pending!=null && worker!=null) worker.removeCallbacks(pending);
        pending=null;
    }
    @Override public void onReceive(Context context,Intent intent) {
        if (worker==null || intent==null || !supported()) return;
        Context c=context.getApplicationContext();
        String action=intent.getAction();
        if (STR_OFF.equals(action) || Intent.ACTION_SCREEN_OFF.equals(action)) {
            awake=false;
            cancel();
            return;
        }
        boolean boot=Intent.ACTION_BOOT_COMPLETED.equals(action);
        if (boot) {
            if (bootSeen) return;
            bootSeen=true;
        } else if (awake || !(STR_ON.equals(action)||Intent.ACTION_SCREEN_ON.equals(action))) return;
        awake=true;
        cancel();
        if (!enabled(c)) return;
        long event=generation, revision=adjustments.get();
        String reason=boot ? "Boot" : "Wake";
        pending=() -> attempt(c,event,revision,reason);
        worker.postDelayed(pending,boot ? 30000L : 12000L);
    }
    private static void attempt(Context c,long event,long revision,String reason) {
        if (event!=generation || !enabled(c)) return;
        String result;
        try {
            SharedPreferences p=prefs(c);
            long now=SystemClock.elapsedRealtime();
            int boot=Settings.Global.getInt(c.getContentResolver(),"boot_count",-1);
            long last=p.getLong("when",-60000L);
            if (boot==p.getInt("boot",-2) && now>=last && now-last<60000L) return;
            if (revision!=adjustments.get()) result="Skipped · setting changed";
            else {
                Device device=new Device(c,event,revision);
                if (!device.ready()) return;
                if (!p.edit().putInt("boot",boot).putLong("when",now).commit()) return;
                result=DblCycle.run(device);
            }
        } catch (Exception | LinkageError e) { result="Check AI DBL · service error"; }
        Log.i(TAG,reason+" · "+result);
        prefs(c).edit().putString("last",reason+" · "+result).apply();
    }

    private static final class Device implements DblCycle.Device {
        final Context c;
        final long event,revision;
        final Method read,write;
        Device(Context c,long event,long revision) throws Exception {
            this.c=c; this.event=event; this.revision=revision;
            Class<?> api=Class.forName("com.jmgo.setting.recovery.OemDlpBinderClient");
            read=api.getMethod("getChecked",int.class);
            write=api.getMethod("set",int.class,int.class);
        }
        public boolean ready() {
            PowerManager power=(PowerManager)c.getSystemService(Context.POWER_SERVICE);
            return event==generation && enabled(c) && power!=null && power.isInteractive();
        }
        public boolean unchanged() { return revision==adjustments.get(); }
        public int saved() {
            return Settings.System.getInt(c.getContentResolver(),"dynamic_black_enabled",-1);
        }
        public int get(int index) throws Exception { return (Integer)read.invoke(null,index); }
        public boolean setDbl(int value) throws Exception {
            return (Boolean)write.invoke(null,DblCycle.DBL,value);
        }
        public void settle() { SystemClock.sleep(250L); }
    }
}
