package com.jmgo.setting.mqtt;

import android.app.*;
import android.content.Context;
import android.content.res.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.StateSet;
import android.view.*;
import android.widget.*;
import java.util.*;

/**
 * Gives the screens drawn by Settings+ the colours of the active JMGO theme.
 * They hard-code one dark palette. scripts/brand.py sends their colour calls here, and each old colour becomes the
 * role it had. A focused row is light in every JMGO theme, so its text must turn dark: a view that receives a focus
 * background is marked selected, and every text colour is a list that reacts to that state.
 */
public final class Look {
    private static final int PAGE=0x7f080563,DASH=0x7f0802c9;
    private static final int PANEL=0x7f06008b,FOCUS=0x7f06008f,ROW=0x7f060090;
    private static final int PROGRESS=0xff0d81f3,TRACK=0x66808080;
    /** Drawables that stand for a focused row. */
    private static final Map<Drawable,Boolean> lit=Collections.synchronizedMap(new WeakHashMap<>());
    private static final Set<Integer> FOCUS_FILLS=set(0xff5b666b,0xff6d767a,0x253a4e72,0x263a4e72,0xff284466,0xff94ecd8,
        0xff515a83,0xff4a565c,0xff6e6379);
    private static final Set<Integer> CHOSEN_FILLS=set(0xff454d51,0xff6d496d);
    private static final Set<Integer> PANEL_FILLS=set(0xff1b1f21,0xff26232e,0xff101e2b,0xff242d34,0xe6232737,0xe82a2435,
        0xed292d33,0xff1c2022);
    private static final Set<Integer> ROW_FILLS=set(0xff3a4044,0x0dffffff,0x1bffffff,0xff342c3b,0xff322c39,0xff33313c,
        0x66353d56,0xff3a3542,0xff35323f,0x283a3440,0x7331393e,0xd51d2629,0x273c3742,0xff30373a,0xff43494d);
    private static final Set<Integer> FOCUS_STROKES=set(0xfffaf2ff,0xffd5e5ff);
    private static final int MOVING=0xffffd68a;
    private Look(){}

    private static Set<Integer> set(Integer... v){return new HashSet<>(Arrays.asList(v));}
    private static Context app(){
        try{return (Context)Rf.scall("android.app.ActivityThread","currentApplication");}
        catch(Exception | LinkageError e){return null;}
    }
    private static int color(int id,int fallback){
        Context c=app();
        return c==null?fallback:Skin.color(c,id);
    }
    private static int focus(){return color(FOCUS,0xffe5e5e5);}
    private static int row(){return color(ROW,0x0dffffff);}
    private static int normal(){Context c=app();return c==null?-1:Skin.normal(c);}
    private static int value(){Context c=app();return c==null?0x99ffffff:Skin.value(c);}
    private static int fade(int c,int alpha){return (c&0xffffff)|(alpha<<24);}
    private static boolean vivid(int c){
        float[] hsv=new float[3];
        Color.colorToHSV(c,hsv);
        return hsv[1]>.38f;
    }

    /** Status colours were chosen for a dark page. Darken them on the white theme. */
    private static int status(int old){
        if(Color.luminance(normal())>.5f)return old;
        float[] hsv=new float[3];
        Color.colorToHSV(old,hsv);
        hsv[1]=Math.min(1,hsv[1]*1.5f);
        hsv[2]*=.55f;
        return Color.HSVToColor(old>>>24,hsv);
    }
    /** Dark on a focused row, the colour of the role elsewhere. */
    private static ColorStateList list(int normal){
        return new ColorStateList(new int[][]{{android.R.attr.state_focused},{android.R.attr.state_selected},StateSet.WILD_CARD},
            new int[]{0xe6000000,0xe6000000,normal});
    }
    /** Status colours such as red and green keep their meaning. Pale tints become a title or a value. */
    private static int ink(int old){
        float[] hsv=new float[3];
        Color.colorToHSV(old,hsv);
        if(vivid(old))return status(old);
        return hsv[2]>=.88f?normal():value();
    }
    public static void text(TextView v,int old){v.setTextColor(list(ink(old)));}
    public static void hint(TextView v,int old){v.setHintTextColor(value());}
    /** A popup title is text, not a row. */
    public static void heading(TextView v){v.setFocusable(false);v.setBackground(null);}
    /** Pictograms follow the text. App icons are not sent here and keep their colours. */
    public static void glyph(Drawable d,int old){d.setTintList(list(ink(old)));}
    public static void icon(ImageView v,int old){
        v.clearColorFilter();
        v.setImageTintList(list(ink(old)));
    }

    public static void fill(GradientDrawable d,int old){
        lit.remove(d);
        if(FOCUS_FILLS.contains(old)){d.setColor(focus());lit.put(d,true);}
        else if(CHOSEN_FILLS.contains(old))d.setColor(fade(normal(),0x33));
        else if(PANEL_FILLS.contains(old))d.setColor(color(PANEL,0xf9191919));
        else if(ROW_FILLS.contains(old))d.setColor(row());
        else d.setColor(old);
    }
    /** JMGO rows have no outline. An outline that meant focus becomes the focus fill. */
    public static void stroke(GradientDrawable d,int width,int old){
        if(old==MOVING)d.setStroke(width,old);
        else if(FOCUS_STROKES.contains(old)){d.setColor(focus());lit.put(d,true);}
    }
    public static void corner(GradientDrawable d,float old){
        float dp=Resources.getSystem().getDisplayMetrics().density,n=old/dp;
        d.setCornerRadius(n<6?old:n<=16?12*dp:n>=22.5f?18*dp:old);
    }
    public static void background(View v,Drawable d){
        v.setBackground(d);
        if(v instanceof Button){
            v.setPadding(v.getPaddingLeft(),0,v.getPaddingRight(),0);
            ColorStateList now=((Button)v).getTextColors();
            if(now.getColorForState(new int[]{android.R.attr.state_selected},0)!=0xe6000000)text((Button)v,-1);
        }
        if(!(d instanceof StateListDrawable))v.setSelected(d!=null&&lit.containsKey(d));
    }

    public static void paint(Paint p,int old){
        if(old==0xfff5fff7)p.setColor(0xe6000000);
        else if(old==0xffc2ead0)p.setColor(normal());
        else if(old==0xff8cdaa7)p.setColor(PROGRESS);
        else if(old==0xff3e4a4e||old==0x305b5362||old==0xff557766)p.setColor(TRACK);
        else if(ROW_FILLS.contains(old))p.setColor(row());
        else if((old>>>24)!=255||vivid(old))p.setColor(status(old));
        else p.setColor(value());
    }
    private static boolean band;
    /** The equalizer paints its scale by hand, so it has to be told when its column is the focused one. */
    public static void drawing(View v){band=v.isSelected();}
    public static void scale(Paint p,int old){
        if(!band||old==0xff8cdaa7)paint(p,old);
        else p.setColor(old==0xffc2ead0||old==0xfff5fff7?0xe6000000:old==0xff557766?0xffe5e5e5:old==0xff3e4a4e?TRACK:0x99000000);
    }
    /** A chosen tab or option that does not have focus. */
    public static Drawable chosen(Context c){
        GradientDrawable d=new GradientDrawable();
        fill(d,0xff454d51);
        d.setCornerRadius(12*c.getResources().getDisplayMetrics().density);
        return d;
    }
    public static ColorStateList tint(int old){
        if(old==0xff64c5b4||old==0xff66ebd5||old==0xff84daa9)return ColorStateList.valueOf(PROGRESS);
        if(old==0xff40494d)return ColorStateList.valueOf(TRACK);
        return list(normal());
    }

    /** Background of a popup, as on a stock page. */
    public static Drawable page(Context c){
        Drawable d=Skin.drawable(c,PAGE).mutate();
        // The stock shape carries the height of a full page and would stretch a popup.
        if(d instanceof GradientDrawable)((GradientDrawable)d).setSize(-1,-1);
        return d;
    }
    /** Background of the quick panel. */
    public static Drawable dash(Context c){return Skin.drawable(c,DASH).mutate();}

    /** Android alert dialogs keep their behaviour and take the JMGO colours. */
    public static void show(AlertDialog d){
        d.show();
        Window w=d.getWindow();
        if(w==null)return;
        try{
            w.setBackgroundDrawable(new InsetDrawable(page(d.getContext()),Math.round(16*d.getContext().getResources().getDisplayMetrics().density)));
            dress(w.getDecorView());
            View line=d.findViewById(Resources.getSystem().getIdentifier("titleDivider","id","android"));
            if(line!=null)line.setVisibility(View.GONE);
            ListView list=d.getListView();
            if(list!=null){
                GradientDrawable on=new GradientDrawable();
                on.setColor(focus());
                on.setCornerRadius(12*d.getContext().getResources().getDisplayMetrics().density);
                list.setSelector(on);
                list.setDrawSelectorOnTop(false);
                list.setDivider(null);
                list.setOnHierarchyChangeListener(new ViewGroup.OnHierarchyChangeListener(){
                    public void onChildViewAdded(View p,View v){dress(v);}
                    public void onChildViewRemoved(View p,View v){}
                });
            }
        }catch(RuntimeException e){android.util.Log.w("SettingPro","Dialog style",e);}
    }
    private static void dress(View v){
        if(v instanceof CheckedTextView){
            ((TextView)v).setTextColor(list(normal()));
            ((CheckedTextView)v).setCheckMarkTintList(list(normal()));
            ((TextView)v).setCompoundDrawableTintList(list(normal()));
        }else if(v instanceof Button)Skin.button((Button)v);
        else if(v instanceof TextView)((TextView)v).setTextColor(list(normal()));
        else if(v instanceof ViewGroup){
            ViewGroup g=(ViewGroup)v;
            if(g!=g.getRootView()&&!(g instanceof ListView)){g.setBackground(null);g.setElevation(0);}
            if(g instanceof LinearLayout)((LinearLayout)g).setShowDividers(LinearLayout.SHOW_DIVIDER_NONE);
            for(int i=0;i<g.getChildCount();i++)dress(g.getChildAt(i));
        }
    }
}
