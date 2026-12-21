package com.jmgo.setting.mqtt;

import android.view.*;
import android.widget.*;
import java.util.*;

public final class Menu112 {
    public static void projection(View v){layout(v,0);}
    public static void picture(View v){layout(v,1);}
    public static void audio(View v){layout(v,2);}
    public static void system(View v){layout(v,3);}
    public static void stock(LinearLayout body,ArrayList<Button> controls){
        final String plus="com.jmgo.setting.plus.Plus";
        Button b=new Button(body.getContext());
        b.setAllCaps(false); b.setTextSize(15);
        Runnable refresh=()->{
            try{b.setText("Stock layout    "+(Boolean.TRUE.equals(Rf.scall(plus,"isStockLayout"))?"On":"Off"));}
            catch(Exception e){b.setText("Stock layout unavailable");}
        };
        b.setOnClickListener(v->{
            try{Rf.scall(plus,"setStockLayout",v.getContext(),!Boolean.TRUE.equals(Rf.scall(plus,"isStockLayout")));refresh.run();}
            catch(Exception e){Toast.makeText(v.getContext(),"Layout unchanged",Toast.LENGTH_SHORT).show();}
        });
            Skin.button(b);refresh.run();controls.add(b);body.addView(b,new LinearLayout.LayoutParams(-1,-2));
    }
    private static String title(View v) {
        try {return String.valueOf(Rf.call(v,"getMTitleString")).trim().toLowerCase(Locale.ROOT);}
        catch(Exception e){return "";}
    }
    private static String callback(View v){
        try{return Rf.call(v,"getClickAction").getClass().getName();}
        catch(Exception e){return "";}
    }
    private static final Set<String> AUTO=new HashSet<>(Arrays.asList(
        "ai position","ai alignment","auto alignment","screen alignment","smart screen alignment",
        "automatic screen alignment","auto screen alignment","picture assistant","auto keystone",
        "automatic keystone correction","auto keystone correction","ai picture memory","picture memory",
        "reset picture","obstacle avoidance","auto obstacle avoidance","auto fit","auto screen fit",
        "low-loss picture","gimbal calibration","automatic adjustment","auto positioning","auto adjust","auto correction","intelligent alignment"));
    private static final WeakHashMap<View,Boolean> tiles=new WeakHashMap<>();
    public static void tile(View view,Enum<?> action){
        tiles.put(view,action!=null&&action.name().matches("TRA_AUTO|ALIGN|PIC_MEMORY|LOC_AUTO|AI_ALIGN|DEWARP_AUTO"));
    }
    private static View allowed;
    public static boolean guard(View row){
        if(row==allowed)return false;
        String t=title(row);
        if(!Boolean.TRUE.equals(tiles.get(row))&&!AUTO.contains(t)&&!callback(row).matches(".*ProjectionPage24[$]onViewCreated[$](1|2|3|10|11|12|13|14|15)"))return false;
        try{
            Management m=new Management(row);
            m.text("Allow automatic positioning?",22,0xffffffff);
            m.text("This feature can change picture geometry or move the gimbal or lens. Check clearance before continuing.",17,0xffc7dae7);
            Button cancel=m.button("Cancel",m.dialog::dismiss);
            m.button("Continue",()->m.leave(()->{
                if(!row.isShown()||!row.isAttachedToWindow()||!row.isEnabled())return;
                allowed=row;
                try{row.performClick();}finally{allowed=null;}
            }));
            m.open(cancel);
        }catch(RuntimeException e){Toast.makeText(row.getContext(),"Action cancelled",Toast.LENGTH_SHORT).show();}
        return true;
    }
    public static void layout(View root,int page){
        if(!(root instanceof LinearLayout))return;
        LinearLayout l=(LinearLayout)root;
        List<View> ai=new ArrayList<>(),lower=new ArrayList<>();
        View aperture=null,brightness=null;
        for(int i=0;i<l.getChildCount();i++){
            View v=l.getChildAt(i);
            String tag=String.valueOf(v.getTag()),name=title(v);
            if(page==0&&(name.equals("ai position")||name.equals("low-loss picture")||
                tag.equals("settings_plus_laser_idle")||callback(v).matches(".*ProjectionPage24[$]onViewCreated[$][13]")))lower.add(v);
            if(page==1){
                if(name.equals("aperture"))aperture=v;
                if(name.equals("brightness"))brightness=v;
            }
            if(page==2&&(tag.startsWith("settings_plus_ai_")||name.startsWith("ai ")))ai.add(v);
            if(page==3&&tag.equals("settingsplus_3830_diagnostics"))v.setVisibility(View.GONE);
            if(page==4&&i==0&&l.getChildCount()>1)v.setLayoutParams(new LinearLayout.LayoutParams(-1,0,1));
        }
        for(View v:lower)l.bringChildToFront(v);
        if(aperture!=null&&brightness!=null){
            l.removeView(brightness);l.addView(brightness,l.indexOfChild(aperture)+1);
        }
        if(!ai.isEmpty()){
            Button b=new Button(root.getContext());
            b.setAllCaps(false); b.setText("AI sound   ›");b.setGravity(Gravity.START|Gravity.CENTER_VERTICAL);
            b.setPadding(32,12,24,12);b.setTextSize(17);b.setTextColor(0xffffffff);b.setBackgroundColor(0xff20364b);
            Skin.button(b);
            l.addView(b,l.indexOfChild(ai.get(0)),new LinearLayout.LayoutParams(-1,-2));
            for(View v:ai)v.setVisibility(View.GONE);
            b.setOnClickListener(v->{
                boolean open=!v.isSelected();v.setSelected(open);b.setText(open?"AI sound   ⌄":"AI sound   ›");
                for(View item:ai)item.setVisibility(open?View.VISIBLE:View.GONE);
            });
        }
    }
}
