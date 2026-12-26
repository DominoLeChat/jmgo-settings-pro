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
 * Keeps the picture sharp at a start and while the lens warms up, see FocusRules. On by default. When the user turns it
 * on, it takes over from JMGO's automatic autofocus, which refocuses at a start on whatever is in front, and turns it
 * off. When on by default, it leaves that switch alone. It sends the message that JMGO's autofocus app sends to itself
 * for a temperature change: the lens moves, no test pattern and no keystone.
 */
public final class FocusDrift {
    private static final String TAG="JMGO_FOCUS", CLIENT="com.jmgo.setting.recovery.OemDlpBinderClient";
    private static final int AUTOFOCUS=0x9c, SENSOR=0x116, LENS=0x138;
    /** Distance measured now, and 1 while JMGO's eye protection dims the picture because its camera sees someone. */
    private static final int DISTANCE=0x133, PERSON=0x123;
    private static final long CLOCK_OK=1767225600000L, BOOT=600000, OURS=20000;

    private static SharedPreferences store;
    private static FocusRules rules;
    private static int before=-1;       // lens sensor just before the last refocus, until the next sample
    private static long seen;
    private static int wall;            // distance of the last focus
    private static int stored;          // last distance written by JMGO
    private static long sent=-1;        // our last refocus
    private static int uses=-1;         // autofocuses counted by JMGO at the last sample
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
        // First use: the temperature of the last focus is unknown. Refocus once, unless the focus was set by hand.
        if (!store.contains("lens") && manual()==0) rules.ask(0);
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
            if (!FocusRules.valid(lens) || off()) return;
            long now=SystemClock.elapsedRealtime(), clock=System.currentTimeMillis();
            if (before>=0) result();
            boolean start=now<BOOT || seen>0 && clock-seen>FocusRules.AWAY;
            int used=uses();
            FocusRules.Act act=rules.sample(now,lens,manual(),used,start);
            if (clock>=CLOCK_OK && clock-seen>60000) store.edit().putLong("seen",seen=clock).apply();
            if (act==FocusRules.Act.REMEMBER) save();
            if (adopt(now,lens,used)) return;
            if (act==FocusRules.Act.MEASURE) measure(c,now,lens);
            else if (act==FocusRules.Act.FOCUS || act==FocusRules.Act.ZERO) {
                if (wall>0) refocus(c,lens,wall,act==FocusRules.Act.ZERO);
                else waiting("run Autofocus once");
            }
            else if (rules.worn(used)) waiting("run Autofocus once or wait for the next start, the motor needs its zero");
        } catch (Exception | LinkageError e) { Log.w(TAG,"Sample skipped",e); }
    }

    private static boolean off() { return "0".equals(LaserWear.property("jmgo.dlp.enable")); }

    /**
     * JMGO's autofocus ran, for example with its button: its distance is the reference from now on.
     * JMGO counts its autofocuses. A new distance alone can come from its keystone.
     */
    private static boolean adopt(long now,double lens,int used) {
        boolean ran=uses>=0 && used!=uses;
        uses=used;
        // JMGO's app writes the count and the distance of our own refocus once the lens has moved.
        if (sent>=0 && now-sent<OURS) return false;
        int d=integer(LaserWear.property("persist.jmgo.toflastdistance"),0);
        if (!FocusRules.readable(d)) return false;
        boolean known=wall>0, other=d!=stored;
        if (other) store.edit().putInt("stored",stored=d).apply();
        if (known && !ran && (!other || rules.keystone(now))) return false;
        if (d!=wall) store.edit().putInt("wall",wall=d).apply();
        if (!known || manual()!=0) return false;
        rules.done(now,lens);
        save();
        waiting("");
        return true;
    }

    /** One measure. The rules ask for the next one at a later sample. */
    private static void measure(Context c,long now,double lens) throws Exception {
        boolean person=false;
        int seen=0;
        try {
            person=get(PERSON)==1;
            if (!person) seen=get(DISTANCE);
        } catch (Exception | LinkageError e) { Log.w(TAG,"No distance",e); }
        int farther=rules.measured(now,seen,person,wall);
        if (farther>0) refocus(c,lens,farther,false);
    }

    private static void refocus(Context c,double lens,int distance,boolean zero) throws Exception {
        before=get(SENSOR);
        // An explicit distance: JMGO's app would otherwise take a single measure of its own.
        c.sendBroadcast(new Intent("com.jmgo.tof.autofocus").setPackage("com.jmgo.tofautofocus")
            .putExtra("opt",zero).putExtra("type",1).putExtra("pattern",0)
            .putExtra("distance",distance).putExtra("private",true));
        String text=String.format(Locale.ENGLISH,"lens %.0f °C",lens);
        if (FocusRules.valid(rules.reference())) text=String.format(Locale.ENGLISH,"lens %.0f to %.0f °C",rules.reference(),lens);
        if (distance!=wall) text+=String.format(Locale.ENGLISH,", wall %.1f to %.1f m",wall/1000.0,distance/1000.0);
        if (zero) text+=", motor zero";
        rules.done(sent=SystemClock.elapsedRealtime(),lens);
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
    /** Motor steps by hand since the last autofocus. The autofocus app sets it back to 0. */
    private static int manual() { return integer(LaserWear.property("persist.jmgo.manualforward3"),0); }
    /** Autofocuses since the lens motor last found its zero. */
    private static int uses() { return integer(LaserWear.property("persist.jmgo.afcount"),0); }
    private static int integer(String s,int other) {
        try { return Integer.parseInt(s.trim()); } catch (RuntimeException e) { return other; }
    }

    // ---------------- switch on JMGO's Focus page, see FocusPage ----------------
    public static boolean on(Context c) { return prefs(c).getBoolean("on",true); }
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

    /** Refocus once after the switch is turned on, so that the lens position and its temperature are known. */
    private static synchronized void first(Context c) {
        String problem=null;
        try {
            if (!open(c)) return;
            // The Focus page has just turned it off. Make sure.
            if (get(AUTOFOCUS)==1) Class.forName(CLIENT).getMethod("set",int.class,int.class).invoke(null,AUTOFOCUS,0);
            adopt(SystemClock.elapsedRealtime(),number(LENS),uses());
            if (wall<=0) problem="Run Autofocus once first";
            else rules.ask(manual());
        } catch (Exception | LinkageError e) { Log.w(TAG,"First refocus skipped",e); problem="Focus unavailable"; }
        String text=problem;
        if (text!=null) new android.os.Handler(android.os.Looper.getMainLooper()).post(() -> Toast.makeText(c,text,Toast.LENGTH_LONG).show());
    }
}
