package com.jmgo.setting.mqtt;

import android.content.Context;
import android.util.Log;
import android.view.View;
import android.widget.LinearLayout;
import com.jmgo.setting.diagnostics.DblWake;
import com.jmgo.setting.diagnostics.FocusDrift;

/** Adds the switch of FocusDrift at the end of JMGO's Focus page. */
public final class FocusPage {
    private static final String HELP = "Replaces Autofocus at a start: refocuses about two minutes later, and while the lens "
            + "warms up, only when nobody is in front of the screen. A manual focus is kept until the next start. "
            + "After moving the projector, run Autofocus once.";
    private FocusPage() { }

    public static void row(View page) {
        if (!(page instanceof LinearLayout) || !DblWake.supported()) return;
        try {
            Context c = page.getContext();
            Object item = Class.forName("com.jmgo.setting.widget.ConfigItem").getConstructor(Context.class).newInstance(c);
            Rf.call(item, "buildToggle", "toggle", "Follow lens temperature", MqttUi.fn2(on -> toggle(c, on)));
            Rf.call(item, "setChecked", FocusDrift.on(c));
            Rf.scall("com.jmgo.setting.utils.ViewExtKt", "addConfigItem", page, item);
            String last = FocusDrift.last(c), wait = FocusDrift.waiting(c);
            Rf.scall("com.jmgo.setting.widget.ConfigItemKt", "showPopString", item, (last.isEmpty() ? HELP : HELP + "\nLast: " + last)
                    + (wait.isEmpty() ? "" : "\nWaiting: " + wait)
                    + (FocusDrift.on(c) && FocusDrift.stock() ? "\nAutofocus is on: it can still focus on someone at a start." : ""));
        } catch (Exception | LinkageError e) { Log.w("JMGO_FOCUS", "Row not added", e); }
    }

    /** One automatic focus at a time: JMGO's goes off with the switch on, and comes back with the switch off. */
    private static void toggle(Context c, boolean on) {
        try {
            boolean stock = FocusDrift.stock();
            if (on) FocusDrift.replaced(c, stock);
            if (on ? stock : !stock && FocusDrift.replaced(c))
                Rf.call(Rf.kt("com.jmgo.setting.data.projection.FocusData", c), "changeAutoFocus", !on);
        } catch (Exception | LinkageError e) { Log.w("JMGO_FOCUS", "Autofocus not changed", e); }
        FocusDrift.set(c, on);
    }
}
