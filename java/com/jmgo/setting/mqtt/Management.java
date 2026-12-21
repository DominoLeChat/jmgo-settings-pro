package com.jmgo.setting.mqtt;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.os.*;
import android.view.*;
import android.widget.*;
import java.lang.ref.WeakReference;
import java.util.concurrent.*;
import com.jmgo.setting.diagnostics.Dlp;
import com.jmgo.setting.update.Updates;

public final class Management {
    public static void sleep() { LocalServer.stop(); Hcfr.stop(); }
    public static void resume(Context c){
        Context app=c.getApplicationContext();
        new Handler(Looper.getMainLooper()).postDelayed(()->LocalServer.resume(app),3500);
    }
    static Dialog attached(View anchor) {
        Dialog d=new Dialog(anchor.getContext(),android.R.style.Theme_Material_NoActionBar);
        Window w=d.getWindow();
        WindowManager.LayoutParams p=w.getAttributes();
        p.type=WindowManager.LayoutParams.TYPE_APPLICATION_ATTACHED_DIALOG;
        p.token=anchor.getWindowToken();
        w.setAttributes(p);
        w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        w.setGravity(Gravity.CENTER);
        View.OnAttachStateChangeListener callback=new View.OnAttachStateChangeListener(){
            public void onViewAttachedToWindow(View v) {}
            public void onViewDetachedFromWindow(View v) { d.dismiss(); }
        };
        anchor.addOnAttachStateChangeListener(callback);
        d.setOnDismissListener(x->anchor.removeOnAttachStateChangeListener(callback));
        return d;
    }

    private final View anchor;
    private final Context ctx;
    final Dialog dialog;
    private final LinearLayout list;
    private TextView status;
    Management(View v) {
        anchor=v; ctx=v.getContext(); dialog=attached(v);
        ScrollView scroll=new ScrollView(ctx);
        scroll.setBackgroundColor(0xf52c263b);
        scroll.setScrollbarFadingEnabled(false);
        list=new LinearLayout(ctx);
        list.setOrientation(LinearLayout.VERTICAL);
        list.setPadding(dp(22),dp(12),dp(22),dp(16));
        scroll.addView(list,new ScrollView.LayoutParams(-1,-2));
        dialog.setContentView(scroll);
    }
    private int dp(int v) {return Math.round(v*ctx.getResources().getDisplayMetrics().density);}
    TextView text(String s,int size,int color) {
        TextView t=new TextView(ctx);
        t.setText(s); t.setTextSize(size); t.setTextColor(color); t.setPadding(0,dp(5),0,dp(5));
        list.addView(t,new LinearLayout.LayoutParams(-1,-2));
        return t;
    }
    Button button(String name,Runnable action) {
        Button b=new Button(ctx);
        b.setAllCaps(false); b.setTextSize(16); b.setText(name);
        b.setGravity(Gravity.CENTER_VERTICAL|Gravity.START);
        b.setPadding(dp(16),dp(5),dp(10),dp(5));
        b.setMinHeight(dp(43));
        b.setBackgroundColor(0xff20364b); b.setTextColor(Color.WHITE);
        Skin.button(b);
        b.setOnClickListener(v->action.run());
        LinearLayout.LayoutParams p=new LinearLayout.LayoutParams(-1,-2);
        p.topMargin=dp(5);list.addView(b,p);
        return b;
    }
    void open(Button first) {
        dialog.show();
        android.util.DisplayMetrics m=ctx.getResources().getDisplayMetrics();
        dialog.getWindow().setLayout(Math.min(dp(660),m.widthPixels*9/10),m.heightPixels*9/10);
        first.requestFocus();
    }
    void health() {
        text("Projector health",22,Color.WHITE);
        status=text("Reading…",16,0xffcfe9f5);
        Button close=button("Close",dialog::dismiss);
        Button refresh=button("Refresh",()->{});
        refresh.setOnClickListener(v->sample(refresh));
        open(close); PhoneMenu.track(dialog); sample(refresh);
    }
    private void sample(Button refresh) {
        refresh.setEnabled(false);
        new Thread(()->{
            Sources source=new Sources(ctx.getApplicationContext(),MqttService.get(ctx));
            long stamp=source.monitor().optLong("ts",0);
            StringBuilder report=new StringBuilder("15 min sampling · "+(stamp>0?Math.max(0,System.currentTimeMillis()/1000-stamp)+" s ago":"No data")+"\n");
            for(Ent e:Ent.ALL) if (e.group.equals("health")) {
                String value=null;
                try {value=source.read(e);} catch(Exception ignored){}
                report.append("\n").append(e.name).append("    ").append(value==null?"—":value);
                if (value!=null && e.unit!=null) report.append(" ").append(e.unit);
            }
            status.post(()->{if (dialog.isShowing()) {
                status.setText(report.toString());
                refresh.postDelayed(()->refresh.setEnabled(true),10000);
            }});
        },"JMGO-Health").start();
    }
    private static boolean considered;
    public static void ready(Context context){
        resume(context);
        if(considered)return;
        Context c=context.getApplicationContext();
        try{
            android.content.SharedPreferences prefs=c.createDeviceProtectedStorageContext().getSharedPreferences("region_guard",0);
            String key="region_guard_enabled";
            if(!prefs.getBoolean(key,true)){considered=true;return;}
            android.net.ConnectivityManager cm=(android.net.ConnectivityManager)c.getSystemService(Context.CONNECTIVITY_SERVICE);
            android.net.NetworkCapabilities caps=cm.getNetworkCapabilities(cm.getActiveNetwork());
            if(caps!=null&&caps.hasTransport(android.net.NetworkCapabilities.TRANSPORT_VPN))return;
            if(prefs.getBoolean("asked_3881",false)&&android.net.VpnService.prepare(c)!=null)return;
            considered=true;
            c.startActivity(new android.content.Intent().setClassName(c,"com.jmgo.setting.recovery.RegionGuardConsentActivity")
                    .addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK));
            prefs.edit().putBoolean("asked_3881",true).apply();
        }catch(RuntimeException ignored){}
    }
}
