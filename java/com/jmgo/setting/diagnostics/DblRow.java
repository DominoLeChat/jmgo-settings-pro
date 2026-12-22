package com.jmgo.setting.diagnostics;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.TextView;
import java.lang.ref.WeakReference;

/** Chip state on the stock AI DBL row, with the stock badge and help bubble. Shows the last reading only. */
public final class DblRow {
    private static final int BADGE=0x7f0805e4, HELP=0x7f1104d0;
    private static final Handler main=new Handler(Looper.getMainLooper());
    private static WeakReference<View> row=new WeakReference<>(null);
    private static String help="";
    private DblRow() {}

    /** Called by VideoPage each time it updates the switch. Main thread. */
    public static void show(View item) {
        if (item==null || !DblWake.supported()) return;
        if (row.get()!=item) { row=new WeakReference<>(item); help=""; }
        paint();
    }
    static void refresh() { main.post(DblRow::paint); }

    private static void paint() {
        View item=row.get();
        if (item==null) return;
        try {
            int wanted=DblWake.requested(), actual=DblChip.state();
            String text=DblCheck.badge(wanted,actual), extra=DblCheck.hint(wanted,actual);
            TextView badge=(TextView)item.getClass().getMethod("getMStatusTextView").invoke(item);
            if (badge!=null) {
                if (text!=null) {
                    badge.setText(text);
                    badge.setTextColor(-1);
                    badge.setBackgroundResource(BADGE);
                }
                badge.setVisibility(text==null ? View.GONE : View.VISIBLE);
            }
            if (!help.equals(extra)) {
                help=extra;
                Context c=item.getContext();
                Class.forName("com.jmgo.setting.widget.ConfigItemKt").getMethod("showPopString",View.class,String.class)
                    .invoke(null,item,c.getString(HELP)+extra);
            }
        } catch (Exception | LinkageError e) { android.util.Log.w("JMGO_DBL_ROW","Chip state not shown",e); }
    }
}
