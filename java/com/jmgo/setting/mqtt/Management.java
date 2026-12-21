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
    public static void sleep() { LocalServer.stop(); }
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
        scroll.setBackgroundColor(0xff101e2b);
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
        b.setOnFocusChangeListener((v,f)->{b.setBackgroundColor(f?0xff94ecd8:0xff20364b); b.setTextColor(f?0xff10212d:Color.WHITE);});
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
    void leave(Runnable r) {dialog.dismiss();anchor.post(r);}
    public static void show(View v,Object mqtt) {
        try {
            Management p=new Management(v);
            p.text("Management",23,Color.WHITE);
            p.text("CONNECTIONS",14,0xff94ecd8);
            Button first=p.button("MQTT & Home Assistant   ·   "+MqttService.get(p.ctx).statusText(),()->p.leave(()->{
                try { Rf.call(mqtt,"invoke",v); }
                catch(Exception x){Toast.makeText(p.ctx,"MQTT page unavailable",Toast.LENGTH_SHORT).show();}
            }));
            p.button("Local web control",()->p.leave(()->new Management(v).web()));
            p.text("DEVICE",14,0xff94ecd8);
            p.button("Projector health",()->p.leave(()->new Management(v).health()));
            p.button("DLP diagnostics",()->p.leave(()->Dlp.show(v)));
            p.button("Installed apps",()->new Management(v).apps(false));
            p.button("Close",p.dialog::dismiss);
            p.open(first);
        } catch(RuntimeException e){Toast.makeText(v.getContext(),"Management unavailable",Toast.LENGTH_SHORT).show();}
    }
    private void web() {
        text("Local web control",22,Color.WHITE);
        status=text(LocalServer.status(),15,0xff94ecd8);
        status.setTypeface(android.graphics.Typeface.MONOSPACE);
        text("Choose Start, then open the displayed address on your phone. Use a trusted LAN only. HTTP is unencrypted. Each mode pairs separately for 30 days.",14,0xffc7dae7);
        Button start=button("Start read only",()->LocalServer.start(ctx,false,false,false));
        button("Start controls without iris",()->LocalServer.start(ctx,true,false,false));
        button("Start full control",()->LocalServer.start(ctx,true,true,false));
        button("Start file transfer + read only",()->LocalServer.start(ctx,false,false,true));
        button("Stop session",LocalServer::stop);
        button("Stop and forget all devices",()->{LocalServer.stop();Pairing.revoke(ctx);});
        button("Close panel",dialog::dismiss);
        open(start);
        status.post(new Runnable(){public void run(){
            if (!dialog.isShowing()) return;
            String value=LocalServer.status();
            if (!value.contentEquals(status.getText())) status.setText(value);
            status.postDelayed(this,800);
        }});
    }
    private void health() {
        text("Projector health",22,Color.WHITE);
        status=text("Reading…",16,0xffcfe9f5);
        Button close=button("Close",dialog::dismiss);
        Button refresh=button("Refresh",()->{});
        refresh.setOnClickListener(v->sample(refresh));
        open(close); sample(refresh);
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
    private void apps(boolean all) {
        text(all?"All apps":"Installed apps",23,Color.WHITE);
        Button filter=button(all?"Show downloaded apps":"Include system apps",()->leave(()->new Management(anchor).apps(!all)));
        button("Android app settings",()->launch(new android.content.Intent(android.provider.Settings.ACTION_MANAGE_APPLICATIONS_SETTINGS)));
        TextView progress=text("Loading apps…",14,0xff94ecd8);
        open(filter);
        new Thread(()->{
            android.content.pm.PackageManager pm=ctx.getPackageManager();
            java.util.TreeMap<String,android.content.pm.ApplicationInfo> entries=new java.util.TreeMap<>(String.CASE_INSENSITIVE_ORDER);
            try {
                for(android.content.pm.ApplicationInfo a:pm.getInstalledApplications(0)){
                    if(!all&&(a.flags&android.content.pm.ApplicationInfo.FLAG_SYSTEM)!=0)continue;
                    entries.put(a.loadLabel(pm)+"  ·  "+a.packageName,a);
                }
            }catch(RuntimeException ignored){}
            progress.post(()->{
                if(!dialog.isShowing())return;
                progress.setText(entries.size()+" apps visible");
                for(String label:entries.keySet()){
                    android.content.pm.ApplicationInfo a=entries.get(label);
                    button(label,()->new Management(anchor).details(a));
                }
            });
        },"JMGO-Apps").start();
    }
    private void details(android.content.pm.ApplicationInfo a){
        String name=a.packageName;
        android.net.Uri uri=android.net.Uri.fromParts("package",name,null);
        text(a.loadLabel(ctx.getPackageManager()).toString(),22,Color.WHITE);
        text(name+(a.enabled?"":" · Disabled"),15,0xff94ecd8);
        text("Use Android app info to manage permissions, clear data or cache, or force stop. Options depend on the firmware.",15,0xffc7dae7);
        Button first=button("Permissions, storage & app info",()->launch(new android.content.Intent(android.provider.Settings.ACTION_APPLICATION_DETAILS_SETTINGS,uri)));
        android.content.Intent lean=ctx.getPackageManager().getLeanbackLaunchIntentForPackage(name);
        android.content.Intent app=lean!=null?lean:ctx.getPackageManager().getLaunchIntentForPackage(name);
        if(app!=null)button("Open",()->launch(app));
        if((a.flags&android.content.pm.ApplicationInfo.FLAG_SYSTEM)==0)button("Uninstall…",()->launch(new android.content.Intent(android.content.Intent.ACTION_DELETE,uri)));
        button("Back",dialog::dismiss);
        open(first);
    }
    private void launch(android.content.Intent intent){
        try{
            ctx.startActivity(intent.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK));
            dialog.dismiss();
        }catch(RuntimeException e){Toast.makeText(ctx,"Android has no available handler for this action",Toast.LENGTH_LONG).show();}
    }
    private static boolean considered;
    public static void ready(Context context){
        if(considered)return;
        Context c=context.getApplicationContext();
        try{
            android.content.SharedPreferences prefs=c.createDeviceProtectedStorageContext().getSharedPreferences("region_guard",0);
            String key="region_guard_enabled";
            if(!prefs.getBoolean(key,true)){considered=true;return;}
            android.net.ConnectivityManager cm=(android.net.ConnectivityManager)c.getSystemService(Context.CONNECTIVITY_SERVICE);
            android.net.NetworkCapabilities caps=cm.getNetworkCapabilities(cm.getActiveNetwork());
            if(caps!=null&&caps.hasTransport(android.net.NetworkCapabilities.TRANSPORT_VPN))return;
            if(prefs.getBoolean("asked_3877",false)&&android.net.VpnService.prepare(c)!=null)return;
            considered=true;
            c.startActivity(new android.content.Intent().setClassName(c,"com.jmgo.setting.recovery.RegionGuardConsentActivity")
                    .addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK));
            prefs.edit().putBoolean("asked_3877",true).apply();
        }catch(RuntimeException ignored){}
    }
}
