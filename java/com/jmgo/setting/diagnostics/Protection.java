package com.jmgo.setting.diagnostics;

import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.os.SystemClock;
import android.util.Log;
import android.widget.Toast;
import java.lang.reflect.Method;
import org.json.JSONArray;
import org.json.JSONObject;

/** Hooks for the existing temperature monitor. Reads nothing from the projector and never changes a setting. */
public final class Protection {
    private static final String TAG="JMGO_PROTECTION";
    private static final HeatRules rules=new HeatRules();
    private Protection() {}

    /** Called by Monitor with the line it has just read. */
    public static String tach(String raw) { return rules.tach(raw,SystemClock.elapsedRealtime()); }

    /** Three zero readings in a row while the firmware asks the fan to turn. For display. */
    static boolean stopped(int fan,double duty) { return rules.stopped(fan,duty); }

    /** Called by JmgoTempEventStore before its own checks, on each new sample. */
    public static void sample(Object store,JSONObject data) {
        try {
            JSONObject thermal=data.optJSONObject("thermal"), limits=data.optJSONObject("limits");
            if (thermal==null) return;
            Method check=store.getClass().getDeclaredMethod("check",
                int.class,String.class,boolean.class,long.class,String.class);
            check.setAccessible(true);
            boolean on=(Boolean)store.getClass().getMethod("enabled",String.class).invoke(store,"laser");
            long ts=data.optLong("ts");
            double laser=thermal.optDouble("laser_max",Double.NaN);
            double derate=limits==null ? Double.NaN : limits.optDouble("laser_derate",Double.NaN);
            check.invoke(store,4,"laser_early",on && HeatRules.early(laser,derate),ts,
                "Lasers "+Math.round(laser)+"° · limit "+Math.round(derate)+"°");
            JSONArray duty=thermal.optJSONArray("fan_duty");
            for (int fan=0;fan<2;fan++) {
                boolean stopped=rules.stopped(fan,duty==null ? Double.NaN : duty.optDouble(fan,Double.NaN));
                check.invoke(store,5+fan,"fan"+(fan+1),stopped,ts,
                    "Fan "+(fan+1)+(stopped ? " stopped · let the projector cool, then turn it off" : " turning"));
            }
        } catch (Exception | LinkageError e) { Log.w(TAG,"Sample skipped",e); }
    }

    /** Called by JmgoTempEventStore.check. */
    public static boolean hold(int index,boolean bad,boolean active,long seconds) {
        return rules.hold(index,bad,active,seconds);
    }

    /** Heat and fan banners show unless the owner turned the banner off. */
    public static boolean banner(Context c,String category) {
        SharedPreferences p=c.getApplicationContext().getSharedPreferences("jmgo_diag_m4",Context.MODE_PRIVATE);
        return HeatRules.banner(p.contains("movie_warning_overlay"),p.getBoolean("movie_warning_overlay",true),category);
    }

    /** Used when Android refuses the banner. Called on the main thread. */
    public static void fallback(Context c,String text) {
        try { Toast.makeText(c,"JMGO Temp · WARNING\n"+text,Toast.LENGTH_LONG).show(); }
        catch (RuntimeException e) { Log.w(TAG,"Warning not shown",e); }
    }

    /**
     * Versions 1.1.8 to 1.2.0 took the RPM of the driver for a duration and stored 60,000,000 / RPM, also for the older
     * rows. Restores the real speeds, once. The markers are in the same database and transaction.
     */
    public static void history(SQLiteDatabase db) {
        if (db.isReadOnly()) return;
        db.beginTransaction();
        try {
            if (!table(db,"fan_direct")) {
                db.execSQL("CREATE TABLE fan_direct (done INTEGER)");
                if (table(db,"fan_rpm")) db.execSQL(HISTORY_SQL);
            }
            db.setTransactionSuccessful();
        } catch (RuntimeException e) { Log.w(TAG,"Fan history not restored",e); }
        finally { db.endTransaction(); }
    }
    private static boolean table(SQLiteDatabase db,String name) {
        try (Cursor c=db.rawQuery("SELECT 1 FROM sqlite_master WHERE type='table' AND name=?",new String[]{name})) {
            return c.moveToFirst();
        }
    }
    static final String HISTORY_SQL="UPDATE samples SET "+column("fan1")+","+column("fan2");
    private static String column(String c) {
        return c+"=CASE WHEN "+c+">0 THEN ROUND(60000000.0/"+c+") ELSE "+c+" END";
    }
}
