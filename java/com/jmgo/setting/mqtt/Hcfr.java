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
    private static volatile Hcfr current;
    private PGenerator receiver;
    private String state="Starting…";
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
                if(receiver!=null)receiver.close();
                if(current==Hcfr.this)current=null;
            }
        });
    }
    static void direct(View root,String ip){
        try{open(root,PGenerator.pc(ip.trim()));}
        catch(Exception e){Toast.makeText(root.getContext(),"Enter a private IPv4 address",1).show();}
    }
    static void start(View root){open(root,null);}
    private static void open(View root,java.net.InetAddress pc){
        if(pc==null&&!LocalServer.canControl()){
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
            if(pc!=null){
                h.receiver=new PGenerator(pc,new PGenerator.Screen(){
                    public boolean show(String value)throws Exception{
                        return deliver(value,()->current==h,h).contains("\"ok\"");
                    }
                    public void status(String msg){ui.post(()->{if(current==h){h.state=msg;h.patch=null;h.invalidate();}});}
                });
                new Thread(()->{
                    try{
                        java.net.InetAddress ip=LocalServer.address(root.getContext());
                        if(ip==null)throw new java.io.IOException();
                        if(current==h)h.receiver.serve(ip,85,1977);
                    }catch(Exception e){ui.post(()->{h.state="Private LAN unavailable";h.invalidate();});}
                },"HCFR-Direct").start();
            }
            h.arm();
        }catch(RuntimeException e){Toast.makeText(root.getContext(),"Generator unavailable",Toast.LENGTH_SHORT).show();}
    }
    private void arm(){ui.removeCallbacks(timeout);ui.postDelayed(timeout,300000);}
    private void close(){if(receiver!=null)receiver.close();dialog.dismiss();if(current==this)current=null;ui.removeCallbacks(timeout);}
    static void stop(){ui.post(()->{if(current!=null)current.close();});}
    void paintChart(Canvas c){
        c.drawColor(Color.BLACK);
        if(patch==null){
            p.setTextAlign(Paint.Align.CENTER);p.setTextSize(height/30f);p.setColor(Color.WHITE);
            String[] lines=receiver!=null?new String[]{"HCFR · Raspberry Pi · SDR 8-bit",state,
                state.startsWith("Relay ")?"Windows PowerShell · ./hcfr-relay.ps1 "+state.split(" ")[1].split(":")[0]:"Disable rPi user pattern and Display triplets","Back to close · 5 min idle timeout"}:new String[]{"HCFR  ·  SDR 8-bit  ·  "+width+" × "+height,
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
        return deliver(input,live,null);
    }
    private static String deliver(String input,BooleanSupplier live,Hcfr owner)throws Exception{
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
            if(ack.isDone()||h==null||(owner==null?h.receiver!=null:owner!=h)||!live.getAsBoolean()||!h.hasWindowFocus()){ack.complete(false);return;}
            h.patch=a;
            if(!h.redraw()){ack.complete(false);return;}
            h.arm();
            h.postOnAnimation(()->h.postOnAnimation(()->ack.complete(current==h&&h.hasWindowFocus()&&live.getAsBoolean())));
        });
        try{return ack.get(2,TimeUnit.SECONDS)?"{\"result\":\"ok\"}":fail;}
        finally{ack.cancel(false);}
    }
}
