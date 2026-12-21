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
    private static final int MINT=0xffeadbff, NAVY=0xf52c263b;
    private final Context context;
    private final Dialog dialog;
    private final TextView stage, info;
    private final ProgressBar bar;
    private final Button primary, secondary;
    private final Release release;

    UpdatePanel(View anchor, Release r, Runnable start, Runnable closed) {
        release=r;
        context=anchor.getContext();
        dialog=new Dialog(context, 0x7f1200ea);
        Window w=dialog.getWindow();
        WindowManager.LayoutParams params=w.getAttributes();
        params.type=WindowManager.LayoutParams.TYPE_APPLICATION_ATTACHED_DIALOG;
        params.token=anchor.getWindowToken();
        w.setAttributes(params);
        w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        w.setGravity(Gravity.CENTER);

        View panel=android.view.LayoutInflater.from(context).inflate(0x7f0d0070,null);
        stage=panel.findViewById(0x7f0a017f);
        stage.setText("JMGO Setting Pro "+r.version);
        stage.setTextSize(18);
        info=panel.findViewById(0x7f0a017d);
        info.setText("Download "+Release.mb(r.size)+" MB from GitHub?");
        info.getLayoutParams().height=-2;
        LinearLayout root=(LinearLayout)info.getParent();
        root.getLayoutParams().height=-2;
        bar=new ProgressBar(context,null,android.R.attr.progressBarStyleHorizontal);
        bar.setIndeterminate(false);
        bar.setMax(100);
        bar.setProgressTintList(ColorStateList.valueOf(MINT));
        bar.setProgressBackgroundTintList(ColorStateList.valueOf(0xff405268));
        bar.setVisibility(View.GONE);
        root.addView(bar,root.indexOfChild(info),new LinearLayout.LayoutParams(-1,dp(8)));
        primary=panel.findViewById(0x7f0a017e);
        secondary=panel.findViewById(0x7f0a017c);
        primary.setText("Download");secondary.setText("Later");
        primary.setOnClickListener(v->start.run());secondary.setOnClickListener(v->dialog.dismiss());
        dialog.setContentView(panel);
        w.setLayout(-1,-1);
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
