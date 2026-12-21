package com.jmgo.setting.mqtt;

import android.content.Context;
import android.content.SharedPreferences;
import android.database.ContentObserver;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import android.util.Log;

/**
 * L13: Gaming mode ON turns AI DBL 2.0 on LAST (after VRR, ALLM, low latency and high refresh rate), because the
 * firmware switches AI DBL off on the "high refresh rate = true" event. Re-applied (rate limited, event driven, no
 * polling) if a new event cuts it while Gaming mode is active. Gaming mode OFF restores the previous state.
 * The readback of 0x380 is the firmware's remembered value (Settings.System dynamic_black_enabled), NOT proof of the
 * circuit state: it is only logged. Log tag GamingMode, prefix "AI DBL:".
 * Called from the Gaming mode worker thread (GamingMode.doOn / doOff).
 */
public final class GamingDbl {
    private static final String TAG = "GamingMode";
    private static final String DLP = "com.jmgo.systemlibrary.projector.ApiDlpManager";
    private static final String PIC = "com.jmgo.systemlibrary.tv.ApiPictureManager";
    private static final String BD = "com.jmgo.setting.data.video.brightness.BrightnessData";
    private static final String AR = "com.jmgo.setting.recovery.AutoRestore";
    private static final int DBL = 0x380, IRIS = 0x214, CA = 0x3b1;
    private static final String PREFS = "l13_gaming_dbl", ARPREFS = "k6_autorestore_v1";
    private static final long SETTLE_MS = 2500;      // wait after the last high-refresh write / before a re-application
    private static final long VERIFY_MS = 1200;      // wait before the readback
    private static final long MIN_GAP_MS = 20000;    // never two writes closer than this (re-applications)
    private static final long WINDOW_MS = 600000;    // rate window
    private static final int MAX_REAPPLY = 3;        // per window

    private static final Object LOCK = new Object(); // a single writer at a time
    private static volatile boolean active;
    private static Context app;
    private static ContentObserver observer;
    private static Handler handler;
    private static final long[] stamps = new long[MAX_REAPPLY];
    private static long lastWrite;

    private GamingDbl() { }

    private static void log(String s) { Log.i(TAG, "AI DBL: " + s); }
    private static void nap(long ms) { try { Thread.sleep(ms); } catch (InterruptedException e) { Thread.currentThread().interrupt(); } }
    private static int rd(Object dlp, int idx) { try { return Rf.i(Rf.call(dlp, "get", idx), -1); } catch (Throwable t) { return -1; } }

    /** Reason why AI DBL must not be written now, or null. Exclusions kept: office overlap, dynamic iris, Contrast Auto. */
    private static String exclusion(Context c, Object dlp) throws Exception {
        Object pm = Rf.call(Rf.single(PIC, c), "getPictureMode");
        if (pm != null && ((Enum<?>) pm).name().equals("OFFICEOVERLAP")) return "office overlap picture mode";
        int iris = rd(dlp, IRIS), ca = rd(dlp, CA);
        if (iris < 0 || ca < 0) return "iris / Contrast Auto state not readable";
        if (iris == 1) return "dynamic iris is on";
        if (ca == 1) return "Contrast Auto is on";
        if (!com.jmgo.setting.diagnostics.DblThermal.cool()) return "temperature high or unknown";
        return null;
    }

    private static void write(Context c, Object dlp, int v, String why) throws Exception {
        long t0 = SystemClock.elapsedRealtime();
        Rf.call(Rf.kt(BD, c), "setDynamicBlack", v);   // same path as the UI switch
        Rf.scall(AR, "userSet", v);                     // AutoRestore remembers the choice like a click
        lastWrite = t0;
        nap(VERIFY_MS);
        log("write(" + v + ", " + why + ") done; readback 0x380=" + rd(dlp, DBL) + " after " + (SystemClock.elapsedRealtime() - t0)
                + " ms (remembered value); chip " + com.jmgo.setting.diagnostics.DblChip.afterCommand());
    }

    /** Start of doOn: memorise the state before Gaming mode touches anything. */
    public static void begin(Context c) {
        try {
            app = c.getApplicationContext();
            SharedPreferences p = app.getSharedPreferences(PREFS, 0);
            stopInternal();
            if (p.getBoolean("applied", false)) { log("begin: a previous activation is still memorised (previous state " + p.getInt("prev", 1) + "): kept"); return; }
            int cur = rd(Rf.single(DLP, app), DBL);
            int want = app.getSharedPreferences(ARPREFS, 0).getInt("want", -1);
            int prev = (cur == 1 || want == 1) ? 1 : 0;
            p.edit().putInt("prev", prev).commit();
            log("begin: sequence VRR/ALLM/low latency/high refresh follows; AI DBL=" + cur + " AutoRestore want=" + want + " -> previous state " + prev);
        } catch (Throwable t) { log("begin failed: " + t); }
    }

    /** End of doOn: AI DBL last. */
    public static void on(Context c) {
        try {
            app = c.getApplicationContext();
            SharedPreferences p = app.getSharedPreferences(PREFS, 0);
            Object dlp = Rf.single(DLP, app);
            log("on: sequence finished, waiting " + SETTLE_MS + " ms for the firmware high-refresh event to settle");
            nap(SETTLE_MS);
            String skip = exclusion(app, dlp);
            if (skip != null) { log("not enabled: " + skip + " (Gaming mode unchanged otherwise)"); return; }
            synchronized (LOCK) {
                int before = rd(dlp, DBL);
                log("state before write: 0x380=" + before + (before == 1 ? " (already on: written again so that AutoRestore records the choice)" : ""));
                write(app, dlp, 1, "initial");
                p.edit().putBoolean("applied", true).commit();
                active = true;
                register();
            }
        } catch (Throwable t) { log("on failed, nothing more done: " + t); }
    }

    /** Start of doOff: stop watching (no re-application while we turn the game settings off). */
    public static void stop() {
        if (active) log("stop: Gaming mode OFF, re-application disabled");
        stopInternal();
    }

    /** End of doOff: restore the previous state (AutoRestore keeps doing what it does today when it was on). */
    public static void restore(Context c) {
        try {
            Context a = c.getApplicationContext();
            SharedPreferences p = a.getSharedPreferences(PREFS, 0);
            if (!p.getBoolean("applied", false)) return;       // AI DBL was not touched by Gaming mode
            int prev = p.getInt("prev", 1);
            Object dlp = Rf.single(DLP, a);
            synchronized (LOCK) {
                if (prev == 0) {
                    int cur = rd(dlp, DBL), want = a.getSharedPreferences(ARPREFS, 0).getInt("want", -1);
                    if (cur == 1 || want == 1) { nap(1500); write(a, dlp, 0, "restore previous state: off"); }
                    else log("restore: already off (user choice kept)");
                } else {
                    log("restore: previous state was on: left on (AutoRestore keeps it); 0x380=" + rd(dlp, DBL));
                }
                p.edit().putBoolean("applied", false).commit();
            }
        } catch (Throwable t) { log("restore failed: " + t); }
    }

    private static void register() {
        if (observer != null) return;
        handler = new Handler(Looper.getMainLooper());
        observer = new ContentObserver(handler) {
            @Override public void onChange(boolean selfChange) {
                if (!active) return;
                handler.removeCallbacks(reapply);          // debounce: one check per burst of events
                handler.postDelayed(reapply, SETTLE_MS);
            }
        };
        app.getContentResolver().registerContentObserver(Settings.System.getUriFor("dynamic_black_enabled"), false, observer);
        log("watching the AI DBL setting (event driven, no polling)");
    }

    private static void stopInternal() {
        active = false;
        try {
            if (observer != null && app != null) app.getContentResolver().unregisterContentObserver(observer);
            if (handler != null) handler.removeCallbacks(reapply);
        } catch (Throwable ignored) { }
        observer = null;
    }

    private static final Runnable reapply = new Runnable() {
        @Override public void run() {
            new Thread(new Runnable() { @Override public void run() { check(); } }, "GamingDbl").start();
        }
    };

    private static void check() {
        try {
            synchronized (LOCK) {
                if (!active || app == null) return;
                Object dlp = Rf.single(DLP, app);
                int v = rd(dlp, DBL);
                if (v == 1) { log("event: AI DBL still on, nothing to do"); return; }
                int want = app.getSharedPreferences(ARPREFS, 0).getInt("want", -1);
                if (want == 0) { log("event: AI DBL was switched off by the user during Gaming mode: re-application stopped"); stopInternal(); return; }
                String skip = exclusion(app, dlp);
                if (skip == null && !com.jmgo.setting.diagnostics.DblThermal.fullBrightness()) skip = "brightness is below 100, possibly a thermal cut";
                if (skip != null) { log("event: AI DBL is off but not re-applied: " + skip); return; }
                long now = SystemClock.elapsedRealtime();
                if (now - lastWrite < MIN_GAP_MS) { log("event: not re-applied (rate limit: last write " + (now - lastWrite) + " ms ago, minimum " + MIN_GAP_MS + ")"); return; }
                int n = 0, oldest = -1;
                for (int i = 0; i < stamps.length; i++) if (stamps[i] != 0 && now - stamps[i] < WINDOW_MS) n++;
                if (n >= MAX_REAPPLY) { log("event: not re-applied (rate limit: " + MAX_REAPPLY + " re-applications in " + (WINDOW_MS / 60000) + " min); will not retry until Gaming mode is toggled"); stopInternal(); return; }
                for (int i = 0; i < stamps.length; i++) if (stamps[i] == 0 || now - stamps[i] >= WINDOW_MS) { oldest = i; break; }
                stamps[oldest < 0 ? 0 : oldest] = now;
                log("event cut AI DBL (0x380=" + v + "): re-applying (" + (n + 1) + "/" + MAX_REAPPLY + " in the window)");
                write(app, dlp, 1, "re-application");
            }
        } catch (Throwable t) { log("check failed: " + t); }
    }
}
