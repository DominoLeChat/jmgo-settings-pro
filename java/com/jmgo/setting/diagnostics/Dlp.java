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
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.json.JSONObject;

/** Live summary of the cached monitor data, technical details below, and a separate user-requested service report. */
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

    /** A JSON list such as [46,45,44] as 46 / 45 / 44. */
    private static String list(JSONObject obj,String key) {
        return value(obj,key).replaceAll("[\\[\\]\"]","").replace(",", " / ");
    }
    private static String unit(String value,String unit) { return "—".equals(value) ? value : value+" "+unit; }
    private static String pair(String a,String b) { return "—".equals(a) && "—".equals(b) ? "—" : a+" / "+b; }

    private static final class Sample {
        final long received = SystemClock.elapsedRealtime();
        final boolean usable, thermalFresh;
        final int thermalAge, fan1, fan2;
        final double laser, derate, laserStop, dmd, dmdStop, duty1, duty2;
        final String menu, estimate, aperture;
        final List<DlpBoard.Group> left=new ArrayList<>(), right=new ArrayList<>();
        Sample(JSONObject o) {
            JSONObject t = o.optJSONObject("thermal"), limits = o.optJSONObject("limits");
            Object pref = o.opt("al_enabled");
            String stored = Boolean.TRUE.equals(pref) ? "ON" : Boolean.FALSE.equals(pref) ? "OFF" : "unknown";
            usable = !o.has("error") && o.optLong("ts",0)>0;
            if (usable && DblWake.supported() && o.has("laser_current_pct"))
                trace.add(received,rawRgb.get(),stored,value(o,"brightness_pct"),value(o,"aperture"));
            thermalFresh=t!=null && t.optBoolean("fresh",false);
            thermalAge=t==null ? 0 : t.optInt("age");
            laser=real(t,"laser_max"); dmd=real(t,"dmd");
            derate=real(limits,"laser_derate"); laserStop=real(limits,"laser_shutdown"); dmdStop=real(limits,"dmd_shutdown");
            fan1=o.optInt("fan1",-1); fan2=o.optInt("fan2",-1);
            org.json.JSONArray duty=t==null ? null : t.optJSONArray("fan_duty");
            duty1=duty==null ? Double.NaN : duty.optDouble(0,Double.NaN);
            duty2=duty==null ? Double.NaN : duty.optDouble(1,Double.NaN);
            menu=value(o,"brightness_menu"); estimate=value(o,"brightness_actual"); aperture=value(o,"aperture");
            left.add(new DlpBoard.Group("Temperatures")
                .row("Lasers",unit(list(t,"lasers"),"°C"))
                .row("Hottest laser",unit(value(t,"laser_max"),"°C"))
                .row("Lasers dim / shut down at",unit(pair(value(limits,"laser_derate"),value(limits,"laser_shutdown")),"°C"))
                .row("DMD chip",unit(value(t,"dmd"),"°C"))
                .row("DMD shuts down at",unit(value(limits,"dmd_shutdown"),"°C"))
                .row("DMD sensor",value(limits,"dmd_source"))
                .row("Lens",unit(value(t,"lens"),"°C"))
                .row("Valid sample / age",(t==null ? "—" : thermalFresh ? "yes" : "no")+" / "+unit(value(t,"age"),"s")));
            left.add(new DlpBoard.Group("Fans")
                .row("Fan 1 / fan 2",unit(pair(value(o,"fan1"),value(o,"fan2")),"RPM"))
                .row("Power",unit(list(t,"fan_duty"),"%"))
                .row("Control mode",value(t,"fan_mode"))
                .row("PID targets",list(limits,"pid_targets")));
            right.add(new DlpBoard.Group("Picture")
                .row("AI DBL saved",stored)
                .row("Brightness menu / estimate",pair(menu,estimate))
                .row("Brightness % / mode",pair(value(o,"brightness_pct"),value(o,"brightness_mode")))
                .row("Laser current R / G / B",unit(list(o,"laser_current_pct"),"%"))
                .row("Aperture setting","—".equals(aperture) ? aperture : "F/"+aperture)
                .row("Overlap level",value(t,"overlap_level"))
                .row("B/W status",value(o,"bw_status")));
            right.add(new DlpBoard.Group("Signal")
                .row("Input",value(o,"input_rslt"))
                .row("Input FPS / VRR",pair(value(o,"input_fps"),value(o,"input_vrr")))
                .row("Android display",value(o,"output_width")+" × "+value(o,"output_height")+" · "+value(o,"output_hz")+" Hz"));
            right.add(new DlpBoard.Group("Versions")
                .row("DLP controller",value(o,"dlp_model"))
                .row("DLP firmware",value(o,"dlp_version"))
                .row("Processor",value(o,"chip"))
                .row("JMGO firmware",value(o,"firmware_version")));
        }
        private static double real(JSONObject o,String key) { return o==null ? Double.NaN : o.optDouble(key,Double.NaN); }
        long age() { return (SystemClock.elapsedRealtime()-received)/1000; }
        boolean recent() { return age()<=DlpSummary.STALE; }
        boolean thermal() { return thermalFresh && age()+thermalAge<=DlpSummary.STALE; }
    }

    /** The groups of a sample, with the marked value next to each value that changed. */
    private static List<DlpBoard.Group> compared(List<DlpBoard.Group> now,List<DlpBoard.Group> before) {
        if (before==null) return now;
        List<DlpBoard.Group> out=new ArrayList<>();
        for (int i=0;i<now.size();i++) {
            DlpBoard.Group g=new DlpBoard.Group(now.get(i).title);
            for (String[] r:now.get(i).rows) {
                String old=before.get(i).find(r[0]);
                g.row(r[0],r[1].equals(old) ? r[1] : r[1]+"  (was "+old+")");
            }
            out.add(g);
        }
        return out;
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
        FocusDrift.sample(LaserWear.context(),data);
    }

    /** Use our own viewport. The OEM alert theme can clip messages after two lines. */
    private static final class Panel {
        final Context context;
        final Dialog dialog;
        final ScrollView viewport;
        final TextView readings;
        final LinearLayout actions;
        final DlpBoard board;
        final Button close;
        final TextView heading;
        /** Buttons of each page. Every page also has the last button. */
        final java.util.Map<Integer,List<Button>> sets=new java.util.HashMap<>();
        Button mark, clear;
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
        Button action(int page,String title,View.OnClickListener listener) {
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
            if (!sets.containsKey(page)) sets.put(page,new ArrayList<>());
            sets.get(page).add(b);
            return b;
        }
        void paint(Button b,boolean focus) {
            Skin.button(b);
        }
        static final int EVERY=-1, OVERVIEW=0, TOOLS=1, IRIS=2, TRACE=3, WAKE=4;
        int page=OVERVIEW;
        volatile boolean closed;
        String feedback="";
        Button check,restart;
        final android.os.Handler ui=new android.os.Handler(android.os.Looper.getMainLooper());
        /** Redraws from values already in memory. Asks the projector for nothing. */
        final Runnable tick=new Runnable() {
            public void run() {
                if (closed) return;
                if (page<=TOOLS) render();
                ui.postDelayed(this,1000);
            }
        };
        boolean detail() { return page>TOOLS; }
        /** Changes the page and puts the focus on its first button, or on the one that opened the page just left. */
        void go(int target) {
            int from=page;
            page=target;
            render();
            viewport.scrollTo(0,0);
            if (target==TOOLS && from>TOOLS) sets.get(TOOLS).get(from-IRIS).requestFocus();
            else if (target==OVERVIEW && more!=null) more.requestFocus();
            else first();
        }
        Button more;
        /** One level up. False on the first page, where Back closes the panel. */
        boolean up() {
            if (page==OVERVIEW) return false;
            go(detail() ? TOOLS : OVERVIEW);
            return true;
        }
        void readOnce() {
            long now=SystemClock.elapsedRealtime();
            android.os.Handler h=DblWake.reader();
            if (h==null || now<nextRead) {
                Toast.makeText(context,h==null?"Worker unavailable or wake pending":
                    "Read again in "+((nextRead-now+999)/1000)+"s",Toast.LENGTH_SHORT).show();
                return;
            }
            nextRead=now+60000;
            long epoch=DblWake.epoch();
            ControllerReport result=new ControllerReport(now);
            feedback="Reading JMGO service…";
            render();
            Runnable task=new Runnable() {
                void done(String message) {
                    ui.post(() -> {
                        if (closed) return;
                        feedback=message;
                        if (result.complete()) report=result;
                        if (!detail()) render();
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
            Sample now=latest;
            if (now!=null && now.usable) shown=now;
            boolean lost=false;
            for (java.util.Map.Entry<Integer,List<Button>> set:sets.entrySet()) for (Button b:set.getValue()) {
                boolean visible=(set.getKey()==EVERY || set.getKey()==page) &&
                    (b!=mark || (shown!=null && shown.recent())) && (b!=clear || reference!=null);
                lost|=!visible && b.hasFocus();
                int state=visible ? View.VISIBLE : View.GONE;
                if (b.getVisibility()!=state) b.setVisibility(state);
            }
            close.setText(page==OVERVIEW ? "Close" : "Back");
            if (lost) first();
            heading.setText("DLP diagnostics"+(page==IRIS ? " · Iris / DBL" : page==TRACE ? " · RGB trace" : page==WAKE ? " · Wake log" : ""));
            readings.setVisibility(detail() ? View.VISIBLE : View.GONE);
            board.setVisibility(detail() ? View.GONE : View.VISIBLE);
            if (page==TRACE) readings.setText(trace.show(SystemClock.elapsedRealtime()));
            else if (page==IRIS) readings.setText(DblWake.chipStatus(context)+"\n\n"+LightRecorder.show(context));
            else if (page==WAKE) {
                check.setText(DblWake.checking(context) ? "DBL check · ON" : "DBL check · OFF");
                restart.setText(DblWake.enabled(context) ? "DBL restart · ON" : "DBL restart · OFF");
                readings.setText("Chip check on boot / wake · "+(DblWake.checking(context)?"ON":"OFF")+
                    "\nRestart AI DBL on boot / wake · "+(DblWake.enabled(context)?"ON":"OFF")+
                    "\n"+DblWake.status(context));
            } else overview();
        }
        void first() {
            Button b=sets.get(page).get(0);
            (b.getVisibility()==View.VISIBLE ? b : close).requestFocus();
        }
        int setting(String key) { return android.provider.Settings.System.getInt(context.getContentResolver(),key,-1); }
        void overview() {
            Sample s=shown, ref=reference;
            boolean recent=s!=null && s.recent(), thermal=s!=null && s.thermal();
            int position=setting("motor_position_aperture_motor");
            DlpSummary.Card chip=DlpSummary.chip(setting("dynamic_black_enabled"),DblChip.state(),DblChip.age()),
                lasers=DlpSummary.lasers(thermal,s==null?0:s.laser,s==null?0:s.derate,s==null?0:s.laserStop),
                dmd=DlpSummary.dmd(thermal,s==null?0:s.dmd,s==null?0:s.dmdStop),
                fans=DlpSummary.fans(recent,s==null?-1:s.fan1,s==null?-1:s.fan2,s==null?-1:Math.max(s.duty1,s.duty2),
                    recent && Protection.stopped(0,s.duty1),recent && Protection.stopped(1,s.duty2)),
                iris=DlpSummary.iris(position<0 ? null : LightRecord.stop(position),setting("dynamic_aperture_enabled"),IrisWear.today()),
                light=DlpSummary.light(recent,s==null?"—":s.menu,s==null?"—":s.estimate);
            String line=(feedback.isEmpty() ? "" : feedback+" · ")+(s==null ? "The temperature monitor has not sent a reading yet" :
                (recent ? "Live · updated " : "No new reading · last one ")+DlpSummary.ago(s.age())+
                (ref!=null ? " · compared with the mark from "+DlpSummary.ago(ref.age()) : ""));
            board.summary(DlpSummary.headline(chip,lasers,dmd,fans),DlpSummary.worst(chip,lasers,dmd,fans),line,
                chip,lasers,dmd,fans,iris,light);
            List<DlpBoard.Group> none=Collections.emptyList(), after=new ArrayList<>();
            if (report!=null) {
                long time=SystemClock.elapsedRealtime();
                DlpBoard.Group g=new DlpBoard.Group(report.title(time,markedReport));
                for (String[] r:report.rows(markedReport)) g.row(r[0],r[1]);
                after.add(g.row("Driver nodes",report.nodes).row("Service values","Physical state unverified"));
            }
            board.details(DblWake.supported() ? Collections.singletonList(chipGroup()) : none,
                s==null ? none : compared(s.left,ref==null ? null : ref.left),
                s==null ? none : compared(s.right,ref==null ? null : ref.right),after);
        }
        /** The lines of the chip status, as rows. */
        DlpBoard.Group chipGroup() {
            String[] lines=DblWake.chipStatus(context).split("\n");
            DlpBoard.Group g=new DlpBoard.Group(lines[0]);
            for (int i=1;i<lines.length;i++) {
                String[] part=lines[i].split(" {3}",2);
                g.row(part[0],part.length>1 ? part[1].trim().replaceAll(" {2,}"," ") : "");
            }
            return g;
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
            heading=label("DLP diagnostics",20,Skin.title(context));
            heading.setTypeface(null,android.graphics.Typeface.BOLD);
            root.addView(heading);
            viewport=new ScrollView(context);
            viewport.setVerticalScrollBarEnabled(true);
            viewport.setScrollbarFadingEnabled(false);
            // The default bar cannot be seen on the dark themes.
            if (android.os.Build.VERSION.SDK_INT>=29) viewport.setVerticalScrollbarThumbDrawable(new ColorDrawable(Skin.value(context)));
            viewport.setFocusable(false);
            readings=label("",15,Skin.normal(context));
            readings.setPadding(0,dp(6),dp(12),dp(6));
            board=new DlpBoard(context);
            LinearLayout content=new LinearLayout(context);
            content.setOrientation(LinearLayout.VERTICAL);
            content.addView(board);
            content.addView(readings);
            viewport.addView(content,new ScrollView.LayoutParams(-1,-2));
            root.addView(viewport,new LinearLayout.LayoutParams(-1,0,1f));
            TextView keys=label("↑ ↓  Scroll      ← →  Choose      OK  Select      Back  Previous or close",12,Skin.value(context));
            keys.setPadding(0,dp(6),0,0);
            root.addView(keys);
            actions=new LinearLayout(context);
            root.addView(actions,new LinearLayout.LayoutParams(-1,-2));
            if (DblWake.supported()) action(OVERVIEW,"Read DLP",v -> readOnce());
            mark=action(OVERVIEW,"Mark",v -> {
                if (shown!=null && shown.recent()) {
                    reference=shown;
                    markedReport=report!=null && SystemClock.elapsedRealtime()-report.start<=30000?report:null;
                    Toast.makeText(context,"Marked · later changes show the marked value",Toast.LENGTH_SHORT).show();
                } else Toast.makeText(context,"Wait for a new reading before marking",Toast.LENGTH_SHORT).show();
                render();
            });
            clear=action(OVERVIEW,"Clear mark",v -> { reference=null; markedReport=null; render(); });
            if (DblWake.supported()) {
                more=action(OVERVIEW,"Tools",v -> go(TOOLS));
                // Same order as the page numbers.
                action(TOOLS,"Iris / DBL",v -> go(IRIS));
                action(TOOLS,"RGB trace",v -> go(TRACE));
                action(TOOLS,"Wake log",v -> go(WAKE));
                action(TOOLS,"LSR",v -> LsrPanel.open(anchor));
                action(IRIS,"Record 60s",v -> {
                    Toast.makeText(context,LightRecorder.start(context),Toast.LENGTH_LONG).show();
                    render();
                });
                action(IRIS,"Refresh",v -> render());
                action(TRACE,"Refresh",v -> render());
                action(WAKE,"Refresh",v -> render());
                check=action(WAKE,"DBL check",v -> {
                    boolean enable=!DblWake.checking(context);
                    DblWake.check(context,enable);
                    render();
                    Toast.makeText(context,enable ? "Chip check after boot / wake enabled" :
                        "Chip check after boot / wake disabled",Toast.LENGTH_LONG).show();
                });
                restart=action(WAKE,"DBL restart",v -> {
                    boolean enable=!DblWake.enabled(context);
                    DblWake.enable(context,enable);
                    render();
                    Toast.makeText(context,enable ? "Boot / wake cycle enabled for saved AI DBL ON" :
                        "Boot / wake cycle disabled",Toast.LENGTH_LONG).show();
                });
            }
            close=action(EVERY,"Close",v -> { if (!up()) dialog.dismiss(); });
            dialog.setOnKeyListener((d,key,event) -> {
                if (key==KeyEvent.KEYCODE_BACK && page!=OVERVIEW) {
                    if (event.getAction()==KeyEvent.ACTION_UP && !event.isCanceled()) up();
                    return true;
                }
                if (key!=KeyEvent.KEYCODE_DPAD_DOWN && key!=KeyEvent.KEYCODE_DPAD_UP) return false;
                if (event.getAction()==KeyEvent.ACTION_DOWN) {
                    int step=Math.max(1,viewport.getHeight()/3);
                    viewport.scrollBy(0,key==KeyEvent.KEYCODE_DPAD_DOWN ? step : -step);
                }
                return true;
            });
            render();
            dialog.setContentView(root);
            DisplayMetrics dm=context.getResources().getDisplayMetrics();
            w.setLayout(Math.min(dp(740),dm.widthPixels*92/100),dm.heightPixels*88/100);
            first();
            ui.postDelayed(tick,1000);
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
