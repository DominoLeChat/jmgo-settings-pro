package com.jmgo.setting.mqtt;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.Parcel;
import android.os.SystemClock;
import android.provider.Settings;
import android.util.Log;
import android.view.KeyEvent;
import com.jmgo.setting.diagnostics.DblWake;

/**
 * Freeze picture, Black screen and Shutdown timer, as actions for the remote buttons.
 * Menus are invisible while the picture is frozen or black, so the next key brings it back instead of acting on a
 * menu that nobody sees. scripts/brand.py connects this class to the button pickers and to the key service.
 */
public final class RemoteActions {
    private static final String TAG = "RemoteActions", CLIENT = "com.jmgo.setting.recovery.OemDlpBinderClient";
    private static final String[] ACTIONS = {"PICTURE_FREEZE_TOGGLE", "BLACK_SCREEN_TOGGLE", "SHUTDOWN_TIMER_CYCLE"};
    private static final String[] PSEUDO = {"__quick.picture_freeze__", "__quick.black_screen__", "__quick.shutdown_timer__"};
    private static final String[] LABELS = {"Freeze picture", "Black screen", "Shutdown timer"};
    // The curtain has no getter in the firmware. SHUTDOWN is the timer of JMGO's General page.
    private static final int ID_FREEZE = 0x3a2, ID_CURTAIN = 0x7d, ID_SHUTDOWN = 0x81;
    private static final int FAILED = Integer.MIN_VALUE;
    private static final long AGAIN_MS = 4000, WAKE_MS = 3000;

    private static final RemoteRules rules = RemoteRules.create();   // main thread for keys, see engaged()
    private static volatile int held = -1;                            // RemoteRules bits, -1 before the first use
    private static Handler worker;
    private static long timerShown = -AGAIN_MS;                       // worker thread

    private RemoteActions() { }

    // ---------------- names, called from the pickers ----------------
    private static int index(String[] from, String value) {
        for (int i = 0; i < from.length; i++) if (from[i].equals(value)) return i;
        return -1;
    }
    public static boolean isAction(String action) { return index(ACTIONS, action) >= 0; }
    public static String label(String action) { int i = index(ACTIONS, action); return i < 0 ? null : LABELS[i]; }
    public static String pseudo(String action) { int i = index(ACTIONS, action); return i < 0 ? null : PSEUDO[i]; }
    public static String action(String pseudo) { int i = index(PSEUDO, pseudo); return i < 0 ? null : ACTIONS[i]; }

    // ---------------- buttons ----------------
    /** True when the action is one of ours, whatever its result. */
    public static boolean dispatch(Context context, String action) {
        int i = index(ACTIONS, action);
        if (i < 0) return false;
        Context c = app(context);
        post(() -> {
            if (i == 2) timer(c);
            else if (!DblWake.supported()) say(c, LABELS[i] + " is not available on this firmware");
            else toggle(c, i == 0 ? RemoteRules.FREEZE : RemoteRules.BLACK);
        }, 0);
        return true;
    }

    /** Called first for every remote key. True hides the key from the apps. */
    public static boolean key(Context context, KeyEvent e) {
        if (e == null) return false;
        RemoteRules.Key result;
        synchronized (rules) {
            result = rules.key(e.getKeyCode(), e.getAction() == KeyEvent.ACTION_DOWN, e.getRepeatCount(),
                    held(context) != 0, SystemClock.uptimeMillis());
        }
        if (result == RemoteRules.Key.RESTORE) {
            Context c = app(context);
            post(() -> release(c), 0);
        }
        return result != RemoteRules.Key.PASS;
    }

    /** Sleep and wake. The projector never comes back frozen or black. */
    public static void power(Context context, boolean off) {
        if (held(context) == 0) return;
        Context c = app(context);
        post(() -> release(c), off ? 0 : WAKE_MS);
    }

    // ---------------- worker thread ----------------
    private static void toggle(Context c, int bit) {
        boolean on = (held(c) & bit) != 0;
        if (bit == RemoteRules.FREEZE) {
            int real = get(ID_FREEZE);      // the firmware also releases it by itself
            if (real == 0 || real == 1) on = real == 1;
        }
        if (on) {
            hold(c, held(c) | bit);
            release(c);
        } else if (send(bit, 1)) {
            synchronized (rules) { rules.engaged(SystemClock.uptimeMillis()); }
            hold(c, held(c) | bit);         // no message: it would be frozen into the picture
        } else say(c, bit == RemoteRules.FREEZE ? "Freeze refused · not available in 3D" : "Black screen refused");
    }

    /** Lifts both. A refused command stays recorded, so the next key tries again. */
    private static void release(Context c) {
        int left = held(c);
        for (int bit : new int[]{RemoteRules.BLACK, RemoteRules.FREEZE})
            if ((left & bit) != 0 && (send(bit, 0) || send(bit, 0))) left &= ~bit;
        hold(c, left);
        if (left != 0) Log.w(TAG, "Picture not restored: " + left);
    }

    private static boolean send(int bit, int value) {
        return set(bit == RemoteRules.FREEZE ? ID_FREEZE : ID_CURTAIN, value) == 1;
    }

    private static void timer(Context c) {
        int seconds = get(ID_SHUTDOWN);
        if (seconds == FAILED) { say(c, "Shutdown timer unavailable"); return; }
        long now = SystemClock.elapsedRealtime();
        boolean again = now - timerShown < AGAIN_MS;
        timerShown = now;
        // The first press only shows a running timer.
        if (RemoteRules.active(seconds) && !again) { say(c, RemoteRules.timer((seconds + 59) / 60)); return; }
        int minutes = RemoteRules.next(seconds);
        if (set(ID_SHUTDOWN, minutes) != 1) { say(c, "Shutdown timer unavailable"); return; }
        // JMGO's page derives its selected line from the time left, except after a custom duration.
        c.getSharedPreferences("settings", Context.MODE_PRIVATE).edit().putInt("shutDownCheckedId", -1).apply();
        say(c, RemoteRules.timer(minutes));
    }

    // ---------------- state ----------------
    private static SharedPreferences prefs(Context c) { return c.getSharedPreferences("remote_hold", Context.MODE_PRIVATE); }
    private static int boot(Context c) { return Settings.Global.getInt(c.getContentResolver(), Settings.Global.BOOT_COUNT, 0); }

    /** Survives a restart of the app, not a restart of the projector. */
    private static int held(Context c) {
        int now = held;
        if (now >= 0) return now;
        synchronized (rules) {
            if (held < 0) {
                SharedPreferences p = prefs(app(c));
                held = p.getInt("boot", -1) == boot(c) ? p.getInt("held", 0) : 0;
            }
            return held;
        }
    }

    private static void hold(Context c, int bits) {
        held = bits;
        prefs(c).edit().putInt("held", bits).putInt("boot", boot(c)).apply();
    }

    // ---------------- helpers ----------------
    private static Context app(Context c) {
        Context a = c.getApplicationContext();
        return a == null ? c : a;
    }

    private static synchronized void post(Runnable r, long delay) {
        if (worker == null) {
            HandlerThread t = new HandlerThread(TAG);
            t.start();
            worker = new Handler(t.getLooper());
        }
        worker.postDelayed(() -> {
            try { r.run(); } catch (RuntimeException e) { Log.w(TAG, "Action failed", e); }
        }, delay);
    }

    private static void say(Context c, String text) {
        try { Rf.scall("com.jmgo.setting.recovery.QuickCenterFeedback", "show", c, text); }
        catch (Exception | LinkageError e) { Log.w(TAG, text, e); }
    }

    private static int get(int id) {
        try { return Rf.i(Rf.scall(CLIENT, "getChecked", id), FAILED); }
        catch (Exception | LinkageError e) { return FAILED; }
    }

    /** Raw answer of the service. The app's own setter compares with a read, which the curtain and the timer do not allow. */
    private static int set(int id, int value) {
        if (get(ID_SHUTDOWN) == FAILED) return FAILED;      // connects the client, with an id known to have a getter
        Parcel in = Parcel.obtain(), out = Parcel.obtain();
        try {
            java.lang.reflect.Field f = Class.forName(CLIENT).getDeclaredField("dlpService");
            f.setAccessible(true);
            in.writeInterfaceToken("com.jmgo.middleware.dlp.IJmGODlpManagerService");
            in.writeInt(id);
            in.writeInt(value);
            if (!((IBinder) f.get(null)).transact(1, in, out, 0)) return FAILED;
            out.readException();
            int result = out.readInt();
            Log.i(TAG, "set 0x" + Integer.toHexString(id) + "=" + value + " result " + result);
            return result;
        } catch (Exception | LinkageError e) {
            Log.w(TAG, "set 0x" + Integer.toHexString(id), e);
            return FAILED;
        } finally { in.recycle(); out.recycle(); }
    }
}
