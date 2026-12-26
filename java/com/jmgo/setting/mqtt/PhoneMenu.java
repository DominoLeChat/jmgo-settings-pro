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
    private static final Object TURN=new Object();
    static final String CLOSED="Open All Settings or close any Android dialog",COVERED="Finish on the projector";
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
            if(open(d)&&d.getWindow().getDecorView().hasWindowFocus())
                return d.getWindow().getDecorView();
        }
        return null;
    }
    /** The two main windows stay visible for the length of their closing animation. */
    private static boolean open(Dialog d){
        if(d==null||!d.isShowing()||d.getWindow()==null)return false;
        if(d.getClass().getName().startsWith("com.jmgo.setting."))
            try{return !Boolean.TRUE.equals(Rf.call(d,"getInDismissPeriod"));}
            catch(Exception ignored){}
        return true;
    }
    private static boolean anyShowing(){
        for(WeakReference<Dialog> ref:windows){Dialog d=ref.get();if(d!=null&&d.isShowing())return true;}
        return false;
    }
    private static String title(View v){
        if(v instanceof android.widget.Button)return String.valueOf(((android.widget.Button)v).getText());
        if(section(v))
            try{Object s=Rf.call(v,"getTitle");return s==null?"":s.toString().trim();}
            catch(Exception e){return "";}
        if(!v.getClass().getName().equals("com.jmgo.setting.widget.ConfigItem"))return "";
        try{Object s=Rf.call(v,"getMTitleString");return s==null?"":s.toString().trim();}
        catch(Exception e){return "";}
    }
    /** One entry of the column on the left of the main menu. The column holds the focus, never the entry. */
    private static boolean section(View v){return v.getClass().getName().equals("com.jmgo.setting.widget.NavItem");}
    private static boolean local(String s){
        return s.toLowerCase(Locale.ROOT).matches(".*(pairing code|forget devices|picture and white point|dynamic iris|current app|stay on in standby|web control|read only|forget paired|file manager|mqtt|password|credential|region guard|reset|factory|adb |uninstall|update|power off|lsr|speckle|hcfr|clear all app caches|clear data|manage storage|clear data|clear cache).*");
    }
    private static boolean scan(View v,boolean scrolls,List<View> out){
        if(!v.isShown())return true;
        String t=title(v);
        if(t.equals("Pairing code")||t.equals("Forget paired devices"))return false;
        boolean visible=v.getGlobalVisibleRect(new Rect());
        // Taking the focus scrolls to a row, so a row below the edge of a list counts too.
        if(!t.isEmpty()&&v.isEnabled()&&(visible||scrolls)&&(section(v)||v.hasFocusable()))out.add(v);
        if(v instanceof ViewGroup){
            ViewGroup g=(ViewGroup)v;
            scrolls=visible?scrolls||v.canScrollVertically(1)||v.canScrollVertically(-1):scrolls;
            for(int i=0;i<g.getChildCount();i++)if(!scan(g.getChildAt(i),scrolls,out))return false;
        }
        return true;
    }
    private static JSONObject result(String s)throws JSONException{return new JSONObject().put("result",s);}

    private static JSONObject view()throws Exception{
        View root=top();
        if(root==null){
            for(WeakReference<Dialog> ref:windows)if(open(ref.get()))return result(COVERED);
            return result(CLOSED);
        }
        List<View> list=new ArrayList<>();
        if(!scan(root,false,list))return result("Use Back to leave pairing settings");
        JSONArray options=new JSONArray();
        // Older numbers stay valid: a second tap can be on its way while the list is read again.
        rows.values().removeIf(ref->ref.get()==null);
        for(View item:list){
            String t=title(item);
            if(local(t)||t.length()>80)continue;
            int id=0;
            for(Map.Entry<Integer,WeakReference<View>> e:rows.entrySet())if(e.getValue().get()==item)id=e.getKey();
            if(id==0)rows.put(id=++serial,new WeakReference<>(item));
            boolean here=item.hasFocus();
            if(section(item)&&item.getParent() instanceof View&&((View)item.getParent()).isFocused())
                here=Boolean.TRUE.equals(Rf.call(item,"getSelectedState"));
            options.put(new JSONObject().put("id","row_"+id).put("name",t).put("focus",here));
        }
        return result("ok").put("rows",options);
    }

    /** @return "ok", "again" when OK must follow once the section is selected, or the reason why nothing was sent. */
    private static String press(String op,BooleanSupplier live)throws Exception{
        if(!live.getAsBoolean())return "expired";
        View root=top();
        if(root==null)return view().getString("result");
        List<View> list=new ArrayList<>();
        if(!scan(root,false,list)&&!op.equals("back"))return "Use Back to leave pairing settings";
        View target=root.findFocus();
        if(op.startsWith("row_")){
            WeakReference<View> ref=rows.get(Integer.parseInt(op.substring(4)));
            View item=ref==null?null:ref.get();
            if(item==null||!list.contains(item)||local(title(item)))return "Refresh the menu";
            if(section(item))return item.performClick()?"again":"Refresh the menu";
            if(!item.requestFocusFromTouch()||!item.hasFocus())return "Refresh the menu";
            target=item;op="ok";
        }
        int key=op.equals("up")?KeyEvent.KEYCODE_DPAD_UP:op.equals("down")?KeyEvent.KEYCODE_DPAD_DOWN:
                op.equals("left")?KeyEvent.KEYCODE_DPAD_LEFT:op.equals("right")?KeyEvent.KEYCODE_DPAD_RIGHT:
                op.equals("ok")?KeyEvent.KEYCODE_DPAD_CENTER:KeyEvent.KEYCODE_BACK;
        if(key>=KeyEvent.KEYCODE_DPAD_LEFT){
            for(View v=target;v!=null;v=v.getParent() instanceof View?(View)v.getParent():null)
                if(local(title(v))||v instanceof android.widget.EditText)return "Confirm locally for this setting";
        }
        send(root,key);
        return "ok";
    }
    /**
     * Takes the same road as a key from an on-screen keyboard, through the whole window. With View.dispatchKeyEvent
     * alone, only a scrolling list moves the focus: elsewhere the window does it, after the views have declined the key.
     */
    static void send(View root,int key){
        android.view.inputmethod.BaseInputConnection keys=new android.view.inputmethod.BaseInputConnection(root,false);
        long t=SystemClock.uptimeMillis();
        for(int action=KeyEvent.ACTION_DOWN;action<=KeyEvent.ACTION_UP;action++)
            keys.sendKeyEvent(new KeyEvent(t,t+action,action,key,0,0,KeyCharacterMap.VIRTUAL_KEYBOARD,0,0,InputDevice.SOURCE_DPAD));
    }

    private static <T> T main(Callable<T> work)throws Exception{
        FutureTask<T> job=new FutureTask<>(work);
        ui.post(job);
        try{return job.get(3,TimeUnit.SECONDS);}finally{job.cancel(false);}
    }
    /** The page once it has stopped changing. Opening waits for a window, the rest only for its animation. */
    private static JSONObject settled(long first,long limit,boolean opening)throws Exception{
        long end=SystemClock.elapsedRealtime()+limit;
        Thread.sleep(first);
        String last=null;
        for(int same=0;;){
            JSONObject now=main(PhoneMenu::view);
            String text=now.toString();
            same=text.equals(last)?same+1:0;
            last=text;
            boolean ok=now.getString("result").equals("ok");
            // The focus leaves one window a moment before the next one has it.
            int enough=!ok?4:1;
            boolean ready=!opening||ok&&now.getJSONArray("rows").length()>0;
            if(ready&&same>=enough||SystemClock.elapsedRealtime()>=end)return now;
            Thread.sleep(70);
        }
    }
    private static void start(Context c,String op){
        String page="SETTINGS";
        switch(op){
            case "open_picture": page="VIDEO_SETTINGS"; break;
            case "open_system": page="SYSTEM_SETTING"; break;
            case "open_network": page="WIRELESS_SETTINGS"; break;
            case "open_inputs": page="SIGNAL_SOURCE"; break;
            case "open_sound": page="SOUND_SETTINGS"; break;
            case "open_bluetooth": page="BLUETOOTH_SETTINGS"; break;
        }
        c.startActivity(new Intent("android.settings."+page).setClassName(c,"com.jmgo.setting.MainActivityTest")
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_CLEAR_TOP));
    }
    /** Sends one key and answers with the page that follows, so that a tap costs a single request. */
    static String use(Context c,String op,BooleanSupplier live)throws Exception{
        if(!op.matches("view|back|left|right|up|down|ok|open(_[a-z]{1,12})?|row_[0-9]{1,8}"))return result("invalid").toString();
        synchronized(TURN){
            try{
                if(op.equals("view"))return settled(0,600,false).toString();
                if(op.startsWith("open")){
                    boolean shown=main(()->top()!=null);
                    if(shown&&op.equals("open"))return settled(0,600,false).toString();
                    if(shown){
                        main(()->{close();return null;});
                        for(int i=0;i<20&&main(PhoneMenu::anyShowing);i++)Thread.sleep(80);
                    }
                    if(!live.getAsBoolean())return result("expired").toString();
                    main(()->{start(c,op);return null;});
                    return settled(300,6000,true).toString();
                }
                String sent=main(()->press(op,live));
                if(sent.equals("again")){
                    Thread.sleep(150);
                    sent=main(()->press("ok",live));
                }
                if(!sent.equals("ok"))return result(sent).toString();
                boolean arrow=op.equals("up")||op.equals("down");
                return settled(arrow?40:200,arrow?500:1500,false).toString();
            }catch(TimeoutException e){return result("busy").toString();}
        }
    }
}
