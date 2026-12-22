package com.jmgo.setting.mqtt;

import android.app.Dialog;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.util.TypedValue;
import android.view.*;
import android.widget.*;

/**
 * The firmware has four themes and swaps every resource for the active one. A plain Android view ignores them and
 * keeps the default resource, which gave black text on dark buttons. Everything drawn by our own panels goes through here.
 */
public final class Skin {
    private static final String THEMED="skin.support.content.res.SkinCompatResources";
    private static final int BUTTON=0x7f08049f,BUTTON_TEXT=0x7f06024b,PAGE=0x7f080563;
    private static final int TITLE=0x7f060203,NORMAL=0x7f06022c,VALUE=0x7f06022e,ROW=0x7f060090;
    private Skin(){}

    static Drawable drawable(Context c,int id){
        try{return (Drawable)Rf.scall(THEMED,"getDrawable",c,id);}
        catch(Exception | LinkageError e){return c.getDrawable(id);}
    }
    private static ColorStateList colors(Context c,int id){
        try{return (ColorStateList)Rf.scall(THEMED,"getColorStateList",c,id);}
        catch(Exception | LinkageError e){return c.getColorStateList(id);}
    }
    static int color(Context c,int id){return colors(c,id).getDefaultColor();}
    /** Page title. */
    public static int title(Context c){return colors(c,TITLE).getDefaultColor();}
    /** Row title. */
    public static int normal(Context c){return colors(c,NORMAL).getDefaultColor();}
    /** Row value, hint or other secondary text. */
    public static int value(Context c){return colors(c,VALUE).getDefaultColor();}

    public static void page(View v){
        int l=v.getPaddingLeft(),t=v.getPaddingTop(),r=v.getPaddingRight(),b=v.getPaddingBottom();
        v.setBackground(drawable(v.getContext(),PAGE));
        v.setPadding(l,t,r,b);
    }
    /** Fill of a stock row, without its focus states. */
    public static void card(View v){
        android.graphics.drawable.GradientDrawable d=new android.graphics.drawable.GradientDrawable();
        d.setColor(color(v.getContext(),ROW));
        d.setCornerRadius(12*v.getResources().getDisplayMetrics().density);
        v.setBackground(d);
    }
    /** Green, amber or red that stays readable on the white theme. */
    public static int status(int color){return Look.status(color);}
    public static void button(Button b){
        int l=b.getPaddingLeft(),r=b.getPaddingRight(),t=b.getPaddingTop(),d=b.getPaddingBottom();
        b.setBackground(drawable(b.getContext(),BUTTON));
        b.setTextColor(colors(b.getContext(),BUTTON_TEXT));
        b.setPadding(l,t,r,d);
        b.setAllCaps(false);
        b.setStateListAnimator(null);
        hover(b);
    }
    private static void hover(View v){
        try{Rf.scall("com.jmgo.setting.utils.ViewExtKt","addHoverEffect",v);}catch(Exception | LinkageError ignored){}
    }

    /** The stock common dialog. Its application inflater is the one that applies the theme. */
    static final class Box {
        final View view;
        final TextView title,message;
        final Button ok,cancel;
        private final int width,height;
        Box(Context c){
            view=LayoutInflater.from(c.getApplicationContext()).inflate(0x7f0d0070,null);
            title=view.findViewById(0x7f0a017f);message=view.findViewById(0x7f0a017d);
            ok=view.findViewById(0x7f0a017e);cancel=view.findViewById(0x7f0a017c);
            hover(ok);hover(cancel);
            ViewGroup.LayoutParams p=panel().getLayoutParams();
            width=p.width;height=p.height;
        }
        LinearLayout panel(){return (LinearLayout)title.getParent();}
        private int dp(int n){return Math.round(n*view.getResources().getDisplayMetrics().density);}
        void title(String s){
            title.setText(s);
            title.setSingleLine(true);
            Paint p=new Paint(title.getPaint());
            float wide=p.measureText(s),room=width-dp(32);
            if(wide>room)title.setTextSize(TypedValue.COMPLEX_UNIT_PX,Math.max(dp(14),title.getTextSize()*room/wide));
        }
        /** Keep the stock size. Grow only by what a long message needs, then scroll. */
        void message(String s){
            message.setText(s);
            message.measure(View.MeasureSpec.makeMeasureSpec(dp(308),View.MeasureSpec.EXACTLY),0);
            int full=message.getMeasuredHeight(),extra=Math.max(0,full-dp(60)),most=dp(220);
            if(extra>most){
                LinearLayout parent=panel();
                int at=parent.indexOfChild(message);
                LinearLayout.LayoutParams p=(LinearLayout.LayoutParams)message.getLayoutParams();
                parent.removeView(message);
                ScrollView scroll=new ScrollView(message.getContext());
                scroll.setFocusable(false);
                scroll.setScrollbarFadingEnabled(false);
                message.setPadding(0,0,dp(8),0);
                scroll.addView(message,new ScrollView.LayoutParams(-1,-2));
                p.height=dp(60)+most;
                parent.addView(scroll,at,p);
                View.OnKeyListener keys=(v,key,e)->{
                    if(key!=KeyEvent.KEYCODE_DPAD_DOWN&&key!=KeyEvent.KEYCODE_DPAD_UP)return false;
                    if(e.getAction()==KeyEvent.ACTION_DOWN)scroll.smoothScrollBy(0,(key==KeyEvent.KEYCODE_DPAD_DOWN?1:-1)*dp(80));
                    return true;
                };
                ok.setOnKeyListener(keys);cancel.setOnKeyListener(keys);
                extra=most;
            }
            grow(extra);
        }
        void grow(int extra){
            ViewGroup.LayoutParams p=panel().getLayoutParams();
            p.height=height+extra;
            panel().setLayoutParams(p);
        }
    }

    /** Same contract as the Settings+ popup it replaces. No confirm label means a single button. */
    public static boolean popup(View anchor,String title,String text,String confirm,Runnable action,String close,Runnable cancelled){
        if(anchor==null||anchor.getWindowToken()==null)return false;
        Dialog d=null;
        try{
            Box box=new Box(anchor.getContext());
            box.title(title);box.message(text);
            boolean[] accepted={false};
            Dialog shown=d=Management.attached(anchor,0x7f1200ea,()->{if(!accepted[0]&&cancelled!=null)cancelled.run();});
            box.cancel.setText(close==null?"Close":close);
            box.cancel.setOnClickListener(v->shown.dismiss());
            if(confirm==null)box.ok.setVisibility(View.GONE);
            else{
                box.ok.setText(confirm);
                box.ok.setOnClickListener(v->{
                    accepted[0]=true;
                    shown.dismiss();
                    try{if(action!=null)action.run();}
                    catch(RuntimeException e){Toast.makeText(anchor.getContext(),"Action failed",Toast.LENGTH_LONG).show();}
                });
            }
            d.setContentView(box.view);
            d.show();PhoneMenu.track(d);
            d.getWindow().setLayout(-1,-1);
            box.cancel.requestFocus();
            return true;
        }catch(RuntimeException e){
            android.util.Log.w("SettingPro","Popup",e);
            if(d!=null&&d.isShowing())d.dismiss();
            return false;
        }
    }
}
