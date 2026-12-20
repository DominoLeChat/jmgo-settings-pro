package com.jmgo.setting.update;

import android.app.Dialog;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;

/** One TV window for the offer, download and verification. UI thread only. */
final class UpdatePanel {
    private static final int MINT=0xff94ecdf, NAVY=0xff162236;
    private final Context context;
    private final Dialog dialog;
    private final TextView stage, info;
    private final ProgressBar bar;
    private final Button primary, secondary;
    private final Release release;

    UpdatePanel(View anchor, Release r, Runnable start, Runnable closed) {
        release=r;
        context=anchor.getContext();
        dialog=new Dialog(context, android.R.style.Theme_Material_NoActionBar);
        Window w=dialog.getWindow();
        WindowManager.LayoutParams params=w.getAttributes();
        params.type=WindowManager.LayoutParams.TYPE_APPLICATION_ATTACHED_DIALOG;
        params.token=anchor.getWindowToken();
        w.setAttributes(params);
        w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        w.setGravity(Gravity.CENTER);

        LinearLayout root=new LinearLayout(context);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackground(round(NAVY,16));
        root.setPadding(dp(24),dp(19),dp(24),dp(18));
        stage=label("APP UPDATE   /   GITHUB",13,MINT);
        root.addView(stage);
        TextView title=label("JMGO Setting Pro "+r.version,23,Color.WHITE);
        title.setPadding(0,dp(5),0,dp(10));
        root.addView(title);
        bar=new ProgressBar(context,null,android.R.attr.progressBarStyleHorizontal);
        bar.setIndeterminate(false);
        bar.setMax(100);
        bar.setProgressTintList(ColorStateList.valueOf(MINT));
        bar.setProgressBackgroundTintList(ColorStateList.valueOf(0xff405268));
        bar.setVisibility(View.GONE);
        root.addView(bar,new LinearLayout.LayoutParams(-1,dp(14)));
        info=label("Download "+Release.mb(r.size)+" MB from GitHub?\nAndroid will ask before installing.",16,0xffdae5f4);
        info.setPadding(0,dp(4),0,dp(16));
        root.addView(info);
        LinearLayout actions=new LinearLayout(context);
        root.addView(actions,new LinearLayout.LayoutParams(-1,-2));
        primary=button(actions,"Download",v -> start.run());
        secondary=button(actions,"Later",v -> dialog.dismiss());
        dialog.setContentView(root);
        DisplayMetrics dm=context.getResources().getDisplayMetrics();
        w.setLayout(Math.min(dp(490),dm.widthPixels*92/100),-2);
        View.OnAttachStateChangeListener listener=new View.OnAttachStateChangeListener() {
            public void onViewAttachedToWindow(View v) {}
            public void onViewDetachedFromWindow(View v) { dismiss(); }
        };
        dialog.setOnDismissListener(d -> {
            anchor.removeOnAttachStateChangeListener(listener);
            closed.run();
        });
        dialog.show();
        anchor.addOnAttachStateChangeListener(listener);
        primary.requestFocus();
    }

    private int dp(int n) { return Math.round(context.getResources().getDisplayMetrics().density*n); }
    private GradientDrawable round(int color,int radius) {
        GradientDrawable bg=new GradientDrawable();
        bg.setCornerRadius(dp(radius));
        bg.setColor(color);
        return bg;
    }
    private TextView label(String text,int size,int color) {
        TextView v=new TextView(context);
        v.setTextSize(size);
        v.setTextColor(color);
        v.setSingleLine(false);
        v.setMaxLines(Integer.MAX_VALUE);
        v.setEllipsize(null);
        v.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
        v.setText(text);
        return v;
    }
    private void focus(Button b,boolean selected) {
        b.setBackground(round(selected ? MINT : 0xff34445c,10));
        b.setTextColor(selected ? NAVY : Color.WHITE);
        b.setPadding(dp(6),dp(4),dp(6),dp(4));
    }
    private Button button(LinearLayout actions,String text,View.OnClickListener click) {
        Button b=new Button(context);
        b.setAllCaps(false);
        b.setText(text);
        b.setTextSize(16);
        b.setGravity(Gravity.CENTER);
        b.setMinWidth(0);
        b.setMinimumWidth(0);
        b.setFocusable(true);
        b.setOnClickListener(click);
        b.setOnFocusChangeListener((v,f) -> focus(b,f));
        focus(b,false);
        LinearLayout.LayoutParams lp=new LinearLayout.LayoutParams(0,dp(46),1f);
        lp.setMargins(dp(4),0,dp(4),0);
        actions.addView(b,lp);
        return b;
    }

    void progress(long bytes,boolean verifying) {
        if (!dialog.isShowing()) return;
        if (bar.getVisibility()!=View.VISIBLE) {
            bar.setVisibility(View.VISIBLE);
            secondary.setText("Hide");
            secondary.requestFocus();
            primary.setVisibility(View.GONE);
        }
        int percent=release.percent(bytes);
        bar.setProgress(percent);
        stage.setText(verifying ? "VERIFYING UPDATE" : bytes==0 ? "CONNECTING TO GITHUB" : "DOWNLOADING   ·   "+percent+"%");
        info.setText(Release.mb(bytes)+" / "+Release.mb(release.size)+" MB\n"+
            (verifying ? "Checking file and signing certificate…" : "You can hide this window."));
    }
    void dismiss() { if (dialog.isShowing()) dialog.dismiss(); }
}
