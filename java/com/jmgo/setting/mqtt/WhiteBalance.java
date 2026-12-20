package com.jmgo.setting.mqtt;

import android.content.Context;
import android.content.SharedPreferences;
import android.database.ContentObserver;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;

/** One observer in the main process. No DLP reads, writes or polling. */
public final class WhiteBalance extends ContentObserver implements WhitePoint.Store {
    private static final String DBL="dynamic_black_enabled", TAG="JMGO.WhiteBalance";
    private static final int CCT=0x584, DUV=0x585;
    private static volatile WhiteBalance instance;
    private final Context app;
    private final SharedPreferences prefs;
    private final Handler main;
    private final Runnable switchProfile=()->sync(false);
    private final Runnable capture=()->sync(true);

    private WhiteBalance(Context c,Handler handler) {
        super(handler);
        main=handler;
        app=c;
        prefs=c.getSharedPreferences("dbl_white_balance",0);
    }

    public static void start(Context c) {
        if (instance!=null) return;
        try {
            WhiteBalance w=new WhiteBalance(c,new Handler(Looper.getMainLooper()));
            c.getContentResolver().registerContentObserver(Settings.System.getUriFor(DBL),false,w);
            instance=w;
            w.onChange(false);
        } catch (RuntimeException e) { Log.w(TAG,"Observer unavailable",e); }
    }

    @Override public void onChange(boolean self) {
        main.removeCallbacks(switchProfile);
        // Ignore the short OFF phase of the optional wake restart.
        main.postDelayed(switchProfile,1400);
    }

    // Hooked after the stock ColorBean setters. Read back the completed pair,
    // including Reset and Undo. Restores use the underlying API, avoiding recursion.
    public static void edited() {
        WhiteBalance w=instance;
        if (w==null) return;
        w.main.removeCallbacks(w.switchProfile);
        w.main.removeCallbacks(w.capture);
        w.main.post(w.capture);
    }

    public String read(String key) { return prefs.getString(key,null); }
    public void save(String key,String value) { prefs.edit().putString(key,value).apply(); }

    private String current(Object pm) throws Exception {
        int dbl=Settings.System.getInt(app.getContentResolver(),DBL,-1);
        if (Rf.i(Rf.call(pm,"getColorTempAuto"),-1)!=0) return null;
        Enum<?> mode=(Enum<?>)Rf.call(pm,"getPictureMode");
        return WhitePoint.key(mode==null ? null : mode.name(),dbl);
    }

    private WhitePoint point(Object pm) throws Exception {
        return WhitePoint.parse(Rf.call(pm,"getInt",CCT,0)+","+Rf.call(pm,"getString",DUV));
    }

    private void sync(boolean edit) {
        try {
            Object pm=Rf.single("com.jmgo.systemlibrary.tv.ApiPictureManager",app);
            String key=current(pm);
            if (key==null) return;
            WhitePoint live=point(pm);
            if (live==null || !key.equals(current(pm))) return;
            WhitePoint target=WhitePoint.select(this,key,live,edit);
            if (target==null) return;
            if (live.kelvin!=target.kelvin) {
                Rf.call(pm,"setInt",CCT,target.kelvin,0);
                if (!key.equals(current(pm)) || Rf.i(Rf.call(pm,"getInt",CCT,0),0)!=target.kelvin) {
                    Log.w(TAG,"CCT unconfirmed or profile changed");
                    return;
                }
            }
            if (!live.duv.equals(target.duv) && key.equals(current(pm)))
                Rf.call(pm,"setString",DUV,target.duv);
            WhitePoint check=point(pm);
            if (check==null || !target.pack().equals(check.pack()))
                Log.w(TAG,"White point unconfirmed for "+key);
        } catch (Exception e) { Log.w(TAG,"Profile unavailable",e); }
    }
}
