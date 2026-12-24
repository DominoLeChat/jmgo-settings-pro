package com.jmgo.setting.diagnostics;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.IntentFilter;

/** The stock Hotspot page registers a receiver each time it opens and never removes it. Keep only the last one. */
public final class HotspotWatch {
    private static Context owner;
    private static BroadcastReceiver last;
    private HotspotWatch() {}

    public static synchronized void register(Context c,BroadcastReceiver r,IntentFilter f) {
        if (last!=null) try { owner.unregisterReceiver(last); } catch (IllegalArgumentException ignored) {}
        last=null;
        c.registerReceiver(r,f);
        owner=c; last=r;
    }
}
