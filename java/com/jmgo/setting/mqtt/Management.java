package com.jmgo.setting.mqtt;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.os.*;
import android.view.*;

public final class Management {
    public static void sleep() { LocalServer.stop(); Hcfr.stop(); }
    public static void resume(Context c){
        Context app=c.getApplicationContext();
        new Handler(Looper.getMainLooper()).postDelayed(()->LocalServer.resume(app),3500);
    }
    static Dialog attached(View anchor) {return attached(anchor,android.R.style.Theme_Material_NoActionBar,null);}
    static Dialog attached(View anchor,int theme,Runnable closed) {
        Dialog d=new Dialog(anchor.getContext(),theme);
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
        d.setOnDismissListener(x->{
            anchor.removeOnAttachStateChangeListener(callback);
            if(closed!=null)closed.run();
        });
        return d;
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
            if(prefs.getBoolean("asked_3888",false)&&android.net.VpnService.prepare(c)!=null)return;
            considered=true;
            c.startActivity(new android.content.Intent().setClassName(c,"com.jmgo.setting.recovery.RegionGuardConsentActivity")
                    .addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK));
            prefs.edit().putBoolean("asked_3888",true).apply();
        }catch(RuntimeException ignored){}
    }
}
