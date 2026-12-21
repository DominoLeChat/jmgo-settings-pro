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
        "50% grey","Red","Green","Blue","White","Black"};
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
        } else c.drawColor(SOLID[index-4]);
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
                        else v.selection=v.index==2?1:v.index==4?4:0;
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
