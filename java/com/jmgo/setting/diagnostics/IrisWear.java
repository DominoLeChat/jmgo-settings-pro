package com.jmgo.setting.diagnostics;

import android.content.Context;
import android.content.SharedPreferences;
import android.database.ContentObserver;
import android.os.Handler;
import android.os.HandlerThread;
import android.provider.Settings;
import android.util.Log;
import java.util.TimeZone;

/**
 * Counts iris movements, automatic or manual. The JMGO service stores the motor position after each movement, so this
 * never touches the motor. Movements in quick succession can be reported once: the count is a minimum.
 */
public final class IrisWear {
    private static final String TAG="JMGO_IRIS", KEY="motor_position_aperture_motor";
    private static final long SAVE_DELAY=30000;
    private static IrisCount count;
    private static SharedPreferences store;
    private static Handler handler;
    private static boolean saving;
    private IrisWear() {}

    /** Called from App.onCreate. */
    public static synchronized void start(Context c) {
        if (handler!=null) return;
        try {
            // The agreement and sign-in screens run in their own processes. Count once.
            if (!c.getPackageName().equals(android.app.Application.getProcessName())) return;
            Context app=c.getApplicationContext()==null ? c : c.getApplicationContext();
            store=app.getSharedPreferences("jmgo_iris_wear",Context.MODE_PRIVATE);
            HandlerThread thread=new HandlerThread("JMGO-Iris",android.os.Process.THREAD_PRIORITY_BACKGROUND);
            thread.start();
            handler=new Handler(thread.getLooper());
            app.getContentResolver().registerContentObserver(Settings.System.getUriFor(KEY),false,new ContentObserver(handler) {
                @Override public void onChange(boolean self) { changed(app); }
            });
            // Movements made while the app was not running are unknown.
            count=new IrisCount(store.getLong("total",0),store.getLong("steps",0),store.getLong("day",0),
                store.getInt("today",0),position(app));
        } catch (RuntimeException e) { Log.w(TAG,"Iris movements not counted",e); }
    }

    private static int position(Context c) { return Settings.System.getInt(c.getContentResolver(),KEY,0); }

    private static synchronized void changed(Context c) {
        try {
            if (count==null || !count.moved(position(c),day()) || saving) return;
            // The iris can move several times per second. Write to storage at most twice a minute.
            saving=handler.postDelayed(IrisWear::save,SAVE_DELAY);
        } catch (RuntimeException e) { Log.w(TAG,"Movement skipped",e); }
    }

    private static synchronized void save() {
        saving=false;
        store.edit().putLong("total",count.total).putLong("steps",count.steps)
            .putLong("day",count.day).putInt("today",count.today).apply();
    }

    private static long day() {
        long now=System.currentTimeMillis();
        return Math.floorDiv(now+TimeZone.getDefault().getOffset(now),86400000L);
    }

    /** Null when nothing is counted. */
    public static synchronized String today() { return count==null ? null : Integer.toString(count.today(day())); }
    public static synchronized String total() { return count==null ? null : Long.toString(count.total); }
    public static synchronized String steps() { return count==null ? null : Long.toString(count.steps); }
}
