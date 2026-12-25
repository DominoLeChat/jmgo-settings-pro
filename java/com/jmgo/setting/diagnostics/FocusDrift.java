package com.jmgo.setting.diagnostics;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.util.Log;
import android.widget.Toast;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import org.json.JSONObject;

/**
 * Keeps the picture sharp at a start and while the lens warms up, see FocusRules. Off until the user turns it on. It
 * takes over from JMGO's automatic autofocus, which refocuses at a start on whatever is in front, and turns it off. It
 * sends the message that JMGO's autofocus app sends to itself for a temperature change: the lens moves, no test pattern
 * and no keystone.
 */
public final class FocusDrift {
    private static final String TAG="JMGO_FOCUS", CLIENT="com.jmgo.setting.recovery.OemDlpBinderClient";
    private static final int AUTOFOCUS=0x9c, SENSOR=0x116, LENS=0x138, RATIO=317;
    /** Distance measured now, and 1 while JMGO's eye protection dims the picture because its camera sees someone. */
    private static final int DISTANCE=0x133, PERSON=0x123;
    private static final long CLOCK_OK=1767225600000L, BOOT=600000;

    private static SharedPreferences store;
    private static FocusRules rules;
    private static int before=-1;       // lens sensor just before the last refocus, until the next sample
    private static long seen;
    private static int wall;            // distance of the last focus
    private static int stored;          // last distance written by JMGO
    private static volatile boolean measuring;
    private FocusDrift() {}

    private static SharedPreferences prefs(Context c) { return c.getSharedPreferences("jmgo_focus_drift",Context.MODE_PRIVATE); }
    private static boolean open(Context c) {
        if (store!=null) return true;
        if (c==null) return false;
        store=prefs(c);
        seen=store.getLong("seen",0);
        wall=store.getInt("wall",0);
        stored=store.getInt("stored",0);
        rules=new FocusRules(store.getFloat("lens",Float.NaN),store.getInt("manual",0));
        return true;
    }

    /** Called with each sample of the monitor, on its thread. */
    static synchronized void sample(Context c,JSONObject data) {
        if (c==null || data==null || data.has("error") || !DblWake.supported()) return;
        try {
            if (!on(c) || !open(c)) return;
            JSONObject t=data.optJSONObject("thermal");
            double lens=t==null ? Double.NaN : t.optDouble("lens",Double.NaN);
            // Never move the lens while the picture is off.
            if (measuring || !FocusRules.valid(lens) || off()) return;
            long now=SystemClock.elapsedRealtime(), clock=System.currentTimeMillis();
            if (before>=0) result();
            boolean start=now<BOOT || seen>0 && clock-seen>FocusRules.AWAY;
            FocusRules.Act act=rules.sample(now,lens,ratio(),manual(),start,FocusRules.wall(measure(),wall));
            if (clock>=CLOCK_OK && clock-seen>60000) store.edit().putLong("seen",seen=clock).apply();
            if (act==FocusRules.Act.REMEMBER) save();
            adopt(now,lens);
            if (act==FocusRules.Act.CHECK) check(c);
            else waiting("");
        } catch (Exception | LinkageError e) { Log.w(TAG,"Sample skipped",e); }
    }

    private static boolean off() { return "0".equals(LaserWear.property("jmgo.dlp.enable")); }

    /** JMGO's autofocus ran, for example with its button: its distance is the reference from now on. */
    private static void adopt(long now,double lens) {
        int d=integer(LaserWear.property("persist.jmgo.toflastdistance"),0);
        if (!FocusRules.readable(d) || d==stored) return;
        boolean known=wall>0;
        store.edit().putInt("stored",stored=d).apply();
        if (known && rules.keystone(now)) return;
        store.edit().putInt("wall",wall=d).apply();
        if (known && manual()==0) { rules.done(now,lens); save(); }
    }

    /** A series of measures on its own thread, then the decision. */
    private static void check(Context c) {
        measuring=true;
        new Thread(() -> {
            try { decide(c,series()); }
            catch (Exception | LinkageError e) { Log.w(TAG,"Check failed",e); }
            finally { measuring=false; }
        },"JMGO-Focus").start();
    }

    /** One measure per second. Stops as soon as someone is seen, so a check with a person in front is short. */
    private static int[] series() throws InterruptedException {
        int[] all=new int[FocusRules.READINGS];
        int wrong=0;
        for (int i=0;i<all.length;i++) {
            if (i>0) Thread.sleep(1000);
            if (person()) return null;
            all[i]=measure();
            FocusRules.Wall seen=FocusRules.wall(all[i],wall);
            if ((seen==FocusRules.Wall.CLOSER || !FocusRules.readable(all[i])) && ++wrong>FocusRules.WRONG)
                return new int[]{all[i]};
        }
        return all;
    }

    private static synchronized void decide(Context c,int[] series) throws Exception {
        if (!on(c) || off()) return;
        if (wall<=0) { rules.clear(); waiting("run Autofocus once"); return; }
        int median=series==null ? 0 : FocusRules.median(series);
        FocusRules.Wall result=FocusRules.wall(median,wall);
        if (result==FocusRules.Wall.CLOSER || result==FocusRules.Wall.UNSURE) {
            rules.blocked();
            int one=series!=null && series.length==1 ? series[0] : median;
            waiting(series==null ? "someone in front of the screen" : !FocusRules.readable(one)
                ? series.length==1 ? "distance not readable" : "something is moving in front of the screen"
                : String.format(Locale.ENGLISH,"%.1f m measured, %.1f m at the last focus",one/1000.0,wall/1000.0));
            return;
        }
        if (!rules.needed(result)) { rules.clear(); waiting(""); return; }
        double lens=number(LENS);
        if (!FocusRules.valid(lens)) { rules.blocked(); return; }
        refocus(c,lens,result==FocusRules.Wall.FARTHER ? median : wall);
    }

    /** JMGO's eye protection dims the picture while its camera sees someone. */
    private static boolean person() {
        try { return get(PERSON)==1; } catch (Exception | LinkageError e) { return false; }
    }
    private static int measure() {
        try { return get(DISTANCE); } catch (Exception | LinkageError e) { return 0; }
    }

    private static void refocus(Context c,double lens,int distance) throws Exception {
        before=get(SENSOR);
        // An explicit distance: JMGO's app would otherwise take a single measure of its own.
        c.sendBroadcast(new Intent("com.jmgo.tof.autofocus").setPackage("com.jmgo.tofautofocus")
            .putExtra("opt",false).putExtra("type",1).putExtra("pattern",0)
            .putExtra("distance",distance).putExtra("private",true));
        String text=String.format(Locale.ENGLISH,"lens %.0f °C",lens);
        if (FocusRules.valid(rules.reference())) text=String.format(Locale.ENGLISH,"lens %.0f to %.0f °C",rules.reference(),lens);
        if (distance!=wall) text+=String.format(Locale.ENGLISH,", wall %.1f to %.1f m",wall/1000.0,distance/1000.0);
        rules.done(SystemClock.elapsedRealtime(),lens);
        store.edit().putInt("wall",wall=distance).putInt("stored",stored=distance).apply();
        save();
        note(text);
        waiting("");
    }

    private static void waiting(String why) {
        if (why.equals(store.getString("wait",""))) return;
        store.edit().putString("wait",why).apply();
        if (!why.isEmpty()) Log.i(TAG,"Waiting: "+why);
    }

    /** A few seconds later: did the position sensor of the lens change? */
    private static void result() throws Exception {
        int after=get(SENSOR), was=before;
        before=-1;
        store.edit().putString("last",store.getString("last","")+" · sensor "+was+" to "+after).apply();
        Log.i(TAG,"Refocus: sensor "+was+" to "+after);
    }

    private static void save() {
        store.edit().putFloat("lens",(float)rules.reference()).putInt("manual",rules.manual()).apply();
    }
    private static void note(String text) {
        String line=new SimpleDateFormat("d MMM HH:mm",Locale.ENGLISH).format(new Date())+" · "+text;
        store.edit().putString("last",line).apply();
        Log.i(TAG,line);
    }

    private static int get(int id) throws Exception {
        return (Integer)Class.forName(CLIENT).getMethod("get",int.class).invoke(null,id);
    }
    private static double number(int id) {
        try { return Double.parseDouble((String)Class.forName(CLIENT).getMethod("getString",int.class).invoke(null,id)); }
        catch (Exception | LinkageError e) { return Double.NaN; }
    }
    private static double ratio() { return number(RATIO); }
    /** Motor steps by hand since the last autofocus. The autofocus app sets it back to 0. */
    private static int manual() { return integer(LaserWear.property("persist.jmgo.manualforward3"),0); }
    private static int integer(String s,int other) {
        try { return Integer.parseInt(s.trim()); } catch (RuntimeException e) { return other; }
    }

    // ---------------- switch on JMGO's Focus page, see FocusPage ----------------
    public static boolean on(Context c) { return prefs(c).getBoolean("on",false); }
    public static void set(Context c,boolean on) {
        Context app=c.getApplicationContext();
        prefs(app).edit().putBoolean("on",on).apply();
        if (on) new Thread(() -> first(app),"JMGO-Focus").start();
    }
    public static String last(Context c) { return prefs(c).getString("last",""); }
    /** Why a correction is waiting, empty if none is. */
    public static String waiting(Context c) { return prefs(c).getString("wait",""); }

    /** JMGO's switch before this one replaced it, to put it back. */
    public static void replaced(Context c,boolean stock) { prefs(c).edit().putBoolean("stock",stock).apply(); }
    public static boolean replaced(Context c) { return prefs(c).getBoolean("stock",false); }

    /** Is JMGO's own automatic autofocus on? It does not check for people. */
    public static boolean stock() {
        try { return get(AUTOFOCUS)==1; } catch (Exception | LinkageError e) { return false; }
    }

    /** Refocus once when the switch is turned on, so that the lens position and its temperature are known. */
    private static synchronized void first(Context c) {
        String problem=null;
        try {
            if (!open(c)) return;
            // The Focus page has just turned it off. Make sure.
            if (get(AUTOFOCUS)==1) Class.forName(CLIENT).getMethod("set",int.class,int.class).invoke(null,AUTOFOCUS,0);
            adopt(SystemClock.elapsedRealtime(),number(LENS));
            if (wall<=0) problem="Run Autofocus once first";
            else { rules.ask(manual()); if (!measuring) check(c); }
        } catch (Exception | LinkageError e) { Log.w(TAG,"First refocus skipped",e); problem="Focus unavailable"; }
        String text=problem;
        if (text!=null) new android.os.Handler(android.os.Looper.getMainLooper()).post(() -> Toast.makeText(c,text,Toast.LENGTH_LONG).show());
    }
}
