package com.jmgo.setting.diagnostics;

import android.app.Dialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.jmgo.setting.mqtt.Skin;
import java.io.FileInputStream;
import java.nio.charset.StandardCharsets;

/** Explicit foreground-only LSR trial. No speed command or driver file write. */
final class LsrPanel {
    private static final String CLIENT="com.jmgo.setting.recovery.OemDlpBinderClient";
    private static final int ENABLE=0x202;
    private static volatile LsrPanel owner;
    private static long next;
    static boolean busy() { return owner!=null; }
    private final Context c;
    private final Handler ui=new Handler(Looper.getMainLooper()), worker;
    private final Dialog dialog;
    private final TextView message;
    private final Button start,stop;
    private final SharedPreferences prefs;
    private final long epoch;
    private volatile boolean cancelled,closed;
    private boolean running;
    // Access only on the existing hardware worker.
    private boolean attempted;
    private final Runnable end=() -> restore("Time limit");
    static void open(View anchor) {
        if (!DblWake.supported() || busy()) return;
        Handler h=DblWake.reader();
        if (h==null || SystemClock.elapsedRealtime()<next) {
            android.widget.Toast.makeText(anchor.getContext(),"Wake pending or LSR cooldown · wait 15s",
                android.widget.Toast.LENGTH_SHORT).show();
            return;
        }
        try { new LsrPanel(anchor,h); }
        catch (RuntimeException e) {
            android.widget.Toast.makeText(anchor.getContext(),"LSR panel unavailable",android.widget.Toast.LENGTH_SHORT).show();
        }
    }
    private LsrPanel(View anchor,Handler h) {
        c=anchor.getContext();
        prefs=c.getSharedPreferences("lsr_trial_109",Context.MODE_PRIVATE);
        worker=h;
        epoch=DblWake.epoch();
        dialog=new Dialog(c,android.R.style.Theme_Material_NoActionBar);
        Window w=dialog.getWindow();
        WindowManager.LayoutParams p=w.getAttributes();
        p.type=WindowManager.LayoutParams.TYPE_APPLICATION_ATTACHED_DIALOG;
        p.token=anchor.getWindowToken();
        w.setAttributes(p);
        w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        LinearLayout root=new LinearLayout(c);
        root.setOrientation(LinearLayout.VERTICAL);
        int pad=(int)(16*c.getResources().getDisplayMetrics().density);
        root.setPadding(pad,pad,pad,pad);
        Skin.page(root);
        TextView title=new TextView(c);
        title.setText("Laser speckle reduction · LSR");
        title.setTextSize(20);
        title.setTypeface(null,android.graphics.Typeface.BOLD);
        title.setTextColor(Skin.title(c));
        root.addView(title);
        message=new TextView(c);
        message.setTextSize(15);
        message.setTextColor(Skin.normal(c));
        message.setGravity(Gravity.CENTER_VERTICAL);
        message.setText("Checking service and driver…");
        root.addView(message,new LinearLayout.LayoutParams(-1,0,1));
        LinearLayout bars=new LinearLayout(c);
        for (int color:new int[]{0xff929292,0xffbb4949,0xff459554,0xff495ab0}) {
            View v=new View(c); v.setBackgroundColor(color);
            bars.addView(v,new LinearLayout.LayoutParams(0,-1,1));
        }
        root.addView(bars,new LinearLayout.LayoutParams(-1,0,1));
        LinearLayout row=new LinearLayout(c);
        start=button("Test ON · 10s");
        start.setVisibility(View.GONE);
        stop=button("Close");
        LinearLayout.LayoutParams left=new LinearLayout.LayoutParams(0,-2,1),right=new LinearLayout.LayoutParams(0,-2,1);
        left.topMargin=right.topMargin=left.rightMargin=pad/2;
        row.addView(start,left);
        row.addView(stop,right);
        root.addView(row);
        dialog.setContentView(root);
        dialog.setCanceledOnTouchOutside(false);
        dialog.setOnKeyListener((d,key,e)->{
            if (key!=android.view.KeyEvent.KEYCODE_BACK || !running) return false;
            if (e.getAction()==0) cancel();
            return true;
        });
        stop.setOnClickListener(v->{ if (running) cancel(); else dialog.dismiss(); });
        start.setOnClickListener(v->launch(false));
        View.OnAttachStateChangeListener detach=new View.OnAttachStateChangeListener() {
            public void onViewAttachedToWindow(View v) {}
            public void onViewDetachedFromWindow(View v) {
                v.removeOnAttachStateChangeListener(this);
                if (dialog.isShowing()) dialog.dismiss();
            }
        };
        dialog.setOnDismissListener(d->{
            anchor.removeOnAttachStateChangeListener(detach);
            closed=true;
            cancel();
        });
        dialog.show();
        anchor.addOnAttachStateChangeListener(detach);
        android.util.DisplayMetrics dm=c.getResources().getDisplayMetrics();
        w.setLayout(dm.widthPixels*82/100,dm.heightPixels*85/100);
        stop.requestFocus();
        owner=this;
        next=SystemClock.elapsedRealtime()+15000;
        if (!worker.post(this::inspect)) finish("Worker unavailable");
    }
    private Button button(String text) {
        Button b=new Button(c);
        b.setText(text); b.setTextSize(15); b.setFocusable(true);
        Skin.button(b);
        return b;
    }
    private LsrCheck check() {
        int value=-1;
        String line=null;
        try {
            value=(Integer)Class.forName(CLIENT).getMethod("getChecked",int.class).invoke(null,ENABLE);
        } catch (Exception | LinkageError ignored) {}
        try (FileInputStream in=new FileInputStream("/sys/class/jmgo_dlp/lsr_enable")) {
            byte[] buf=new byte[64];
            int n=in.read(buf);
            if (n>0 && n<buf.length) line=new String(buf,0,n,StandardCharsets.US_ASCII);
        } catch (Exception ignored) {}
        return new LsrCheck(value,line);
    }
    private boolean set(boolean on) {
        try {
            return (Boolean)Class.forName(CLIENT).getMethod("set",int.class,int.class)
                .invoke(null,ENABLE,on?1:0);
        } catch (Exception | LinkageError e) { return false; }
    }
    private boolean ready() {
        PowerManager pm=(PowerManager)c.getSystemService(Context.POWER_SERVICE);
        return !cancelled && !closed && DblWake.supported() && worker==DblWake.reader()
            && epoch==DblWake.epoch() && pm!=null && pm.isInteractive();
    }
    private void inspect() {
        LsrCheck flags=check();
        boolean recovery=prefs.getBoolean("pending",false);
        if (recovery && flags.off()) prefs.edit().remove("pending").commit();
        ui.post(()->{
            if (closed) return;
            message.setText(flags.describe()+"\nNo speed adjustment · compare the solid colours below.");
            if (!ready()) return;
            if (recovery && flags.on()) {
                message.append("\nPrevious OFF baseline not restored. Restore only if still appropriate.");
                start.setText("Restore prior OFF");
                start.setOnClickListener(v->launch(true));
            } else if (flags.off()) {
                message.append("\nExperimental · STOP or Back requests OFF. Recovery can fail if interrupted.");
            } else return;
            start.setVisibility(View.VISIBLE);
        });
    }
    private void launch(boolean recovery) {
        if (running || !dialog.isShowing() || !ready()) { message.setText("Reopen after wake"); return; }
        running=true;
        stop.setText("STOP · restore OFF");
        stop.requestFocus();
        start.setVisibility(View.GONE);
        message.setText("Checking again…");
        if (!worker.post(()->{
            LsrCheck flags=check();
            if (!ready()) { finish("Cancelled before change"); return; }
            if (recovery && flags.on() && prefs.getBoolean("pending",false)) {
                attempted=true; restore("Recovery"); return;
            }
            if (recovery || !flags.off() || !prefs.edit().putBoolean("pending",true).commit()) {
                finish("Test blocked\n"+flags.describe()); return;
            }
            if (!ready() || !worker.postDelayed(end,10000)) {
                prefs.edit().remove("pending").commit(); finish("Cancelled before change"); return;
            }
            attempted=true;
            if (!set(true) || !ready()) { restore("ON unconfirmed or interrupted"); return; }
            worker.postDelayed(()->{
                if (!attempted) return;
                LsrCheck after=check();
                if (!ready() || !after.on()) { restore("Activation unverified"); return; }
                ui.post(()->{ if (!closed && !cancelled && running)
                    message.setText(after.describe()+"\nTrial active · automatic restore after 10s"); });
            },600);
        })) finish("Worker unavailable");
    }
    private void cancel() {
        cancelled=true;
        if (!closed) message.setText("Stopping…");
        worker.postAtFrontOfQueue(()->{
            if (attempted) restore("Stopped");
            else if (closed && owner==this) owner=null;
        });
    }
    private void restore(String reason) {
        if (!attempted) return;
        attempted=false;
        worker.removeCallbacks(end);
        set(false);
        LsrCheck result=check();
        if (result.off()) prefs.edit().remove("pending").commit();
        finish(reason+" · "+(result.off()?"OFF confirmed":"OFF NOT confirmed · reopen LSR to check")+"\n"+result.describe());
    }
    private void finish(String text) {
        ui.post(()->{
            running=false;
            if (closed) { if (owner==this) owner=null; return; }
            message.setText(text); stop.setText("Close"); stop.requestFocus();
        });
    }
    static void sleep() {
        LsrPanel panel=owner;
        if (panel!=null) {
            panel.cancelled=true;
            panel.ui.post(()->panel.dialog.dismiss());
        }
    }
}
