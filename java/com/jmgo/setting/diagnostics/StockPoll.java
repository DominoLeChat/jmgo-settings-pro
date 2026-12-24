package com.jmgo.setting.diagnostics;

import android.os.Handler;
import android.os.SystemClock;
import android.view.KeyEvent;

/** Fast checks for the stock menu only after a remote key or while a menu is being replaced. Main thread only. */
public final class StockPoll {
    private static long lastKey=-1;
    private StockPoll() {}

    /** Called first for every remote key, so the check is already fast when the stock menu can open. */
    public static void key(KeyEvent e,Handler handler,Runnable poll) {
        if (e==null || e.getAction()!=KeyEvent.ACTION_DOWN || e.getRepeatCount()!=0) return;
        long now=SystemClock.uptimeMillis();
        boolean idle=PollRules.delay(now,lastKey,false)==PollRules.IDLE;
        lastKey=now;
        if (idle && handler!=null && poll!=null) { handler.removeCallbacks(poll); handler.postDelayed(poll,PollRules.FAST); }
    }

    public static long delay(boolean bypass,boolean latched,long firstSeen) {
        return PollRules.delay(SystemClock.uptimeMillis(),lastKey,bypass || latched || firstSeen!=0);
    }
}
