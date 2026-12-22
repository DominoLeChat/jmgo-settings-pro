package com.jmgo.setting.mqtt;

import android.app.Dialog;
import android.content.*;
import android.graphics.Rect;
import android.os.*;
import android.view.*;
import java.util.*;
import java.util.concurrent.*;
import java.lang.ref.WeakReference;
import java.util.function.BooleanSupplier;
import org.json.*;

/** Send keys only to a foreground Setting Pro window, never to Android or another app. */
public final class PhoneMenu {
    private static final Handler ui=new Handler(Looper.getMainLooper());
    private static final List<WeakReference<Dialog>> windows=new ArrayList<>();
    private static final Map<Integer,WeakReference<View>> rows=new HashMap<>();
    private static int serial;
    private static volatile long next;
    public static void track(Dialog d){
        windows.removeIf(ref->ref.get()==null||ref.get()==d);
        windows.add(new WeakReference<>(d));
    }
    /** Close every tracked window, newest first, so an Android screen opened from the menu is not covered by it. */
    public static void close(){
        for(int i=windows.size()-1;i>=0;i--){
            Dialog d=windows.get(i).get();
            if(d==null||!d.isShowing())continue;
            // The Home key sets this reason too: the next opening starts from the first page.
            if(d.getClass().getName().equals("com.jmgo.setting.LifecycleDialog"))
                try{Rf.call(d,"setDismissReason","backkey");}
                catch(Exception e){android.util.Log.w("SettingPro","Dismiss reason",e);}
            d.dismiss();
        }
    }
    static Window owner(View v){
        for(WeakReference<Dialog> ref:windows){
            Dialog d=ref.get();
            if(d!=null&&d.getWindow()!=null&&d.getWindow().peekDecorView()==v.getRootView())
                return d.getWindow();
        }
        return null;
    }
    private static View top(){
        for(int i=windows.size()-1;i>=0;i--){
            Dialog d=windows.get(i).get();
            if(d!=null&&d.isShowing()&&d.getWindow().getDecorView().hasWindowFocus())
                return d.getWindow().getDecorView();
        }
        return null;
    }
    private static String title(View v){
        if(v instanceof android.widget.Button)return String.valueOf(((android.widget.Button)v).getText());
        if(!v.getClass().getName().equals("com.jmgo.setting.widget.ConfigItem"))return "";
        try{Object s=Rf.call(v,"getMTitleString");return s==null?"":s.toString().trim();}
        catch(Exception e){return "";}
    }
    private static boolean local(String s){
        return s.toLowerCase(Locale.ROOT).matches(".*(pairing code|forget devices|picture and white point|dynamic iris|current app|stay on in standby|web control|read only|forget paired|file manager|mqtt|password|credential|region guard|reset|factory|adb |uninstall|update|power off|lsr|speckle|hcfr|clear all app caches|clear data|manage storage|clear data|clear cache).*");
    }
    private static boolean scan(View v,List<View> out){
        if(!v.isShown())return true;
        String t=title(v);
        if(t.equals("Pairing code")||t.equals("Forget paired devices"))return false;
        if(!t.isEmpty()&&v.isEnabled()&&v.getGlobalVisibleRect(new Rect()))out.add(v);
        if(v instanceof ViewGroup){
            ViewGroup g=(ViewGroup)v;
            for(int i=0;i<g.getChildCount();i++)if(!scan(g.getChildAt(i),out))return false;
        }
        return true;
    }
    private static String run(Context c,String op,BooleanSupplier live)throws Exception{
        JSONObject result=new JSONObject().put("result","ok");
        if(!live.getAsBoolean())return result.put("result","expired").toString();
        View root=top();
        if(root==null){
            if(op.equals("open")||op.startsWith("open_")){
                String page="SYSTEM_SETTING";
                switch(op){
                    case "open_picture": page="VIDEO_SETTINGS"; break;
                    case "open_system": page="SYSTEM_SETTING"; break;
                    case "open_network": page="WIRELESS_SETTINGS"; break;
                    case "open_inputs": page="SIGNAL_SOURCE"; break;
                    case "open_sound": page="SOUND_SETTINGS"; break;
                    case "open_bluetooth": page="BLUETOOTH_SETTINGS"; break;
                }
                c.startActivity(new Intent("android.settings."+page)
                    .setClassName(c,"com.jmgo.setting.MainActivityTest").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
                return result.toString();
            }
            return result.put("result","Open All Settings or close any Android dialog").toString();
        }
        List<View> list=new ArrayList<>();
        boolean normal=scan(root,list);
        if(!normal&&!op.equals("back"))return result.put("result","Use Back to leave pairing settings").toString();
        if(op.equals("view")||op.startsWith("open")){
            JSONArray options=new JSONArray();
            rows.clear();
            for(View item:list){
                String t=title(item);
                if(local(t)||t.length()>80)continue;
                rows.put(++serial,new WeakReference<>(item));
                options.put(new JSONObject().put("id","row_"+serial).put("name",t).put("focus",item.hasFocus()));
            }
            return result.put("rows",options).toString();
        }
        View target=root.findFocus();
        if(op.matches("row_[0-9]{1,9}")){
            WeakReference<View> ref=rows.get(Integer.parseInt(op.substring(4)));
            View item=ref==null?null:ref.get();
            if(!list.contains(item)||local(title(item))||!item.requestFocus()||!item.hasFocus())
                return result.put("result","Refresh the menu").toString();
            target=item;op="ok";
        }
        int key=op.equals("up")?19:op.equals("down")?20:op.equals("left")?21:
                op.equals("right")?22:op.equals("ok")?23:op.equals("back")?4:0;
        if(key==0)return result.put("result","invalid").toString();
        if(key>=21){
            for(View v=target;v!=null;v=v.getParent() instanceof View?(View)v.getParent():null)
                if(local(title(v))||v instanceof android.widget.EditText)
                    return result.put("result","Confirm locally for this setting").toString();
        }
        if(!live.getAsBoolean()||root!=top())return result.put("result","expired").toString();
        long t=SystemClock.uptimeMillis();
        root.dispatchKeyEvent(new KeyEvent(t,t,0,key,0));
        root.dispatchKeyEvent(new KeyEvent(t,t+1,1,key,0));
        rows.clear();
        return result.toString();
    }
    static String use(Context c,String op,BooleanSupplier live)throws Exception{
        long t=SystemClock.elapsedRealtime();
        if(!op.equals("view")){
            if(t<next)return "{\"result\":\"busy\"}";
            next=t+200;
        }
        FutureTask<String> job=new FutureTask<>(()->run(c,op,live));
        ui.post(job);
        try{return job.get(2,TimeUnit.SECONDS);}finally{job.cancel(false);}
    }
}
