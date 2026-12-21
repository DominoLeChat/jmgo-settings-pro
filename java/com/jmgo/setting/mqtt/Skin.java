package com.jmgo.setting.mqtt;

import android.widget.Button;
public final class Skin {
    public static void button(Button b){
        int l=b.getPaddingLeft(),r=b.getPaddingRight(),t=b.getPaddingTop(),d=b.getPaddingBottom();
        b.setBackgroundResource(0x7f08049f);
        b.setTextColor(b.getResources().getColorStateList(0x7f06024b,b.getContext().getTheme()));
        b.setPadding(l,t,r,d);
    }
}
