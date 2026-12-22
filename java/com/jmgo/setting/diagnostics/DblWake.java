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
    private static final String PREF="dbl_wake_105", SETTING="dynamic_black_enabled";
    private static final AtomicLong adjustments=new AtomicLong();
    private static volatile Handler worker;
    private static volatile long generation;
    private static boolean bootSeen;
    private static Runnable pending;

    public static boolean supported() {
        return "KD11CN".equals(Build.MODEL) && "1.1.52.6".equals(Build.VERSION.INCREMENTAL);
    }
    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREF,Context.MODE_PRIVATE);
    }
    static boolean enabled(Context c) { return supported() && prefs(c).getBoolean("enabled",false); }
    static boolean checking(Context c) { return supported() && prefs(c).getBoolean("check",true); }
    private static boolean active(Context c) { return enabled(c) || checking(c); }
    private static volatile String screen="not registered", vendor="manifest";
    private static volatile long started=-1, due;
    private static final WakeTrace gate=new WakeTrace();

    private static synchronized void note(Context c,String line) {
        try {
            SharedPreferences p=prefs(c);
            String stamp=new java.text.SimpleDateFormat("dd HH:mm:ss",java.util.Locale.US)
                .format(new java.util.Date());
            p.edit().putString("trace",WakeTrace.prepend(stamp+"  "+line,p.getString("trace",""))).apply();
        } catch (RuntimeException e) { Log.w(TAG,"Trace unavailable"); }
    }
    private static int bootId(Context c) {
        return Settings.Global.getInt(c.getContentResolver(),"boot_count",-1);
    }
    private static long cooldown(SharedPreferences p,int boot,long now) {
        return WakeTrace.remaining(boot,p.getInt("boot",-2),now,p.getLong("when",-60000L));
    }
    static String status(Context c) {
        try {
            SharedPreferences p=prefs(c);
            PowerManager power=(PowerManager)c.getSystemService(Context.POWER_SERVICE);
            long now=SystemClock.elapsedRealtime(), up=SystemClock.uptimeMillis(), target=due;
            int boot=bootId(c);
            return "Boot #"+boot+" · up "+now/1000+"s · asleep "+(now-up)/1000+"s"+
                "\nWorker "+(worker!=null && worker.getLooper().getThread().isAlive() ? "OK" : "missing")+
                " · app init "+(started<0 ? "missing" : (now-started)/1000+"s ago")+
                " · interactive "+(power==null ? "?" : power.isInteractive())+
                "\nReceivers · Android "+screen+" · STR "+vendor+
                "\nTimer "+(target==0 ? "idle" : Math.max(0,(target-up+999)/1000)+"s")+
                " · cooldown "+(cooldown(p,boot,now)+999)/1000+"s · DBL edits "+adjustments.get()+
                "\nWake log · newest first · day / local time\n"+
                p.getString("trace","No events recorded");
        } catch (RuntimeException e) { return "Wake status unavailable · "+e.getClass().getSimpleName(); }
    }
    static void enable(Context c, boolean value) {
        cancel();
        gate.reset();
        prefs(c).edit().putBoolean("enabled",value).apply();
        note(c,value ? "Restart enabled" : "Restart disabled · timer cleared");
    }
    static void check(Context c, boolean value) {
        cancel();
        gate.reset();
        prefs(c).edit().putBoolean("check",value).apply();
        note(c,value ? "Chip check enabled" : "Chip check disabled · timer cleared");
    }
    private static int requested(Context c) {
        return Settings.System.getInt(c.getContentResolver(),SETTING,-1);
    }
    static int requested() { return app==null ? -1 : requested(app); }

    /** Any source: menu, phone, MQTT, Gaming mode, automatic restore or the firmware itself. */
    private static void changed() {
        stale();
        if (worker==null || !checking(app)) return;
        worker.removeCallbacks(verify);
        // Lets a short OFF/ON cycle and the firmware's own linked changes finish.
        worker.postDelayed(verify,1500);
    }
    private static void stale() {
        DblChip.forget();
        published();
    }
    private static void published() {
        DblRow.refresh();
        com.jmgo.setting.mqtt.MqttService.chipRead();
    }
    private static final Runnable verify=DblWake::verify;
    private static void verify() {
        Context c=app;
        // A pending boot or wake check covers this change.
        if (c==null || sleeping || due!=0 || !checking(c) || LsrPanel.busy()) return;
        String result;
        try { result=DblCheck.run(new Device(c,generation,adjustments.get(),false),DblChip.AFTER_CHANGE); }
        catch (Exception | LinkageError e) { result="Check failed · "+e.getClass().getSimpleName(); }
        lastCheck="Change · "+result;
        note(c,lastCheck);
        published();
        // No reading was made because of the one-minute limit. Come back once when it allows one.
        if (result.contains(DblCheck.name(DblCheck.LATER))) {
            worker.removeCallbacks(verify);
            worker.postDelayed(verify,DblChip.pause()+500);
        }
    }

    private static volatile String lastCheck="";
    /** Local text only. Shown at the top of the diagnostics page. */
    static String chipStatus(Context c) {
        return "AI DBL · hardware state\n"+
            DblChip.show(requested(c))+
            (lastCheck.isEmpty() ? "" : "\nLast check   "+lastCheck);
    }
    /** Requested by the user from the diagnostics panel. Call on the worker. */
    static String checkNow(Context c) {
        String result;
        try { result=DblCheck.run(new Device(c,generation,adjustments.get(),true),DblChip.CHIP); }
        catch (Exception | LinkageError e) { result="Check failed · "+e.getClass().getSimpleName(); }
        lastCheck="Read DLP · "+result;
        note(c,"Manual · "+result);
        published();
        return result;
    }
    public static void adjustment() { adjustments.incrementAndGet(); }

    // Existing public receiver is observation only. Never dispatch writes from here.
    public static void observed(Context c,Intent intent) {
        if (c==null || !supported()) return;
        try {
            if (!active(c)) return;
            String a=intent.getAction();
            if (STR_ON.equals(a)) note(c,"Observed only · JMGO STR ON");
            else if ("jmgo.intent.action.sys.power.state".equals(a)) {
                String s=intent.getStringExtra("status");
                note(c,"Observed only · JMGO power "+("0".equals(s)||"1".equals(s) ? s : "?"));
            } else if (Intent.ACTION_BOOT_COMPLETED.equals(a)) note(c,"Observed only · boot");
        } catch (RuntimeException ignored) {}
    }
    public static void init(Context c,Handler h) {
        if (!supported() || worker!=null) return;
        Dlp.app=c.getApplicationContext();
        com.jmgo.setting.mqtt.Management.resume(c);
        app=c.getApplicationContext();
        worker=h;
        com.jmgo.setting.mqtt.WhiteBalance.start(app);
        started=SystemClock.elapsedRealtime();
        try {
            app.getContentResolver().registerContentObserver(Settings.System.getUriFor(SETTING),false,
                new android.database.ContentObserver(h) {
                    @Override public void onChange(boolean self) { changed(); }
                });
        } catch (RuntimeException e) { Log.w(TAG,"DBL observer unavailable",e); }
        IntentFilter filter=new IntentFilter(Intent.ACTION_SCREEN_ON);
        filter.addAction(Intent.ACTION_SCREEN_OFF);
        try {
            c.getApplicationContext().registerReceiver(new DblWake(),filter);
            screen="OK";
        } catch (RuntimeException e) { screen=e.getClass().getSimpleName(); }
        if (Build.VERSION.SDK_INT>=33) {
            IntentFilter str=new IntentFilter(STR_ON);
            str.addAction(STR_OFF);
            try {
                c.getApplicationContext().registerReceiver(new DblWake(),str,Context.RECEIVER_NOT_EXPORTED);
                vendor="manifest + runtime";
            } catch (RuntimeException e) { vendor="manifest · "+e.getClass().getSimpleName(); }
        }
        if (active(c)) note(c,"Process init · elapsed "+started/1000+"s");
    }
    private static volatile Context app;
    private static volatile boolean sleeping;
    static Handler reader() { return sleeping || due!=0 ? null : worker; }
    static long epoch() { return generation; }
    public static void monitorSleep(boolean off) {
        Context c=app;
        if (c==null || sleeping==off) return;
        sleeping=off;
        if (off) LaserWear.sleep(); else Dlp.trace.wake(SystemClock.elapsedRealtime());
        new Handler(android.os.Looper.getMainLooper()).post(() ->
            receive(c,off,false,false,off?"Monitor sleep":"Monitor wake"));
    }
    private static void cancel() {
        generation++;
        if (pending!=null && worker!=null) worker.removeCallbacks(pending);
        pending=null;
        due=0;
    }
    @Override public void onReceive(Context context,Intent intent) {
        if (intent==null || !supported()) return;
        Context c=context.getApplicationContext();
        String action=intent.getAction();
        boolean off=STR_OFF.equals(action)||Intent.ACTION_SCREEN_OFF.equals(action);
        boolean boot=Intent.ACTION_BOOT_COMPLETED.equals(action);
        boolean androidOn=Intent.ACTION_SCREEN_ON.equals(action);
        if (!off && !boot && !androidOn && !STR_ON.equals(action)) return;
        String reason=boot ? "Boot" : (action.startsWith("com.jmgo.") ? "STR " : "Android ")+(off?"OFF":"ON");
        receive(c,off,boot,androidOn,reason);
    }
    private static void receive(Context c,boolean off,boolean boot,boolean androidOn,String reason) {
        com.jmgo.setting.mqtt.RemoteActions.power(c,off);
        if (off) {
            LsrPanel.sleep();
            LightRecorder.sleep();
            stale();
            if (worker!=null) worker.removeCallbacks(verify);
            com.jmgo.setting.mqtt.Management.sleep();
            gate.reset();
            boolean waiting=due!=0;
            cancel();
            if (active(c)) note(c,reason+(waiting ? " · timer cancelled" : ""));
            return;
        }
        com.jmgo.setting.mqtt.Management.resume(c);
        if (!active(c)) return;
        if (worker==null) { note(c,reason+" · no worker"); return; }
        long now=SystemClock.elapsedRealtime();
        if ((boot && bootSeen) || !gate.accept(boot,androidOn,now,now-SystemClock.uptimeMillis())) {
            note(c,reason+" · duplicate");
            return;
        }
        if (boot) bootSeen=true;
        cancel();
        long event=generation, revision=adjustments.get(), delay=boot ? 30000L : 12000L;
        pending=() -> attempt(c,event,revision,reason);
        due=SystemClock.uptimeMillis()+delay;
        if (worker.postDelayed(pending,delay)) note(c,reason+" · scheduled +"+delay/1000+"s");
        else { cancel(); note(c,reason+" · queue failed"); }
    }
    private static void attempt(Context c,long event,long revision,String reason) {
        if (event!=generation || !active(c)) return;
        due=0;
        String result;
        Device device=null;
        try {
            SharedPreferences p=prefs(c);
            long now=SystemClock.elapsedRealtime();
            int boot=bootId(c);
            long remaining=cooldown(p,boot,now);
            if (remaining>0) result="Skipped · cooldown "+(remaining+999)/1000+"s";
            else if (revision!=adjustments.get()) result="Skipped · DBL edited during delay";
            else {
                device=new Device(c,event,revision,false);
                if (!device.ready()) result="Skipped · screen inactive or cancelled";
                else if (!p.edit().putInt("boot",boot).putLong("when",now).commit()) result="Skipped · storage error";
                else if (enabled(c)) {
                    result=DblCycle.run(device);
                    if (device.bothSent) {
                        device.settle();
                        result+=" · chip "+DblChip.afterCommand();
                    }
                } else result=DblCheck.run(device,DblChip.CHIP);
            }
        } catch (Exception | LinkageError e) { result="Check AI DBL · "+e.getClass().getSimpleName(); }
        if (device!=null && device.bothSent) Dlp.trace.sent(SystemClock.elapsedRealtime());
        if (device!=null && device.trace.length()>0) note(c,"Checks"+device.trace);
        lastCheck=reason+" · "+result;
        note(c,reason+" · "+result);
        published();
        Log.i(TAG,reason+" · "+result);
    }
    private static final class Device implements DblCycle.Device {
        boolean offSent,bothSent;
        final StringBuilder trace=new StringBuilder();
        final Context c;
        final long event,revision;
        final boolean manual;
        final Method read,write;
        Device(Context c,long event,long revision,boolean manual) throws Exception {
            this.c=c; this.manual=manual; this.event=event; this.revision=revision;
            Class<?> api=Class.forName("com.jmgo.setting.recovery.OemDlpBinderClient");
            read=api.getMethod("getChecked",int.class);
            write=api.getMethod("set",int.class,int.class);
        }
        public boolean ready() {
            PowerManager power=(PowerManager)c.getSystemService(Context.POWER_SERVICE);
            return !sleeping && event==generation && (manual || active(c)) && power!=null && power.isInteractive();
        }
        public boolean unchanged() { return revision==adjustments.get(); }
        public boolean cool() { return DblThermal.cool(); }
        public int saved() {
            int value=requested(c);
            trace.append(" saved=").append(value);
            return value;
        }
        public int get(int index) throws Exception {
            int value=(Integer)read.invoke(null,index);
            String name=index==0x200?"light":index==0x64?"mode":index==0x213?"iris":index==0x3b1?"AC":"DBL";
            trace.append(" ").append(name).append("=").append(value==Integer.MIN_VALUE?"?":Integer.toString(value));
            return value;
        }
        public boolean setDbl(int value) throws Exception {
            trace.append(value==0?" OFF":" ON");
            boolean ok=(Boolean)write.invoke(null,DblCycle.DBL,value);
            if (value==0) offSent=ok; else bothSent=offSent && ok;
            trace.append(ok?" sent":" ?");
            return ok;
        }
        public void settle() { SystemClock.sleep(250L); }
    }
}
