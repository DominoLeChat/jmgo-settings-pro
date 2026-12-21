package com.jmgo.setting.mqtt;

import android.app.Dialog;
import android.graphics.*;
import android.view.*;
import android.widget.Toast;

/** Unmanaged Android RGB patterns, not an HDR or HDMI range reference. */
public final class Calibration extends View {
    private final Paint p=new Paint();
    private int index,selection;
    private static final String[] KEYS={"brightness","contrast","saturation","sharpness","white_kelvin","white_duv"};
    private boolean editing,busy;
    private String reading, message="";
    private void adjust(int direction) {
        if(busy)return;
        Ent item=Ent.find(KEYS[selection]);
        busy=true;
        message="Reading…";
        invalidate();
        new Thread(()->{
            String value=null, note="";
            try {
                android.content.Context ctx=getContext().getApplicationContext();
                Sources src=new Sources(ctx,MqttService.get(ctx));
                value=Controls.normalize(item,src.read(item));
                if(value!=null && direction!=0 && isAttachedToWindow()){
                    double next=Double.parseDouble(value)+direction*item.step;
                    String target=Controls.normalize(item,java.math.BigDecimal.valueOf(next).setScale(3,java.math.RoundingMode.HALF_UP).toPlainString());
                    if(target==null) note="Limit";
                    else {
                        String reply=Cmds.exec(ctx,item,target);
                        if("ok".equals(reply)){
                            MqttService.get(ctx).changed(item.key);
                            Thread.sleep(180);
                            value=Controls.normalize(item,src.read(item));
                            if(!target.equals(value)) note="Not confirmed";
                        } else note=reply;
                    }
                }
            }catch(Exception ex){note="Unavailable";}
            final String v=value, n=note;
            post(()->{reading=v;message=n;busy=false;invalidate();});
        },"JMGO-Pattern").start();
    }
    private boolean labels=true;
    private static final String[] NAMES={"Grey steps","Near black","Near white","Focus and geometry",
        "50% grey","Red","Green","Blue","White","Black",
        "Shadow detail","Highlight detail","RGB clipping","Neutral ramp","Sharpness","Uniformity"};
    private static final String[] TIPS={
        "Look for even steps without a colour tint","Separate dark steps without lifting black",
        "Keep the brightest steps distinct","Check the outer border and circle",
        "Look for a neutral grey","Check red uniformity","Check green uniformity","Check blue uniformity",
        "Check for tinted corners","Check stray light in a dark room",
        "Compare each inset to black · avoid raising the background",
        "Lower contrast if bright insets merge into white",
        "Red, green and blue should retain distinct bright steps",
        "Look for colour casts across the entire ramp",
        "Reduce sharpening until bright outlines disappear",
        "Compare the centre to all four corners · OK hides labels"};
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
    private static final int[] SOLID={0xff808080,Color.RED,Color.GREEN,Color.BLUE,Color.WHITE,Color.BLACK};
    private Calibration(View v) { super(v.getContext()); setFocusable(true); }
    private static int grey(int n) {return Color.rgb(n,n,n);}
    protected void onDraw(Canvas c) {
        int w=getWidth(),h=getHeight();
        c.drawColor(Color.BLACK);
        if (index<3) {
            int n=index==0?17:16;
            for(int i=0;i<n;i++) {
                int v=index==0?Math.round(i*255f/16):index==1?i:240+i;
                p.setColor(grey(v)); c.drawRect(i*w/n,0,(i+1)*w/n,h,p);
                if (labels) {
                    p.setColor(v<128?Color.WHITE:Color.BLACK);
                    p.setTextAlign(Paint.Align.CENTER);p.setTextSize(h*.03f);
                    c.drawText(""+v,(i+.5f)*w/n,h*.5f,p);
                }
            }
        } else if (index==3) {
            p.setColor(Color.WHITE);p.setStrokeWidth(1);
            int step=Math.max(8,h/12);
            for (int x=w/2%step;x<w;x+=step) c.drawLine(x,0,x,h,p);
            for (int y=h/2%step;y<h;y+=step) c.drawLine(0,y,w,y,p);
            p.setStyle(Paint.Style.STROKE);c.drawCircle(w/2f,h/2f,h*.38f,p);
            c.drawRect(1,1,w-2,h-2,p);p.setStyle(Paint.Style.FILL);
        } else if(index<10)c.drawColor(SOLID[index-4]);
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
        }else c.drawColor(grey(32));
        if(editing){
            p.setColor(0xee101e2b);c.drawRect(0,h*.84f,w,h,p);
            p.setTextAlign(Paint.Align.CENTER);p.setTextSize(h*.035f);p.setColor(0xff94ecd8);
            Ent item=Ent.find(KEYS[selection]);
            c.drawText(item.name+"   ‹  "+(reading==null?"—":reading)+"  ›    "+message,w*.5f,h*.905f,p);
            p.setTextSize(h*.027f);p.setColor(Color.WHITE);
            c.drawText("↑ ↓  Setting       ← →  Adjust       OK  Patterns       Back  Close",w*.5f,h*.963f,p);
        } else if (labels) {
            p.setColor(0xee101e2b);c.drawRect(0,h*.875f,w,h,p);
            p.setTextAlign(Paint.Align.CENTER);p.setTextSize(h*.035f);p.setColor(Color.WHITE);
            c.drawText((index+1)+" / "+NAMES.length+"    "+NAMES[index]+"   ·   Android RGB 0–255",w*.5f,h*.925f,p);
            p.setColor(0xee101e2b);c.drawRect(0,0,w,h*.085f,p);
            p.setColor(Color.WHITE);p.setTextSize(h*.031f);
            c.drawText(TIPS[index],w*.5f,h*.055f,p);
            p.setTextSize(h*.028f);c.drawText("← →  Pattern     ↑ ↓  Adjust     OK  Labels      Back  Close      ·      2 min timeout",w*.5f,h*.972f,p);
        }
    }
    public static void show(View anchor) {
        try {
            Dialog d=Management.attached(anchor);
            Calibration v=new Calibration(anchor);
            d.setContentView(v);
            d.setOnKeyListener((dialog,k,e)->{
                if (k==4) return false;
                if (e.getAction()==KeyEvent.ACTION_DOWN && e.getRepeatCount()==0) {
                    if(v.busy)return true;
                    if(k==19 || k==20){
                        if(v.editing)v.selection=(v.selection+KEYS.length+(k==19?-1:1))%KEYS.length;
                        else v.selection=v.index==2||v.index==11||v.index==12?1:v.index==14?3:v.index==4||v.index==13?4:0;
                        v.editing=true;v.reading=null;v.adjust(0);
                    } else if(v.editing){
                        if(k==21 || k==22)v.adjust(k==21?-1:1);
                        if(k==23 || k==66){v.editing=false;v.labels=true;}
                    } else if (k==21 || k==22) v.index=(v.index+NAMES.length+(k==21?-1:1))%NAMES.length;
                    else if (k==23 || k==66) v.labels=!v.labels;
                    v.invalidate();
                }
                return true;
            });
            d.show(); PhoneMenu.track(d);
            d.getWindow().setLayout(-1,-1);
            d.getWindow().getDecorView().setSystemUiVisibility(5894);
            v.requestFocus(); v.postDelayed(d::dismiss,120000);
        } catch(RuntimeException e) {Toast.makeText(anchor.getContext(),"Patterns unavailable",Toast.LENGTH_SHORT).show();}
    }
}
