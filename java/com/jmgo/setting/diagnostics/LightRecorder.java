package com.jmgo.setting.diagnostics;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import android.util.Log;
import android.widget.Toast;
import java.io.BufferedReader;
import java.io.FileReader;
import java.util.ArrayDeque;
import java.util.Iterator;

/**
 * Records laser levels and iris positions for one minute at the user's request. Reads only: the driver brightness file,
 * which does not use the selector shared with the DMD temperature, and positions stored by the JMGO service.
 */
final class LightRecorder {
    private static final String TAG="JMGO_LIGHT", DLP="/sys/class/jmgo_dlp/";
    private static final long LEAD=5000, LENGTH=60000, EVERY=250;
    private static final int KEEP=4, GIVE_UP=8;
    private static final ArrayDeque<LightRecorder> done=new ArrayDeque<>();
    private static volatile LightRecorder active;

    private final Context c;
    private final HandlerThread thread=new HandlerThread("JMGO-Light",android.os.Process.THREAD_PRIORITY_BACKGROUND);
    private final Handler worker;
    private final long begin;
    private final int dbl, dynamic;
    private final LightRecord record;
    private int misses;
    private String end="";

    private LightRecorder(Context c) {
        this.c=c;
        begin=SystemClock.elapsedRealtime()+LEAD;
        dbl=setting("dynamic_black_enabled");
        dynamic=setting("dynamic_aperture_enabled");
        record=new LightRecord("AI DBL "+onOff(dbl)+" · Dynamic iris "+onOff(dynamic)+" · Lens iris "+
            LightRecord.stop(setting("motor_position_aperture_motor")));
        thread.start();
        worker=new Handler(thread.getLooper());
        worker.postDelayed(this::sample,LEAD);
    }

    private int setting(String key) { return setting(c,key); }
    private static int setting(Context c,String key) { return Settings.System.getInt(c.getContentResolver(),key,-1); }
    private static String onOff(int value) { return value<0 ? "not set" : value>0 ? "ON" : "OFF"; }
    private static String file(String name) {
        try (BufferedReader r=new BufferedReader(new FileReader(DLP+name))) { return r.readLine(); }
        catch (java.io.IOException | RuntimeException e) { return null; }
    }

    /** @return a message for the user. */
    static synchronized String start(Context context) {
        if (active!=null) return "Already recording";
        if (DblWake.reader()==null || LsrPanel.busy()) return "Wake pending or LSR open · try again later";
        try { active=new LightRecorder(context.getApplicationContext()); }
        catch (RuntimeException e) { Log.w(TAG,"Not started",e); return "Recording unavailable"; }
        return "Recording starts in 5 s and lasts 60 s · close the menu and play your scene";
    }

    /** The projector goes to sleep. */
    static void sleep() {
        LightRecorder r=active;
        if (r!=null) r.worker.post(() -> r.finish("stopped by sleep"));
    }

    private void sample() {
        if (active!=this) return;
        try {
            long now=SystemClock.elapsedRealtime();
            if (now-begin>LENGTH) { finish(""); return; }
            if (setting("dynamic_black_enabled")!=dbl || setting("dynamic_aperture_enabled")!=dynamic) {
                finish("stopped · a setting changed");
                return;
            }
            int[] rgb=LightRecord.parse(file("brightness"));
            misses=rgb==null ? misses+1 : 0;
            record.add(now,rgb,setting("motor_position_aperture_motor"));
            if (misses>=GIVE_UP) { finish("stopped · laser levels unreadable"); return; }
            worker.postDelayed(this::sample,EVERY);
        } catch (RuntimeException e) {
            Log.w(TAG,"Recording stopped",e);
            finish("stopped · "+e.getClass().getSimpleName());
        }
    }

    private void finish(String why) {
        synchronized (LightRecorder.class) {
            if (active!=this) return;
            end=why;
            done.addFirst(this);
            while (done.size()>KEEP) done.removeLast();
            active=null;
        }
        thread.quitSafely();
        new Handler(Looper.getMainLooper()).post(() -> Toast.makeText(c,
            "Iris / DBL recording "+(why.isEmpty() ? "finished" : why),Toast.LENGTH_LONG).show());
    }

    static synchronized String show(Context c) {
        long now=SystemClock.elapsedRealtime();
        int lens=setting(c,"motor_position_aperture_motor");
        String light=file("light_power"), scene=property("sys.jmgo.black_white_status");
        StringBuilder b=new StringBuilder("Now\nLens iris   ").append(LightRecord.stop(lens))
            .append("    Second iris   ").append(position(setting(c,"motor_position_aperture_motor2")))
            .append("    Gear   ").append(position(setting(c,"motor_position_aperture_dual_motor")))
            .append("\nDynamic iris   ").append(onOff(setting(c,"dynamic_aperture_enabled")))
            .append("    Movements today / total   ").append(text(IrisWear.today())).append(" / ").append(text(IrisWear.total()))
            .append("\nLaser groups   ").append(text(light)).append(" (3 = all on)    Scene   ")
            .append("1".equals(scene) ? "dark" : "2".equals(scene) ? "bright" : "0".equals(scene) ? "normal" : "—");
        LightRecorder r=active;
        if (r!=null) b.append("\n\n").append(now<r.begin ? "Recording starts in "+(r.begin-now+999)/1000+" s" :
            "Recording   "+(now-r.begin)/1000+" / "+LENGTH/1000+" s").append(" · close the menu");
        else if (done.isEmpty()) b.append("\n\nPress Record 60s, close the menu and play your scene, then come back here.");
        for (Iterator<LightRecorder> i=done.iterator();i.hasNext();) {
            LightRecorder old=i.next();
            b.append("\n\n").append((now-old.begin)/60000).append(" min ago");
            if (!old.end.isEmpty()) b.append(" · ").append(old.end);
            b.append("\n").append(old.record.show());
        }
        return b.append("\n\nDriver values, not measured light. Colour drift compares each level with the brightest one recorded.").toString();
    }
    private static String text(String s) { return s==null || s.trim().isEmpty() ? "—" : s.trim(); }
    private static String position(int value) { return value<0 ? "—" : Integer.toString(value); }
    private static String property(String key) {
        try { return (String)Class.forName("android.os.SystemProperties").getMethod("get",String.class).invoke(null,key); }
        catch (Exception | LinkageError e) { return ""; }
    }
}
