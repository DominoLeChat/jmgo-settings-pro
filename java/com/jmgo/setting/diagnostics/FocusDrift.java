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
 * Keeps the picture sharp while the lens warms up, see FocusRules. Off until the user turns it on. It sends the message
 * that JMGO's autofocus app sends to itself for a temperature change: the lens moves, no test pattern and no keystone.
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
    private FocusDrift() {}

    private static SharedPreferences prefs(Context c) { return c.getSharedPreferences("jmgo_focus_drift",Context.MODE_PRIVATE); }
    private static boolean open(Context c) {
        if (store!=null) return true;
        if (c==null) return false;
        store=prefs(c);
        seen=store.getLong("seen",0);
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
            if (!FocusRules.valid(lens) || "0".equals(LaserWear.property("jmgo.dlp.enable")) || get(AUTOFOCUS)!=1) return;
            long now=SystemClock.elapsedRealtime(), clock=System.currentTimeMillis();
            if (before>=0) result();
            boolean start=now<BOOT || seen>0 && clock-seen>FocusRules.AWAY;
            FocusRules.Act act=rules.sample(now,lens,ratio(),manual(),start);
            if (clock>=CLOCK_OK && clock-seen>60000) store.edit().putLong("seen",seen=clock).apply();
            if (act==FocusRules.Act.REMEMBER) save();
            if (act==FocusRules.Act.FOCUS) {
                if (rules.clear(clear())) refocus(c,now,lens);
                else rules.blocked();
            } else {
                rules.clear(false);
                if (!store.getString("wait","").isEmpty()) store.edit().remove("wait").apply();
            }
        } catch (Exception | LinkageError e) { Log.w(TAG,"Sample skipped",e); }
    }

    /** Nobody between the projector and the wall, as far as the distance sensor and JMGO's camera can tell. */
    private static boolean clear() {
        int wall=distance(), measured=0;
        if (wall<=0) return true; // nothing to compare with, refocus() reports it
        boolean person=false;
        try { person=get(PERSON)==1; } catch (Exception | LinkageError ignored) { }
        try { measured=get(DISTANCE); } catch (Exception | LinkageError ignored) { }
        if (FocusRules.sameWall(measured,wall,person)) return true;
        String why=person ? "someone in front of the screen" : measured<=0 || measured>5000 ? "distance not readable"
            : String.format(Locale.ENGLISH,"%.1f m measured, %.1f m at the last focus",measured/1000.0,wall/1000.0);
        if (store.getString("wait","").isEmpty()) {
            store.edit().putString("wait",why).apply();
            Log.i(TAG,"Waiting: "+why);
        }
        return false;
    }

    private static boolean refocus(Context c,long now,double lens) throws Exception {
        int distance=distance();
        if (distance<=0) {
            rules.failed(now);
            note("no distance known, run Autofocus once");
            return false;
        }
        before=get(SENSOR);
        // The distance of the last autofocus, not a new measure: nobody walking past can change the focus.
        c.sendBroadcast(new Intent("com.jmgo.tof.autofocus").setPackage("com.jmgo.tofautofocus")
            .putExtra("opt",false).putExtra("type",1).putExtra("pattern",0)
            .putExtra("distance",distance).putExtra("private",true));
        String text=String.format(Locale.ENGLISH,"lens %.0f °C",lens);
        if (FocusRules.valid(rules.reference())) text=String.format(Locale.ENGLISH,"lens %.0f to %.0f °C",rules.reference(),lens);
        rules.done(now,lens);
        save();
        note(text);
        return true;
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
        store.edit().putString("last",line).remove("wait").apply();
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
    private static int distance() {
        int d=integer(LaserWear.property("persist.jmgo.toflastdistance"),0);
        return d<=5000 ? d : 0;
    }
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

    /** Refocus once when the switch is turned on, so that the lens position and its temperature are known. */
    private static synchronized void first(Context c) {
        String problem=null;
        try {
            if (!open(c)) return;
            double lens=number(LENS);
            if (get(AUTOFOCUS)!=1) problem="Turn on Autofocus first";
            else if (!FocusRules.valid(lens)) problem="Lens temperature unavailable";
            else if (distance()>0 && !clear()) {
                rules.ask(manual());
                problem="Something is in front of the screen. The focus will wait until it is clear";
            }
            else if (!refocus(c,SystemClock.elapsedRealtime(),lens)) problem="Run Autofocus once first";
        } catch (Exception | LinkageError e) { Log.w(TAG,"First refocus skipped",e); problem="Focus unavailable"; }
        String text=problem;
        if (text!=null) new android.os.Handler(android.os.Looper.getMainLooper()).post(() -> Toast.makeText(c,text,Toast.LENGTH_LONG).show());
    }
}
