package com.jmgo.setting.mqtt;

import android.app.Dialog;
import android.graphics.*;
import android.view.*;
import android.widget.Toast;
import android.os.*;
import java.util.concurrent.*;
import java.util.function.BooleanSupplier;

/** Explicitly armed SDR generator. The meter and measurement workflow stay on the PC. */
final class Hcfr extends UhdSurface {
    private static final Handler ui=new Handler(Looper.getMainLooper());
    private static Hcfr current;
    private final Dialog dialog;
    private final Paint p=new Paint();
    private final Runnable timeout=()->close();
    private int[] patch;
    private Hcfr(View root){
        super(root.getContext());
        dialog=Management.attached(root);
        dialog.setContentView(this);
        addOnAttachStateChangeListener(new View.OnAttachStateChangeListener(){
            public void onViewAttachedToWindow(View v){}
            public void onViewDetachedFromWindow(View v){
                ui.removeCallbacks(timeout);
                if(current==Hcfr.this)current=null;
            }
        });
    }
    static void start(View root){
        if(!LocalServer.canControl()){
            Toast.makeText(root.getContext(),"Enable Web control and turn Read only off first",Toast.LENGTH_LONG).show();
            return;
        }
        try{
            if(current!=null)current.close();
            Hcfr h=new Hcfr(root);
            h.dialog.show();
            h.dialog.getWindow().setLayout(-1,-1);
            h.dialog.getWindow().getDecorView().setSystemUiVisibility(5894);
            current=h;
            h.arm();
        }catch(RuntimeException e){Toast.makeText(root.getContext(),"Generator unavailable",Toast.LENGTH_SHORT).show();}
    }
    private void arm(){ui.removeCallbacks(timeout);ui.postDelayed(timeout,300000);}
    private void close(){dialog.dismiss();if(current==this)current=null;ui.removeCallbacks(timeout);}
    static void stop(){ui.post(()->{if(current!=null)current.close();});}
    void paintChart(Canvas c){
        c.drawColor(Color.BLACK);
        if(patch==null){
            p.setTextAlign(Paint.Align.CENTER);p.setTextSize(height/30f);p.setColor(Color.WHITE);
            String[] lines={"HCFR  ·  SDR 8-bit  ·  "+width+" × "+height,
                LocalServer.url(),"Pairing  ·  "+LocalServer.code(),
                "Run hcfr.py on the PC, then select PGenerator","Back to close  ·  5 min idle timeout"};
            for(int i=0;i<lines.length;i++)c.drawText(lines[i],width/2f,height*(.36f+i*.075f),p);
            return;
        }
        int[] a=patch;
        c.drawColor(Color.rgb(a[5],a[6],a[7]));
        p.setColor(Color.rgb(a[2],a[3],a[4]));
        int w=Math.round(width*a[0]/3840f),h=Math.round(height*a[1]/2160f);
        int x=(width-w)/2,y=(height-h)/2;
        c.drawRect(x,y,x+w,y+h,p);
    }
    static String command(String input,BooleanSupplier live)throws Exception{
        String fail="{\"result\":\"not_ready\"}";
        String[] parts=input.split("\\.",-1);
        if(parts.length!=8)return fail;
        int[] a=new int[8];
        for(int i=0;i<8;i++){
            if(!parts[i].matches("[0-9]{1,4}"))return fail;
            a[i]=Integer.parseInt(parts[i]);
            if(a[i]>(i==0?3840:i==1?2160:255)||(i<2&&a[i]==0))return fail;
        }
        CompletableFuture<Boolean> ack=new CompletableFuture<>();
        ui.post(()->{
            Hcfr h=current;
            if(ack.isDone()||h==null||!live.getAsBoolean()||!h.hasWindowFocus()){ack.complete(false);return;}
            h.patch=a;
            if(!h.redraw()){ack.complete(false);return;}
            h.arm();
            h.postOnAnimation(()->h.postOnAnimation(()->ack.complete(current==h&&h.hasWindowFocus()&&live.getAsBoolean())));
        });
        try{return ack.get(2,TimeUnit.SECONDS)?"{\"result\":\"ok\"}":fail;}
        finally{ack.cancel(false);}
    }
}
