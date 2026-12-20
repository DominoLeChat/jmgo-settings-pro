package com.jmgo.setting.diagnostics;

import android.app.AlertDialog;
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
            return (age()>30 ? "STALE · " : "") + age()+" s ago\n"+summary;
        }
    }

    public static void observe(JSONObject data) {
        try { latest = data==null ? null : new Sample(data); }
        catch (RuntimeException ignored) { latest=null; }
    }

    public static void show(View anchor) {
        if (anchor.getWindowToken()==null) return;
        try {
            Sample s = latest, ref = reference;
            boolean ok = s!=null && s.usable;
            String text = "AI DBL on chip   UNKNOWN\nSaved ON does not confirm activation.\n\n";
            if (!ok) text += "No sample. Open the quick panel, wait for readings, then return here.";
            else text += s.report()+"\n"+s.details;
            if (ref!=null) text+="\n\nReference · "+ref.report();
            AlertDialog.Builder b = new AlertDialog.Builder(anchor.getContext(),
                android.R.style.Theme_Material_Dialog_Alert)
                .setTitle("DLP diagnostics · snapshot")
                .setMessage(text)
                .setPositiveButton("Close",null);
            if (ok && s.age()<=30) b.setNeutralButton("Mark sample",(d,i)-> reference=s);
            if (ref!=null) b.setNegativeButton("Clear mark",(d,i)-> reference=null);
            AlertDialog dialog = b.create();
            Window w=dialog.getWindow();
            WindowManager.LayoutParams params=w.getAttributes();
            params.type=WindowManager.LayoutParams.TYPE_APPLICATION_ATTACHED_DIALOG;
            params.token=anchor.getWindowToken();
            w.setAttributes(params);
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
