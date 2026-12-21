package com.jmgo.setting.mqtt;

import android.content.Context;
import android.graphics.Canvas;
import android.view.*;

abstract class UhdSurface extends SurfaceView implements SurfaceHolder.Callback {
    int width,height;
    UhdSurface(Context c){
        super(c);
        SurfaceView layer=this;
        layer.setZOrderOnTop(true);
        getHolder().addCallback(this);
        getHolder().setFixedSize(3840,2160);
    }
    public void surfaceCreated(SurfaceHolder h){}
    public void surfaceDestroyed(SurfaceHolder h){width=height=0;}
    public void surfaceChanged(SurfaceHolder h,int format,int w,int hgt){redraw();}
    abstract void paintChart(Canvas c);
    boolean redraw(){
        SurfaceHolder h=getHolder();
        if(!h.getSurface().isValid())return false;
        try{
            Canvas c=h.lockCanvas();
            if(c==null)return false;
            try{width=c.getWidth();height=c.getHeight();paintChart(c);}
            finally{h.unlockCanvasAndPost(c);}
            return true;
        }catch(RuntimeException e){
            android.util.Log.w("JMGO","Surface unavailable",e);
            return false;
        }
    }
}
