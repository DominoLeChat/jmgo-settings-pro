package com.jmgo.setting.diagnostics;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.KeyEvent;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Toast;
import android.os.SystemClock;
import org.json.JSONObject;

/** Passive diagnostic view. No binder, hardware, network, file or timer access. */
public final class Dlp {
    private Dlp() {}
    private static volatile Sample latest;
    private static volatile Sample reference;

    private static String value(JSONObject obj, String key) {
        if (obj == null || obj.isNull(key)) return "—";
        String s = obj.optString(key, "—");
        return s.length() > 64 ? s.substring(0,64) : s;
    }

    private static final class Sample {
        final long received = SystemClock.elapsedRealtime();
        final String summary, details;
        final boolean usable;
        Sample(JSONObject o) {
            JSONObject t = o.optJSONObject("thermal"), limits = o.optJSONObject("limits");
            Object pref = o.opt("al_enabled");
            String stored = Boolean.TRUE.equals(pref) ? "ON" : Boolean.FALSE.equals(pref) ? "OFF" : "unknown";
            usable = !o.has("error") && o.optLong("ts",0)>0;
            summary = "AI DBL saved   " + stored
                + "\nBrightness (menu / estimate)   " + value(o,"brightness_menu") + " / " + value(o,"brightness_actual")
                + "\nRGB current %   " + value(o,"laser_current_pct") + "    Aperture   F/" + value(o,"aperture");
            details = "DMD / lens °C   " + value(t,"dmd") + " / " + value(t,"lens")
                + "\nDMD source / shutdown °C   " + value(limits,"dmd_source") + " / " + value(limits,"dmd_shutdown")
                + "\nThermal data fresh   " + value(t,"fresh") + "    Age   " + value(t,"age")
                + "\nLaser °C   " + value(t,"lasers") + "\nFans RPM   " + value(o,"fan1") + " / " + value(o,"fan2")
                + "\nDLP   " + value(o,"dlp_model") + "   " + value(o,"dlp_version")
                + "\nFirmware   " + value(o,"firmware_version");
        }
        long age() { return (SystemClock.elapsedRealtime()-received)/1000; }
        String report() {
            long seconds = age();
            return (seconds>30 ? "STALE · " : "") + seconds+" s ago\n"+summary;
        }
    }

    public static void observe(JSONObject data) {
        try { latest = data==null ? null : new Sample(data); }
        catch (RuntimeException ignored) { latest=null; }
    }

    /** Use our own viewport. The OEM alert theme can clip messages after two lines. */
    private static final class Panel {
        final Context context;
        final Dialog dialog;
        final ScrollView viewport;
        final TextView readings;
        final LinearLayout actions;
        final Button refresh, mark, clear;
        Sample shown;

        int dp(int n) { return Math.round(context.getResources().getDisplayMetrics().density*n); }
        TextView label(String text, int sp, int color) {
            TextView v = new TextView(context);
            v.setTextSize(sp);
            v.setTextColor(color);
            v.setText(text);
            v.setSingleLine(false);
            v.setMaxLines(Integer.MAX_VALUE);
            v.setEllipsize(null);
            return v;
        }
        Button action(String title, View.OnClickListener listener) {
            Button b = new Button(context);
            b.setText(title);
            b.setTextSize(14);
            b.setAllCaps(false);
            b.setGravity(Gravity.CENTER);
            b.setMinWidth(0);
            b.setMinimumWidth(0);
            b.setMinHeight(dp(40));
            b.setPadding(dp(3),dp(3),dp(3),dp(3));
            b.setFocusable(true);
            b.setOnClickListener(listener);
            b.setOnFocusChangeListener((v,focus) -> paint(b,focus));
            paint(b,false);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0,-2,1f);
            lp.setMargins(dp(2),dp(4),dp(2),0);
            actions.addView(b,lp);
            return b;
        }
        void paint(Button b,boolean focus) {
            b.setTextColor(focus ? 0xff102034 : Color.WHITE);
            b.setBackgroundColor(focus ? 0xff94ecdf : 0xff34445c);
        }
        void render() {
            Sample ref = reference;
            boolean ok = shown!=null && shown.usable;
            String message = ok ? "Snapshot · "+shown.report()+"\n"+shown.details
                : "No usable sample. Open the quick panel and wait for readings, then return here.";
            if (ref!=null) message+="\n\nMarked snapshot · "+ref.report()+"\n"+ref.details;
            if (DblWake.supported()) message="Restart AI DBL on boot / wake · "+
                (DblWake.enabled(context) ? "ON" : "OFF")+"\n"+DblWake.status(context)+"\n\n"+message;
            readings.setText(message);
            if (mark.hasFocus() || clear.hasFocus()) refresh.requestFocus();
            mark.setVisibility(ok && shown.age()<=30 ? View.VISIBLE : View.GONE);
            clear.setVisibility(ref!=null ? View.VISIBLE : View.GONE);
            viewport.scrollTo(0,0);
        }
        Panel(View anchor) {
            context=anchor.getContext();
            dialog=new Dialog(context, android.R.style.Theme_Material_NoActionBar);
            Window w=dialog.getWindow();
            WindowManager.LayoutParams params=w.getAttributes();
            params.type=WindowManager.LayoutParams.TYPE_APPLICATION_ATTACHED_DIALOG;
            params.token=anchor.getWindowToken();
            w.setAttributes(params);
            w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            w.setGravity(Gravity.CENTER);
            LinearLayout root=new LinearLayout(context);
            root.setOrientation(LinearLayout.VERTICAL);
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(0xff162236);
            bg.setCornerRadius(dp(14));
            root.setBackground(bg);
            root.setPadding(dp(18),dp(10),dp(18),dp(10));
            root.addView(label("DLP diagnostics",20,Color.WHITE));
            root.addView(label("AI DBL on chip · No hardware readback",14,0xffffd991));
            viewport=new ScrollView(context);
            viewport.setVerticalScrollBarEnabled(true);
            viewport.setScrollbarFadingEnabled(false);
            viewport.setFocusable(false);
            readings=label("",15,Color.WHITE);
            readings.setPadding(0,dp(6),dp(12),dp(6));
            viewport.addView(readings,new ScrollView.LayoutParams(-1,-2));
            root.addView(viewport,new LinearLayout.LayoutParams(-1,0,1f));
            root.addView(label("↑ ↓  Scroll      ← →  Choose      OK  Select      Back  Close",12,0xffbbd0ea));
            actions=new LinearLayout(context);
            root.addView(actions,new LinearLayout.LayoutParams(-1,-2));
            refresh=action("Refresh",v -> { shown=latest; render(); });
            mark=action("Mark sample",v -> {
                if (shown!=null && shown.usable && shown.age()<=30) {
                    reference=shown;
                    Toast.makeText(context,"Snapshot marked",Toast.LENGTH_SHORT).show();
                } else Toast.makeText(context,"Refresh before marking",Toast.LENGTH_SHORT).show();
                render();
            });
            clear=action("Clear mark",v -> { reference=null; render(); });
            if (DblWake.supported()) {
                Button restart=action("DBL restart",v -> {
                    boolean enable=!DblWake.enabled(context);
                    DblWake.enable(context,enable);
                    render();
                    Toast.makeText(context,enable ? "Boot / wake cycle enabled for saved AI DBL ON" :
                        "Boot / wake cycle disabled",Toast.LENGTH_LONG).show();
                });
                restart.setTextSize(12);
            }
            action("Close",v -> dialog.dismiss());
            dialog.setOnKeyListener((d,key,event) -> {
                if (key!=KeyEvent.KEYCODE_DPAD_DOWN && key!=KeyEvent.KEYCODE_DPAD_UP) return false;
                if (event.getAction()==KeyEvent.ACTION_DOWN) {
                    int step=Math.max(1,viewport.getHeight()/3);
                    viewport.scrollBy(0,key==KeyEvent.KEYCODE_DPAD_DOWN ? step : -step);
                }
                return true;
            });
            shown=latest;
            render();
            dialog.setContentView(root);
            DisplayMetrics dm=context.getResources().getDisplayMetrics();
            w.setLayout(Math.min(dp(660),dm.widthPixels*92/100),dm.heightPixels*88/100);
            refresh.requestFocus();
        }
    }

    public static void show(View anchor) {
        if (anchor.getWindowToken()==null) return;
        try {
            Dialog dialog=new Panel(anchor).dialog;
            View.OnAttachStateChangeListener callback=new View.OnAttachStateChangeListener() {
                public void onViewAttachedToWindow(View v) {}
                public void onViewDetachedFromWindow(View v) { if (dialog.isShowing()) dialog.dismiss(); }
            };
            dialog.setOnDismissListener(d->anchor.removeOnAttachStateChangeListener(callback));
            dialog.show();
            anchor.addOnAttachStateChangeListener(callback);
        } catch (RuntimeException ignored) {
            Toast.makeText(anchor.getContext(),"DLP diagnostics unavailable",Toast.LENGTH_SHORT).show();
        }
    }
}
