package com.jmgo.setting.mqtt;

import android.content.Context;
import android.util.Log;
import android.view.View;
import android.widget.LinearLayout;
import com.jmgo.setting.diagnostics.DblWake;
import com.jmgo.setting.diagnostics.FocusDrift;

/** Adds the switch of FocusDrift at the end of JMGO's Focus page. */
public final class FocusPage {
    private static final String HELP = "Refocuses after a start and while the lens warms up. Needs Autofocus. "
            + "Waits while someone is in front of the screen. "
            + "A manual focus is kept until the next start.";
    private FocusPage() { }

    public static void row(View page) {
        if (!(page instanceof LinearLayout) || !DblWake.supported()) return;
        try {
            Context c = page.getContext();
            Object item = Class.forName("com.jmgo.setting.widget.ConfigItem").getConstructor(Context.class).newInstance(c);
            Rf.call(item, "buildToggle", "toggle", "Follow lens temperature", MqttUi.fn2(on -> FocusDrift.set(c, on)));
            Rf.call(item, "setChecked", FocusDrift.on(c));
            Rf.scall("com.jmgo.setting.utils.ViewExtKt", "addConfigItem", page, item);
            String last = FocusDrift.last(c), wait = FocusDrift.waiting(c);
            Rf.scall("com.jmgo.setting.widget.ConfigItemKt", "showPopString", item, (last.isEmpty() ? HELP : HELP + "\nLast: " + last)
                    + (wait.isEmpty() ? "" : "\nWaiting: " + wait));
        } catch (Exception | LinkageError e) { Log.w("JMGO_FOCUS", "Row not added", e); }
    }
}
