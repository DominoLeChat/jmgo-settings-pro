package com.jmgo.setting.diagnostics;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.KeyEvent;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.jmgo.setting.mqtt.Skin;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Toast;
import android.os.SystemClock;
import org.json.JSONObject;

/** Cached monitor view with a separate user-requested service report. */
public final class Dlp {
    private Dlp() {}
    static final LightTrace trace=new LightTrace();
    private static final ThreadLocal<int[]> rawRgb=new ThreadLocal<>();
    public static void beginSample() { rawRgb.remove(); }
    public static void raw(int[] rgb) { rawRgb.set(rgb); }
    private static String nodes() {
        try {
            String[] files=new java.io.File("/sys/class/jmgo_dlp").list();
            if (files==null) return "not visible";
            java.util.Arrays.sort(files);
            StringBuilder b=new StringBuilder();
            for (String name:files) if (name.matches("[A-Za-z0-9_-]{1,48}") && b.length()<320)
                b.append(name).append(" ");
            return b.length()==0?"none visible":b.toString();
        } catch (SecurityException e) { return "restricted"; }
    }
    private static ControllerReport report, markedReport;
    private static long nextRead;
    private static volatile Sample latest;
    private static volatile Sample reference;

    private static String value(JSONObject obj, String key) {
        if (obj == null || obj.isNull(key)) return "—";
        String s = obj.optString(key, "—");
        return s.length() > 64 ? s.substring(0,64) : s;
    }

    private static final class Sample {
        final long received = SystemClock.elapsedRealtime();
        final String summary, details, identity;
        final boolean usable;
        Sample(JSONObject o) {
            JSONObject t = o.optJSONObject("thermal"), limits = o.optJSONObject("limits");
            Object pref = o.opt("al_enabled");
            String stored = Boolean.TRUE.equals(pref) ? "ON" : Boolean.FALSE.equals(pref) ? "OFF" : "unknown";
            usable = !o.has("error") && o.optLong("ts",0)>0;
            if (usable && DblWake.supported() && o.has("laser_current_pct"))
                trace.add(received,rawRgb.get(),stored,value(o,"brightness_pct"),value(o,"aperture"));
            identity="DLP   "+value(o,"dlp_model")+"   "+value(o,"dlp_version")+
                "   ·   "+value(o,"chip")+"   ·   FW "+value(o,"firmware_version");
            summary = "AI DBL saved   " + stored
                + "\nBrightness (menu / estimate)   " + value(o,"brightness_menu") + " / " + value(o,"brightness_actual")
                + "\nRGB current %   " + value(o,"laser_current_pct") + "    Aperture   F/" + value(o,"aperture");
            details = "DMD / lens °C   " + value(t,"dmd") + " / " + value(t,"lens")
                + "\nDMD source / shutdown °C   " + value(limits,"dmd_source") + " / " + value(limits,"dmd_shutdown")
                + "\nThermal data fresh   " + value(t,"fresh") + "    Age   " + value(t,"age")
                + "\nLaser °C   " + value(t,"lasers") + "\nFans RPM   " + value(o,"fan1") + " / " + value(o,"fan2")
                + "\nLaser max / derate / shutdown °C   "+value(t,"laser_max")+" / "+value(limits,"laser_derate")+" / "+value(limits,"laser_shutdown")
                + "\nFan mode / duty   "+value(t,"fan_mode")+" / "+value(t,"fan_duty")+"   PID targets   "+value(limits,"pid_targets")
                + "\nOverlap level   "+value(t,"overlap_level")+"   B/W status   "+value(o,"bw_status")
                + "\nBrightness % / mode   "+value(o,"brightness_pct")+" / "+value(o,"brightness_mode")
                + "\nInput   "+value(o,"input_rslt")+"   FPS   "+value(o,"input_fps")+"   VRR   "+value(o,"input_vrr")
                + "\nAndroid display   "+value(o,"output_width")+" × "+value(o,"output_height")+"   "+value(o,"output_hz")+" Hz";
        }
        long age() { return (SystemClock.elapsedRealtime()-received)/1000; }
        String report() {
            long seconds = age();
            return (seconds>30 ? "STALE · " : "") + seconds+" s ago\n"+summary;
        }
    }

    static volatile Context app;
    private static long lastAlert=-900000;
    private static int severity;
    private static synchronized void warn(JSONObject data){
        Context c=app;
        if(c==null||data==null||data.has("error"))return;
        JSONObject t=data.optJSONObject("thermal"),l=data.optJSONObject("limits");
        long age=System.currentTimeMillis()/1000-data.optLong("ts",0);
        if(t==null||l==null||age<0||age>30||!t.optBoolean("fresh",false))return;
        double temp=t.optDouble("dmd"),limit=l.optDouble("dmd_shutdown");
        if(!(limit>30&&limit<150&&temp>0&&temp<160))return;
        long now=SystemClock.elapsedRealtime();
        int level=temp>=limit?2:temp>=limit-5?1:0;
        if(level==0){if(temp<limit-7)severity=0;return;}
        if(now-lastAlert<900000&&level<=severity)return;
        severity=level;lastAlert=now;
        String msg="DMD high temperature · "+Math.round(temp)+" / "+Math.round(limit)+" °C · Check ventilation";
        new android.os.Handler(android.os.Looper.getMainLooper()).post(()->Toast.makeText(c,msg,Toast.LENGTH_LONG).show());
    }
    public static void observe(JSONObject data) {
        try{warn(data);}catch(RuntimeException ignored){}
        try { latest = data==null ? null : new Sample(data); }
        catch (RuntimeException ignored) { latest=null; }
        LaserWear.sample(data,rawRgb.get());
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
            b.setTextSize(13);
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
            lp.setMargins(dp(3),dp(6),dp(3),0);
            actions.addView(b,lp);
            return b;
        }
        void paint(Button b,boolean focus) {
            Skin.button(b);
        }
        boolean wakePage,tracePage,lightPage;
        Button history,light,record,lsr;
        volatile boolean closed;
        String feedback="";
        Button page,read,restart,check;
        void readOnce() {
            long now=SystemClock.elapsedRealtime();
            android.os.Handler h=DblWake.reader();
            if (h==null || now<nextRead) {
                Toast.makeText(context,h==null?"Worker unavailable or wake pending":
                    "Read again in "+((nextRead-now+999)/1000)+"s",Toast.LENGTH_SHORT).show();
                return;
            }
            wakePage=tracePage=lightPage=false;
            nextRead=now+60000;
            long epoch=DblWake.epoch();
            ControllerReport result=new ControllerReport(now);
            feedback="Reading JMGO service…";
            render();
            android.os.Handler ui=new android.os.Handler(android.os.Looper.getMainLooper());
            Runnable task=new Runnable() {
                void done(String message) {
                    ui.post(() -> {
                        if (closed) return;
                        feedback=message;
                        if (result.complete()) {
                            report=result;
                            shown=latest;
                        }
                        if (!wakePage && !tracePage && !lightPage) render();
                    });
                }
                public void run() {
                    if (closed) return;
                    try {
                        android.os.PowerManager pm=(android.os.PowerManager)context.getSystemService(Context.POWER_SERVICE);
                        if (LsrPanel.busy() || DblWake.reader()!=h || DblWake.epoch()!=epoch || pm==null || !pm.isInteractive()
                                || SystemClock.elapsedRealtime()-now>15000) {
                            done("Read interrupted · previous results retained");
                            return;
                        }
                        result.next((method,index) -> Class.forName("com.jmgo.setting.recovery.OemDlpBinderClient")
                            .getMethod(method,int.class).invoke(null,index));
                        if (result.complete()) {
                            result.nodes=nodes();
                            DblWake.checkNow(context);
                            done("");
                        }
                        else if (!h.postDelayed(this,500)) done("Reader stopped");
                    } catch (Exception | LinkageError e) { done("Read failed · "+e.getClass().getSimpleName()); }
                }
            };
            if (!h.post(task)) { feedback="Reader unavailable"; render(); }
        }
        void render() {
            Sample ref = reference;
            boolean ok = shown!=null && shown.usable;
            String message = ok ? "Snapshot · "+shown.report()+"\n"+shown.details
                : "No usable sample. Open the quick panel and wait for readings, then return here.";
            if (ref!=null) message+="\n\nMarked snapshot · "+ref.report()+"\n"+ref.details;
            if (page!=null) {
                history.setText(tracePage?"Controller":"RGB trace");
                light.setText(lightPage?"Controller":"Iris / DBL");
                if (!lightPage && record.hasFocus()) refresh.requestFocus();
                record.setVisibility(lightPage?View.VISIBLE:View.GONE);
                lsr.setVisibility(lightPage?View.GONE:View.VISIBLE);
                restart.setVisibility(wakePage?View.VISIBLE:View.GONE);
                check.setVisibility(wakePage?View.VISIBLE:View.GONE);
                page.setText(wakePage?"Controller":"Wake log");
                String wake="Chip check on boot / wake · "+(DblWake.checking(context)?"ON":"OFF")+
                    "\nRestart AI DBL on boot / wake · "+(DblWake.enabled(context)?"ON":"OFF");
                if (tracePage) message=trace.show(SystemClock.elapsedRealtime());
                else if (lightPage) message=DblWake.chipStatus(context)+"\n\n"+LightRecorder.show(context);
                else if (wakePage) message=wake+"\n"+DblWake.status(context);
                else {
                    String info=report==null?"Select Read DLP to check the chip and service settings":
                        report.display(SystemClock.elapsedRealtime(),markedReport);
                    message=DblWake.chipStatus(context)+"\n\n"+(ok?shown.identity+"\n":"")+(feedback.isEmpty()?"":feedback+"\n")+
                        info+"\nService values · physical state unverified\n\n"+message;
                }
            }
            readings.setText(message);
            if (mark.hasFocus() || clear.hasFocus()) refresh.requestFocus();
            mark.setVisibility(!wakePage && !tracePage && ok && shown.age()<=30 ? View.VISIBLE : View.GONE);
            clear.setVisibility(!wakePage && !tracePage && ref!=null ? View.VISIBLE : View.GONE);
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
            root.setPadding(dp(18),dp(14),dp(18),dp(12));
            Skin.page(root);
            TextView heading=label("DLP diagnostics",20,Skin.title(context));
            heading.setTypeface(null,android.graphics.Typeface.BOLD);
            root.addView(heading);
            root.addView(label("Read DLP compares AI DBL with the chip and corrects it",14,Skin.value(context)));
            viewport=new ScrollView(context);
            viewport.setVerticalScrollBarEnabled(true);
            viewport.setScrollbarFadingEnabled(false);
            viewport.setFocusable(false);
            readings=label("",15,Skin.normal(context));
            readings.setPadding(0,dp(6),dp(12),dp(6));
            viewport.addView(readings,new ScrollView.LayoutParams(-1,-2));
            root.addView(viewport,new LinearLayout.LayoutParams(-1,0,1f));
            root.addView(label("↑ ↓  Scroll      ← →  Choose      OK  Select      Back  Close",12,Skin.value(context)));
            actions=new LinearLayout(context);
            root.addView(actions,new LinearLayout.LayoutParams(-1,-2));
            refresh=action("Refresh",v -> { shown=latest; render(); });
            if (DblWake.supported()) {
                read=action("Read DLP",v -> readOnce());
                lsr=action("LSR",v -> LsrPanel.open(anchor));
                history=action("RGB trace",v -> { tracePage=!tracePage; wakePage=lightPage=false; render(); });
                page=action("Wake log",v -> { wakePage=!wakePage; tracePage=lightPage=false; render(); });
                light=action("Iris / DBL",v -> { lightPage=!lightPage; wakePage=tracePage=false; render(); });
                record=action("Record 60s",v -> {
                    Toast.makeText(context,LightRecorder.start(context),Toast.LENGTH_LONG).show();
                    render();
                });
            }
            mark=action("Mark",v -> {
                if (shown!=null && shown.usable && shown.age()<=30) {
                    reference=shown;
                    markedReport=report!=null && SystemClock.elapsedRealtime()-report.start<=30000?report:null;
                    Toast.makeText(context,"Snapshot marked",Toast.LENGTH_SHORT).show();
                } else Toast.makeText(context,"Refresh before marking",Toast.LENGTH_SHORT).show();
                render();
            });
            clear=action("Clear",v -> { reference=null; markedReport=null; render(); });
            if (DblWake.supported()) {
                check=action("DBL check",v -> {
                    boolean enable=!DblWake.checking(context);
                    DblWake.check(context,enable);
                    render();
                    Toast.makeText(context,enable ? "Chip check after boot / wake enabled" :
                        "Chip check after boot / wake disabled",Toast.LENGTH_LONG).show();
                });
                check.setTextSize(12);
                restart=action("DBL restart",v -> {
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
            w.setLayout(Math.min(dp(740),dm.widthPixels*92/100),dm.heightPixels*88/100);
            refresh.requestFocus();
        }
    }

    public static void show(View anchor) {
        if (anchor.getWindowToken()==null) return;
        try {
            Panel panel=new Panel(anchor);
            Dialog dialog=panel.dialog;
            View.OnAttachStateChangeListener callback=new View.OnAttachStateChangeListener() {
                public void onViewAttachedToWindow(View v) {}
                public void onViewDetachedFromWindow(View v) { if (dialog.isShowing()) dialog.dismiss(); }
            };
            dialog.setOnDismissListener(d->{ panel.closed=true; LsrPanel.sleep(); anchor.removeOnAttachStateChangeListener(callback); });
            dialog.show();
            com.jmgo.setting.mqtt.PhoneMenu.track(dialog);
            anchor.addOnAttachStateChangeListener(callback);
        } catch (RuntimeException ignored) {
            Toast.makeText(anchor.getContext(),"DLP diagnostics unavailable",Toast.LENGTH_SHORT).show();
        }
    }
}
