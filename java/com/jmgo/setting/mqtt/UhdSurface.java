package com.jmgo.setting.mqtt;

import android.content.Context;
import android.graphics.Canvas;
import android.view.View;

/** UHD coordinates in the same window as the settings UI, at compositor resolution. */
abstract class UhdSurface extends View {
    int width,height;
    UhdSurface(Context c){super(c);}
    abstract void paintChart(Canvas c);
    protected void onDraw(Canvas c){
        width=getWidth();height=getHeight();
        paintChart(c);
    }
    boolean redraw(){
        if(!isShown())return false;
        invalidate();return true;
    }
}
