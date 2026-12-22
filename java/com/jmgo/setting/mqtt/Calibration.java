package com.jmgo.setting.mqtt;

import android.app.Dialog;
import android.graphics.*;
import android.view.*;
import android.widget.Toast;

/** Unmanaged Android RGB patterns, not an HDR or HDMI range reference. */
public final class Calibration extends View {
    private final Paint p=new Paint();
    private int step,index,choice;
    private boolean busy,options,source,labels=true,closed;
    private String reading,message="",profile;
    private final java.util.Map<String,String> original=new java.util.HashMap<>();
    private final java.util.Map<String,String> edits=new java.util.HashMap<>();
    private final java.util.Map<String,String> readings=new java.util.LinkedHashMap<>();
    private Dialog dialog;
    private View menu;
    private float oldAlpha;
    private Window parentWindow;
    private boolean restoreDim;
    private final Runnable timeout=()->dialog.dismiss();
    private VisualGuide page(){return VisualGuide.steps[step];}
    private void enter(int n){
        step=n;index=page().chart;options=false;labels=true;
        source=index==16;
        reading=null;message="";
        if(page().key!=null)adjust(0,false);
        invalidate();
    }
    private String contextId(Sources src)throws Exception{
        String input=src.read(Ent.find("input")),mode=src.read(Ent.find("picture_mode"));
        String gaming=src.read(Ent.find("gaming_mode"));
        if(input==null||mode==null||gaming==null)throw new IllegalStateException();
        int dbl=android.provider.Settings.System.getInt(getContext().getContentResolver(),"dynamic_black_enabled",-1);
        return input+"/"+mode+"/"+gaming+"/"+src.read(Ent.find("hdr_detected"))+"/"+dbl;
    }
    private void adjust(int direction,boolean reset){
        if(busy||page().key==null)return;
        Ent item=Ent.find(page().key);
        String expected=reading,initial=original.get(item.key);
        String alternate=VisualGuide.compare(initial,edits.get(item.key),expected);
        boolean write=reset||direction!=0;
        busy=true;message="Reading…";invalidate();
        new Thread(()->{
            String value=null,note="",id=null,applied=null;
            try{
                android.content.Context ctx=getContext().getApplicationContext();
                Sources src=new Sources(ctx,MqttService.get(ctx));
                id=contextId(src);
                value=Controls.normalize(item,src.read(item));
                if(profile!=null&&!profile.equals(id)){note="Source changed · reopen guide";value=null;}
                else if(value==null)note="Unavailable · skip";
                else if(write&&isAttachedToWindow()){
                    String target=reset?alternate:VisualGuide.target(item,value,direction);
                    if(!value.equals(expected))note="Changed externally · check";
                    else if(target==null)note="Limit";
                    else if(Cmds.gamingBusy())note="Gaming mode busy";
                    else if(!target.equals(value)){
                        String reply=Cmds.exec(ctx,item,target);
                        if("ok".equals(reply)){
                            MqttService.get(ctx).changed(item.key);
                            Thread.sleep(180);
                            value=Controls.normalize(item,src.read(item));
                            if(target.equals(value)){
                                applied=target;
                                note=reset?(value.equals(initial)?"Before active":"After active"):"Read back";
                            }else note="Not confirmed";
                        }else note=reply;
                    }
                }
            }catch(Exception ex){note="Unavailable · skip";value=null;}
            final String v=value,n=note,ctxId=id,confirmed=applied;
            post(()->{
                if(closed)return;
                if(v!=null){
                    if(profile==null)profile=ctxId;
                    if(!original.containsKey(item.key))original.put(item.key,v);
                    readings.put(item.key,v);
                    if(confirmed!=null&&!reset)edits.put(item.key,confirmed);
                }
                if(v==null)readings.remove(item.key);
                reading=v;message=n;busy=false;invalidate();
            });
        },"JMGO-Guide").start();
    }
    private void detail(Canvas c,int w,int h){
        int[] levels={1,2,3,4,6,8,12,16,24,32};
        boolean white=index==11;
        c.drawColor(white?Color.WHITE:Color.BLACK);
        p.setTextAlign(Paint.Align.CENTER);p.setTextSize(h*.028f);
        for(int i=0;i<levels.length;i++){
            int v=white?255-levels[i]:levels[i];
            float x=w*(i+.5f)/levels.length;
            p.setColor(grey(v));c.drawRect(x-w*.038f,h*.27f,x+w*.038f,h*.65f,p);
            if(labels){p.setColor(grey(128));c.drawText(""+v,x,h*.72f,p);}
        }
    }
    private Calibration(View v) { super(v.getContext()); setFocusable(true); }
    /** Stock dark theme. Kept neutral in every theme, because a tint next to a pattern would mislead the eye. */
    private static final int BAR=0xf2222222,FOCUS=0xffe5e5e5;
    private static int grey(int n) {return Color.rgb(n,n,n);}
    protected void onDraw(Canvas c) {
        int w=getWidth(),h=getHeight();
        if(!source){
            c.drawColor(Color.BLACK);
            if(index==0){
                for(int i=0;i<17;i++){
                    int v=Math.round(i*255f/16);
                    p.setColor(grey(v));c.drawRect(i*w/17,0,(i+1)*w/17,h,p);
                }
            }else if(index==8)c.drawColor(Color.WHITE);
            else if(index<=11)detail(c,w,h);
            else if(index==12){
                for(int i=0;i<16;i++){
                    int v=225+2*i;
                    for(int k=0;k<3;k++){
                        p.setColor(Color.rgb(k==0?v:0,k==1?v:0,k==2?v:0));
                        c.drawRect(i*w/16,h*(.12f+.23f*k),(i+1)*w/16,h*(.34f+.23f*k),p);
                    }
                    if(labels){p.setColor(Color.WHITE);p.setTextAlign(Paint.Align.CENTER);
                        p.setTextSize(h*.026f);c.drawText(""+v,(i+.5f)*w/16,h*.835f,p);}
                }
            }else if(index==13){
                for(int i=0;i<256;i++){p.setColor(grey(i));c.drawRect(i*w/256,0,(i+1)*w/256,h,p);}
            }else if(index==14){
                c.drawColor(grey(128));
                for(int i=0;i<5;i++){
                    int pitch=1<<i,x=i*w/5;
                    p.setColor(grey(42));c.drawRect(x,h*.12f,x+w/10,h*.43f,p);
                    p.setColor(grey(210));c.drawRect(x+w/10,h*.12f,(i+1)*w/5,h*.43f,p);
                    for(int y=0;y<h*.29f;y+=pitch*2)c.drawRect(x+w*.015f,h*.5f+y,x+w*.185f,h*.5f+y+pitch,p);
                }
            }else if(index==16){
                int[] hue={0,60,120,180,240,300};
                for(int x=0;x<6;x++)for(int y=0;y<8;y++){
                    p.setColor(Color.HSVToColor(new float[]{hue[x],(y+1)/8f,.90f}));
                    c.drawRect(x*w/6,h*(.12f+.087f*y),(x+1)*w/6,h*(.12f+.087f*(y+1)),p);
                }
            }else c.drawColor(grey(32));
        }
        if(!labels&&!options)return;
        if(index==15&&!source){
            p.setAntiAlias(true);p.setTextAlign(Paint.Align.CENTER);
            line(c,"Setting                              Start       /       Current",.19f,.032f);
            int i=0;
            for(java.util.Map.Entry<String,String> row:readings.entrySet()){
                String key=row.getKey(),start=original.get(key);
                String name=key.equals("brightness")?"Black level":Ent.find(key).name;
                p.setTextAlign(Paint.Align.RIGHT);p.setColor(Color.WHITE);
                float y=h*(.28f+i++*.086f);
                c.drawText(name,w*.48f,y,p);
                p.setTextAlign(Paint.Align.CENTER);
                c.drawText(start,w*.56f,y,p);
                p.setColor(start.equals(row.getValue())?0x99ffffff:Color.WHITE);
                c.drawText(row.getValue(),w*.67f,y,p);
            }
            if(i==0)line(c,"No readings available",.50f,.034f);
        }
        p.setTextAlign(Paint.Align.CENTER);p.setAntiAlias(true);
        p.setColor(BAR);
        c.drawRect(0,h*.845f,w,h,p);
        if(options){
            line(c,"Applied immediately  ·  Select an action",.898f,.033f);
            String next=VisualGuide.compare(original.get(page().key),edits.get(page().key),reading);
            String[] actions={"Continue",next==null?"No A/B":next.equals(original.get(page().key))?"Use before":"Use after","Hide guide","Close"};
            for(int i=0;i<4;i++){
                p.setTextSize(h*.031f);
                float x=w*(i+1)/5f,half=w*.085f;
                p.setColor(i==choice?FOCUS:0x1affffff);
                c.drawRoundRect(x-half,h*.922f,x+half,h*.985f,h*.0222f,h*.0222f,p);
                p.setColor(i==choice?0xe6000000:Color.WHITE);
                c.drawText(actions[i],x,h*.964f,p);
            }
        }else{
            c.drawRect(0,0,w,h*.09f,p);
            line(c,page().tip(source),.056f,.029f);
            p.setColor(FOCUS);
            c.drawRect(0,h*.085f,w*(step+1f)/VisualGuide.steps.length,h*.09f,p);
            String saved=original.get(page().key);
            String value=page().key==null?"":("    ‹  "+(reading==null?"—":reading)+"  ›"+(saved==null?"":"   Start "+saved));
            line(c,(step+1)+" / "+VisualGuide.steps.length+"    "+page().name+value+"    "+message,.901f,.034f);
            line(c,"↑ ↓ Step    "+(page().key==null?"":"← → Adjust    ")+
                (step==0?"OK Brightness":step==VisualGuide.steps.length-1?(source?"OK Finish":"OK Review source"):"OK "+(source?"Chart":"Source"))+
                "    Back Options    ·    "+(source?"Live source":"SDR 0–255"),.964f,.027f);
        }
        p.setAntiAlias(false);
    }
    private void line(Canvas c,String text,float y,float size){
        p.setColor(Color.WHITE);p.setTextSize(getHeight()*size);
        float length=p.measureText(text);
        if(length>getWidth()*.94f)p.setTextSize(p.getTextSize()*getWidth()*.94f/length);
        c.drawText(text,getWidth()*.5f,getHeight()*y,p);
    }
    private void light(View anchor){
        if(anchor.getParent() instanceof ViewGroup){
            ViewGroup list=(ViewGroup)anchor.getParent();
            for(int i=0;i<list.getChildCount();i++){
                View row=list.getChildAt(i);
                if(row.isEnabled()&&row.getVisibility()==VISIBLE&&"brightness".equals(Menu112.title(row))){
                    dialog.dismiss();
                    row.post(()->{if(row.isShown())row.performClick();});
                    return;
                }
            }
        }
        message="Use Picture > Brightness";
    }
    private boolean key(View anchor,int k,KeyEvent e){
        if(e.getAction()!=KeyEvent.ACTION_DOWN||e.getRepeatCount()!=0)return true;
        removeCallbacks(timeout);postDelayed(timeout,300000);
        if(!labels){labels=true;invalidate();return true;}
        if(busy)return true;
        boolean ok=k==23||k==66;
        if(k==4){options=!options;choice=0;}
        else if(options){
            if(k==21||k==22)choice=(choice+(k==21?3:1))%4;
            if(ok){
                options=false;
                if(choice==3)dialog.dismiss();
                if(choice==2)labels=false;
                if(choice==1){
                    if(VisualGuide.compare(original.get(page().key),edits.get(page().key),reading)!=null)adjust(0,true);
                    else message="No confirmed A/B pair";
                }
            }
        }else if(k==19&&step>0)enter(step-1);
        else if(k==20&&step+1<VisualGuide.steps.length)enter(step+1);
        else if(k==21||k==22)adjust(k==21?-1:1,false);
        else if(ok){
            if(step==0)light(anchor);
            else if(step==VisualGuide.steps.length-1&&source)dialog.dismiss();
            else {source=!source;labels=true;}
        }
        invalidate();return true;
    }
    public static void show(View anchor){
        Calibration v=new Calibration(anchor);
        try{
            Dialog d=v.dialog=Management.attached(anchor);
            v.menu=anchor.getRootView();
            v.oldAlpha=v.menu.getAlpha();
            d.setContentView(v);
            d.getWindow().clearFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
            d.setOnKeyListener((dialog,k,e)->v.key(anchor,k,e));
            d.show();PhoneMenu.track(d);
            d.getWindow().setLayout(-1,-1);
            d.getWindow().getDecorView().setSystemUiVisibility(5894);
            v.parentWindow=PhoneMenu.owner(anchor);
            if(v.parentWindow!=null&&(v.parentWindow.getAttributes().flags&WindowManager.LayoutParams.FLAG_DIM_BEHIND)!=0){
                v.restoreDim=true;
                v.parentWindow.clearFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
            }
            v.menu.setAlpha(0f);
            v.requestFocus();v.enter(0);v.postDelayed(v.timeout,300000);
        }catch(RuntimeException e){
            if(v.dialog!=null)v.dialog.dismiss();
            Toast.makeText(anchor.getContext(),"Guide unavailable",Toast.LENGTH_SHORT).show();
        }
    }
    protected void onDetachedFromWindow(){
        closed=true;removeCallbacks(timeout);
        if(menu!=null)menu.setAlpha(oldAlpha);
        if(restoreDim&&parentWindow!=null)parentWindow.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
        super.onDetachedFromWindow();
    }
}
