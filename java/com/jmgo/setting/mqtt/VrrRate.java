package com.jmgo.setting.mqtt;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

/**
 * Measured VRR rate. Two displays:
 * - a caption under the VRR tile of the JMGO gaming bar, only while the bar is open. The bar belongs to a signed system
 *   app, so the caption is a separate window placed from the tile's position on screen;
 * - JMGO's own "FPS" overlay on HDMI sources. The firmware ships it switched off behind a global setting.
 */
public final class VrrRate {
    private static final String TAG = "VrrRate", BAR = "com.jmgo.jmgocommonui", OVERLAY = "jmgo_vrr_fps_display";
    private static final int ID_GET_VRR_FREQ = 0x555, ACTIVE = 0xff77fff0;   // ACTIVE: the bar's colour for an enabled option
    private static final long PERIOD_MS = 250;
    private static final int MAX_MISSES = 4;

    private static final Handler main = new Handler(Looper.getMainLooper());
    private static Handler worker;
    private static volatile AccessibilityService service;
    private static boolean running;      // worker thread
    private static int misses;           // worker thread
    private static TextView caption;     // main thread, like the two below
    private static WindowManager windows;
    private static WindowManager.LayoutParams place;

    private VrrRate() { }

    /** Rate in Hz, 0 while VRR is inactive, -1 when the service does not answer. Binder call: not on the main thread. */
    public static int read() {
        try { return Rf.i(Rf.scall("com.jmgo.setting.recovery.OemSoundBinderClient", "getTvValue", ID_GET_VRR_FREQ, -1), -1); }
        catch (Exception | LinkageError e) { return -1; }
    }

    // ---------------- gaming bar ----------------
    /** Called for every accessibility event. Nothing runs until a window of the bar's app opens. */
    public static void event(AccessibilityService s, AccessibilityEvent e) {
        if (e == null || e.getEventType() != AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED
                || e.getPackageName() == null || !BAR.contentEquals(e.getPackageName())) return;
        service = s;
        if (worker == null) {
            HandlerThread t = new HandlerThread(TAG);
            t.start();
            worker = new Handler(t.getLooper());
        }
        worker.post(() -> {
            misses = 0;
            if (!running) { running = true; tick(); }
        });
    }

    private static void tick() {
        Rect tile = null;
        String text = null;
        boolean open = false;
        try {
            AccessibilityNodeInfo root = service.getRootInActiveWindow();
            // refresh() asks the window itself, so a bar that has just closed is not taken from the cache.
            open = root != null && root.getPackageName() != null && BAR.contentEquals(root.getPackageName()) && root.refresh();
            if (open) tile = tile(root);
            if (tile != null) text = VrrRules.label(read());
        } catch (RuntimeException e) { Log.w(TAG, "Gaming bar not readable", e); open = false; }
        misses = open ? 0 : misses + 1;
        final Rect where = tile;
        final String shown = text;
        final AccessibilityService owner = service;
        main.post(() -> paint(owner, where, shown));
        if (misses < MAX_MISSES) worker.postDelayed(VrrRate::tick, PERIOD_MS);
        else running = false;
    }

    private static Rect tile(AccessibilityNodeInfo root) {
        for (AccessibilityNodeInfo n : root.findAccessibilityNodeInfosByText("VRR")) {
            if (!VrrRules.title(n.getText()) || !n.isVisibleToUser()) continue;
            Rect r = new Rect();
            n.getBoundsInScreen(r);
            int titleHeight = r.height();
            for (AccessibilityNodeInfo p = n.getParent(); p != null; p = p.getParent()) {
                p.getBoundsInScreen(r);
                if (VrrRules.tile(r.width(), r.height(), titleHeight)) return r;
            }
        }
        return null;
    }

    private static void paint(AccessibilityService s, Rect tile, String text) {
        try {
            if (tile == null || text == null) { hide(); return; }
            boolean fresh = caption == null;
            if (fresh) {
                caption = new TextView(s);
                caption.setTextColor(ACTIVE);
                caption.setGravity(Gravity.CENTER_HORIZONTAL);
                caption.setSingleLine(true);
                caption.setIncludeFontPadding(false);
                caption.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
                place = new WindowManager.LayoutParams(WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY,
                        WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE
                                | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
                        PixelFormat.TRANSLUCENT);
                place.gravity = Gravity.TOP | Gravity.LEFT;
                place.height = WindowManager.LayoutParams.WRAP_CONTENT;
                place.setTitle("VRR rate");
            }
            int y = tile.bottom + Math.round(VrrRules.px(tile.height(), 2));
            boolean moved = place.x != tile.left || place.y != y || place.width != tile.width();
            place.x = tile.left;
            place.y = y;
            place.width = tile.width();
            caption.setTextSize(TypedValue.COMPLEX_UNIT_PX, VrrRules.px(tile.height(), 12));
            if (!text.contentEquals(caption.getText())) caption.setText(text);
            if (fresh) {
                windows = (WindowManager) s.getSystemService(Context.WINDOW_SERVICE);
                windows.addView(caption, place);
            } else if (moved) windows.updateViewLayout(caption, place);
        } catch (RuntimeException e) { Log.w(TAG, "Caption not shown", e); hide(); }
    }

    private static void hide() {
        TextView old = caption;
        caption = null;
        if (old == null || windows == null) return;
        try { windows.removeViewImmediate(old); } catch (RuntimeException ignored) { }   // never attached, or service gone
    }

    // ---------------- Picture page ----------------
    /** Switch for JMGO's own overlay, right after the stock VRR row. */
    public static void row(LinearLayout page) {
        if (!com.jmgo.setting.diagnostics.DblWake.supported()) return;
        try {
            Context c = page.getContext();
            Object item = Class.forName("com.jmgo.setting.widget.ConfigItem").getConstructor(Context.class).newInstance(c);
            Rf.call(item, "buildToggle", "toggle", "Show VRR rate", MqttUi.fn2(on -> {
                if (set(c, on)) return;
                Toast.makeText(c, "Setting unchanged", Toast.LENGTH_SHORT).show();
                try { Rf.call(item, "setChecked", shown(c)); } catch (Exception ignored) { }
            }));
            Rf.call(item, "setChecked", shown(c));
            Rf.scall("com.jmgo.setting.utils.ViewExtKt", "addConfigItem", page, item);
        } catch (Exception | LinkageError e) { Log.w(TAG, "Row not added", e); }
    }

    private static boolean shown(Context c) { return Settings.Global.getInt(c.getContentResolver(), OVERLAY, 0) == 1; }

    private static boolean set(Context c, boolean on) {
        try { return Settings.Global.putInt(c.getContentResolver(), OVERLAY, on ? 1 : 0) && shown(c) == on; }
        catch (RuntimeException e) { Log.w(TAG, "Overlay setting refused", e); return false; }
    }
}
