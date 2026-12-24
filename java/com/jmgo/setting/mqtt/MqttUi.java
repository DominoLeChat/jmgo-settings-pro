package com.jmgo.setting.mqtt;

import android.app.Activity;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.text.InputType;
import android.view.View;
import android.view.Window;
import android.widget.Button;
import android.widget.EditText;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.ArrayList;
import java.util.List;

/**
 * "MQTT" page of the System tab. Built with the app's own ConfigItem rows (same look and D-pad navigation as the
 * other pages); ConfigItem is reached by reflection, like the other Settings+ pages.
 */
public final class MqttUi {
    private static final String CI = "com.jmgo.setting.widget.ConfigItem";
    private static final int[] INTERVALS = {30, 60, 120, 300, 600};
    private static final String[] INTERVAL_LABELS = {"30 seconds", "1 minute", "2 minutes", "5 minutes", "10 minutes"};
    // Short enough to stay clear of the switch at the stock row width.
    private static final String[] GROUP_ROWS = {"Temperatures and fans", "Power, input and gaming", "Picture and volume",
        "Network", "Versions", "Automations", "Module counters", "Projector health"};
    private static final int TITLE = 0x7f0a032a, VALUE = 0x7f0a032c, ARROW = 0x7f0a0281;

    private final Context ctx;
    private final Object page;
    private Object firstItem;
    private final LinearLayout group;
    private final MqttSettings st;
    private final MqttService svc;
    private final List<Object[]> refreshers = new ArrayList<>();   // {item, Valuer}
    private final Handler main = new Handler(Looper.getMainLooper());
    private final String[] testResult = {"not run"};

    private interface Valuer { String get(); }
    private interface Act { void run(); }
    interface Act2 { void run(boolean b); }
    private interface ActI { void run(Object item); }

    /** Entry point called from the smali page (MqttCfg.onViewCreated): the essential settings. */
    public static void populate(Object page, View root) { populate(page, root, false); }

    /** Entry point called from the smali page (MqttAdvCfg.onViewCreated): the "Advanced" sub-menu. */
    public static void populateAdvanced(Object page, View root) { populate(page, root, true); }

    private static void populate(Object page, View root, boolean advanced) {
        try {
            Context c = root.getContext();
            TextView title = (TextView) root.findViewById(0x7f0a045b);
            if (title != null) title.setText(advanced ? "Advanced" : "MQTT & Home Assistant");
            LinearLayout g = (LinearLayout) root.findViewById(0x7f0a038f);
            if (g == null) { android.util.Log.e("MqttPub", "page container not found"); return; }
            g.removeAllViews();
            MqttUi ui = new MqttUi(c, g, page);
            if (advanced) ui.buildAdvanced(); else ui.build();
            ui.focusFirst(root);
        } catch (Throwable t) { android.util.Log.e("MqttPub", "page build failed", t); }
    }

    private MqttUi(Context c, LinearLayout g, Object p) { ctx = c; group = g; page = p; st = new MqttSettings(c.getApplicationContext()); svc = MqttService.get(c); }

    /** Main page: only what is needed to connect. Everything else is under "Advanced". */
    private void build() throws Exception {
        toggle("Enable MQTT", st.enabled(), new Act2() { public void run(boolean b) { st.putBool("enabled", b); apply(); } });
        text("Broker host", "host", false);
        number("Broker port", "port", 1883, 1, 65535);
        text("Username", "user", false);
        password();
        button("Test connection", () -> sentence(testResult[0]), new Act() {
            public void run() {
                testResult[0] = "testing...";
                refresh();
                svc.testConnection(new Runnable() { public void run() { refresh(); } }, testResult);
            }
        });
        info("Status", () -> sentence(svc.statusText()));
        info("Last error", () -> sentence(svc.lastErrorText()));
        nav("Advanced", "com.jmgo.setting.recovery.MqttAdvCfg", 0x7f0a093f, 4);
    }

    /** "Advanced" sub-menu (System > Management > MQTT > Advanced, so the fourth level). */
    private void buildAdvanced() throws Exception {
        text("Client ID", "client_id", false, st.clientId());
        text("Topic prefix", "prefix", false, st.prefix());
        text("Discovery prefix", "discovery", false, st.discovery());
        choice("Publish interval", () -> INTERVAL_LABELS[interval()], INTERVAL_LABELS, this::interval,
            i -> { st.putInt("interval", INTERVALS[i]); apply(); }, 0xfe1205, 5);
        section("Published data", 0x7f0d00b7, 0x7f0a0457);
        for (int i = 0; i < MqttSettings.GROUPS.length; i++) {
            final String g = MqttSettings.GROUPS[i];
            toggle(GROUP_ROWS[i], st.group(g), b -> { st.putBool("grp_" + g, b); apply(); });
        }
        toggle("Wi-Fi, IP and current app", st.sensitive(), b -> { st.putBool("sensitive", b); apply(); });
        section("Commands", 0x7f0d00b8, 0x7f0a0458);
        toggle("Allow MQTT commands", st.control(), b -> { st.putBool("control", b); apply(); });
        toggle("Picture and white point", st.pictureControl(), b -> { st.putBool("picture_control", b); apply(); });
        toggle("Hardware (dynamic iris)", st.hardware(), b -> { st.putBool("hardware", b); apply(); });
        section("Connection", 0x7f0d00b9, 0x7f0a0459);
        toggle("Stay on in standby", st.standbyConnected(), b -> { st.putBool("standby_connected", b); apply(); });
        info("Counters", svc::countersText);
    }

    /**
     * Like the stock sub-pages (ScreensaverSettingsCfg, ScreensaverTimeoutCfg, KeyboardCfg): give the first row the focus
     * after construction, then check again once the page is attached. ModuleView's constructor focuses the (still empty)
     * page root, and addPage hides the previous page, which drops its focus: a focus that is null or still on the root
     * means no row is selected.
     */
    private void focusFirst(final View root) {
        giveFocus();
        final Runnable check = new Runnable() { public void run() {
            try {
                View f = root.findFocus();
                if (f == null || f == root) giveFocus();
            } catch (Throwable ignored) { }
        } };
        root.post(check);
        root.postDelayed(check, 300);
    }

    private void giveFocus() {
        try { if (firstItem != null) Rf.call(firstItem, "requestFocus"); } catch (Throwable t) { android.util.Log.w("MqttPub", "focus: " + t); }
    }

    /** Opens a sub-page the same way the stock sub-menus do. Each level remembers its own row, so Back finds it again. */
    private void nav(String title, final String pageClass, final int itemId, final int level) throws Exception {
        nav(title, null, pageClass, itemId, level, null);
    }

    private void nav(String title, Valuer v, final String pageClass, final int itemId, final int level, final Act before) throws Exception {
        Object it = newItem();
        Rf.call(it, "buildButton", "button", title, v == null ? null : v.get(), fn1i(new ActI() {
            public void run(Object item) {
                try {
                    if (before != null) before.run();
                    Object sub = Class.forName(pageClass).getConstructor(Context.class).newInstance(ctx);
                    open(page, item, sub, itemId, level);
                } catch (Throwable t) { android.util.Log.e("MqttPub", "open sub-page failed", t); }
            }
        }));
        add(it);
        if (v != null) refreshers.add(new Object[]{it, v});
    }

    private static void open(Object page, Object item, Object sub, int id, int level) throws Exception {
        String nav = "com.jmgo.setting.recovery.CustomMenuNavigation";
        if (level == 2) Rf.scall(nav, "openSecondLevel", page, item, sub, id);
        else if (level == 3) Rf.scall(nav, "openThirdLevel", page, item, sub, id);
        else if (level == 4) Rf.scall(nav, "openFourthLevel", page, item, sub, id);
        else {
            ((View) item).setId(id);
            Object live = Rf.call(page, "getOperator");
            Rf.call(Rf.call(live, "getData"), "setMFifthVIewItemId", id);
            Rf.call(live, "setOperation", sub, false);
        }
    }

    private interface Index { int get(); }
    private interface Pick { void set(int i); }
    private static String choiceTitle = "";
    private static String[] choiceLabels = {};
    private static Index choiceNow;
    private static Pick choicePick;

    /** One value out of a list: a stock radio page, as for the screensaver delay or the language. */
    private void choice(final String title, Valuer v, final String[] labels, final Index now, final Pick pick, int id, int level) throws Exception {
        nav(title, v, "com.jmgo.setting.recovery.ChoiceProCfg", id, level, () -> {
            choiceTitle = title; choiceLabels = labels; choiceNow = now;
            choicePick = i -> { pick.set(i); refresh(); };
        });
    }

    public static void populateChoice(Object page, View root) {
        try {
            TextView title = (TextView) root.findViewById(0x7f0a045b);
            if (title != null) title.setText(choiceTitle);
            LinearLayout list = (LinearLayout) root.findViewById(0x7f0a038f);
            list.removeAllViews();
            final Pick pick = choicePick;
            final int count = choiceLabels.length, now = choiceNow == null ? -1 : choiceNow.get();
            Class<?> f = Class.forName("kotlin.jvm.functions.Function3");
            Rf.call(list, "setOnRadioCheckListener", Proxy.newProxyInstance(f.getClassLoader(), new Class<?>[]{f}, (p, m, args) -> {
                if (!m.getName().equals("invoke")) return basic(p, m, args);
                int i = (Integer) args[2];
                if (pick != null && i >= 0 && i < count) pick.set(i);
                return unit();
            }));
            MqttUi ui = new MqttUi(root.getContext(), list, page);
            android.view.LayoutInflater inflater = android.view.LayoutInflater.from(root.getContext());
            for (int i = 0; i < count; i++) {
                Object row = inflater.inflate(0x7f0d0053, list, false);   // choose_item
                Rf.call(row, "setMTitleString", choiceLabels[i]);
                Rf.call(row, "setValueString", "");
                list.addView((View) row);
                if (i == now) { Rf.call(row, "setChecked", true); ui.firstItem = row; }
                else if (ui.firstItem == null) ui.firstItem = row;
            }
            ui.focusFirst(root);
        } catch (Throwable t) { android.util.Log.e("MqttPub", "choice page", t); }
    }

    private void apply() { MqttService.applySettings(ctx.getApplicationContext()); main.postDelayed(new Runnable() { public void run() { refresh(); } }, 800); }

    private void refresh() {
        for (Object[] r : refreshers) {
            try { Rf.call(r[0], "setValueString", ((Valuer) r[1]).get()); } catch (Throwable ignored) { }
        }
    }

    // ---------------- row builders ----------------
    private Object newItem() throws Exception { return Class.forName(CI).getConstructor(Context.class).newInstance(ctx); }

    private void add(Object item) throws Exception { if (firstItem == null) firstItem = item; Rf.scall("com.jmgo.setting.utils.ViewExtKt", "addConfigItem", group, item); fit((View) item); }

    /**
     * The stock rows place the title and the value independently, so a long title runs under the value or the switch.
     * Give the value the space the title leaves, and end the title with an ellipsis before it reaches the other side.
     */
    private void fit(View row) {
        TextView title = row.findViewById(TITLE);
        View value = row.findViewById(VALUE);
        if (title == null) return;
        String type = "";
        try { type = String.valueOf(Rf.call(row, "getType")); } catch (Exception ignored) { }
        boolean filled = value instanceof TextView && ((TextView) value).getText().length() > 0;
        title.setSingleLine(true);
        title.setEllipsize(android.text.TextUtils.TruncateAt.END);
        title.setMaxWidth(dp(type.equals("toggle") ? 188 : type.equals("text") ? 140 : filled ? 150 : 205));
        if (!(value instanceof TextView)) return;
        if (type.equals("text")) {
            // Row 270 dp, 16 dp on each side, 10 dp between the two texts.
            int used = (int) Math.ceil(Math.min(dp(140), title.getPaint().measureText(title.getText().toString())));
            ((TextView) value).setMaxWidth(dp(228) - used);
        } else if (type.equals("button")) {
            android.widget.RelativeLayout.LayoutParams p = (android.widget.RelativeLayout.LayoutParams) value.getLayoutParams();
            p.width = ViewGroup.LayoutParams.MATCH_PARENT;
            // The row mixes left/right and start/end rules. Android drops the former as soon as one of the latter is added.
            p.removeRule(android.widget.RelativeLayout.LEFT_OF);
            p.addRule(android.widget.RelativeLayout.START_OF, ARROW);
            p.addRule(android.widget.RelativeLayout.END_OF, TITLE);
            p.setMarginStart(dp(10));
            value.setLayoutParams(p);
        }
    }

    private int dp(int n) { return Math.round(n * ctx.getResources().getDisplayMetrics().density); }

    private static String sentence(String s) { return s == null || s.isEmpty() ? s : Character.toUpperCase(s.charAt(0)) + s.substring(1); }

    /** Separator and heading of the stock pages. */
    private void section(String name, int layout, int id) {
        android.view.LayoutInflater inflater = android.view.LayoutInflater.from(group.getContext());
        inflater.inflate(0x7f0d00b6, group, true);                        // layout_page_line
        View line = group.getChildAt(group.getChildCount() - 1);
        try { Rf.scall("com.jmgo.setting.utils.ViewExtKt", "applyLayoutParams", line); } catch (Exception ignored) { }
        inflater.inflate(layout, group, true);
        TextView heading = group.findViewById(id);
        if (heading != null) heading.setText(name);
    }

    /** Read-only value: the stock "text" row, without the arrow that announces a sub-page. */
    private Object info(String title, Valuer v) throws Exception { return info(title, v, this::refresh); }

    private Object info(String title, Valuer v, Act a) throws Exception {
        Object it = newItem();
        Rf.call(it, "buildButton", "text", title, v.get(), fn1(a));
        add(it);
        refreshers.add(new Object[]{it, v});
        return it;
    }

    private void button(String title, final Valuer v, final Act a) throws Exception {
        Object it = newItem();
        Rf.call(it, "buildButton", "button", title, v.get(), fn1(new Act() { public void run() { a.run(); } }));
        add(it);
        refreshers.add(new Object[]{it, v});
    }

    private void toggle(String title, boolean on, final Act2 a) throws Exception {
        Object it = newItem();
        Rf.call(it, "buildToggle", "toggle", title, fn2(a));
        Rf.call(it, "setChecked", on);
        add(it);
    }

    private void text(String title, final String key, final boolean secret) throws Exception { text(title, key, secret, null); }

    private void text(final String title, final String key, final boolean secret, final String shown) throws Exception {
        final Valuer v = new Valuer() { public String get() { String s = st.p.getString(key, ""); return s.length() > 0 ? s : (shown != null ? shown : "Not set"); } };
        button(title, v, new Act() {
            public void run() {
                ask(title, st.p.getString(key, ""), InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI, new Valuer2() {
                    public void got(String s) { st.putString(key, s); apply(); }
                });
            }
        });
    }

    private void number(final String title, final String key, final int def, final int lo, final int hi) throws Exception {
        final Valuer v = new Valuer() { public String get() { return Integer.toString(st.p.getInt(key, def)); } };
        button(title, v, new Act() {
            public void run() {
                ask(title, v.get(), InputType.TYPE_CLASS_NUMBER, new Valuer2() {
                    public void got(String s) {
                        try { int n = Integer.parseInt(s.trim()); if (n >= lo && n <= hi) { st.putInt(key, n); apply(); } } catch (NumberFormatException ignored) { }
                    }
                });
            }
        });
    }

    private void password() throws Exception {
        final Valuer v = new Valuer() { public String get() { return st.hasPassword() ? "••••••" : "Not set"; } };
        button("Password", v, new Act() {
            public void run() {
                ask("Password (empty = clear)", "", InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD, new Valuer2() {
                    public void got(String s) {
                        String err = st.setPassword(s);
                        if (err != null) testResult[0] = err;
                        apply();
                    }
                });
            }
        });
    }

    private int interval() {
        int now = st.intervalSec(), best = 0;
        for (int i = 0; i < INTERVALS.length; i++) if (Math.abs(INTERVALS[i] - now) < Math.abs(INTERVALS[best] - now)) best = i;
        return best;
    }

    // ---------------- text dialog ----------------
    private interface Valuer2 { void got(String s); }

    /**
     * Input dialog built from the stock "dialog_common" layout (same panel, title, rounded OK/Cancel buttons with the
     * icon_thirdly_btn_bg state selector, same window theme and full-screen scrim as CommonDialog); the message line is
     * replaced by an EditText using the stock input_edit_style, text centred.
     */
    private void ask(String title, String initial, int inputType, final Valuer2 cb) {
        try {
            final android.app.Dialog d = new android.app.Dialog(ctx, 0x7f1200ea);   // style CommonDialog
            Context dc = d.getContext();
            Skin.Box box = new Skin.Box(dc);
            View content = box.view;
            d.setContentView(content);
            d.setCanceledOnTouchOutside(true);
            float dp = dc.getResources().getDisplayMetrics().density;
            box.title(title);
            final Button ok = box.ok;
            Button cancel = box.cancel;
            ok.setText("OK");
            cancel.setText("Cancel");

            View msg = box.message;                                           // replaced by the input field
            ViewGroup parent = (ViewGroup) msg.getParent();
            int idx = parent.indexOfChild(msg);
            parent.removeView(msg);
            final EditText et = new EditText(dc, null, 0, 0x7f1202db);        // style input_edit_style
            et.setInputType(inputType);
            et.setSingleLine(true);
            et.setGravity(android.view.Gravity.CENTER);
            et.setText(initial);
            et.setSelection(et.getText().length());
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dc.getResources().getDimensionPixelSize(0x7f0701d3), dc.getResources().getDimensionPixelSize(0x7f0701d2));
            lp.gravity = android.view.Gravity.CENTER_HORIZONTAL;
            lp.topMargin = (int) (16 * dp);
            lp.bottomMargin = Math.max(0, (int) (60 * dp) - lp.height);         // as tall as the stock message
            parent.addView(et, idx, lp);
            final Runnable accept = new Runnable() { public void run() { String v = et.getText().toString(); d.dismiss(); cb.got(v); } };
            ok.setOnClickListener(new View.OnClickListener() { public void onClick(View v) { accept.run(); } });
            cancel.setOnClickListener(new View.OnClickListener() { public void onClick(View v) { d.dismiss(); } });
            et.setOnEditorActionListener(new TextView.OnEditorActionListener() {
                public boolean onEditorAction(TextView v, int actionId, android.view.KeyEvent e) { accept.run(); return true; } });

            Window win = d.getWindow();
            if (win != null) {
                if (!(ctx instanceof Activity)) win.setType(2038);   // TYPE_APPLICATION_OVERLAY (the panel is not an Activity)
                android.util.DisplayMetrics dm = dc.getResources().getDisplayMetrics();
                android.view.WindowManager.LayoutParams wl = win.getAttributes();
                wl.width = dm.widthPixels; wl.height = dm.heightPixels;      // full-screen scrim, as CommonDialog
                win.setAttributes(wl);
            }
            d.show();
            et.requestFocus();                                               // initial focus stays on the field
        } catch (Throwable t) { android.util.Log.e("MqttPub", "input dialog failed", t); }
    }

    // ---------------- Kotlin function proxies ----------------
    private static Object unit() throws Exception { return Class.forName("kotlin.Unit").getField("INSTANCE").get(null); }

    private static Object fn1(final Act a) throws Exception {
        Class<?> f = Class.forName("kotlin.jvm.functions.Function1");
        return Proxy.newProxyInstance(f.getClassLoader(), new Class<?>[]{f}, new InvocationHandler() {
            public Object invoke(Object p, Method m, Object[] args) throws Throwable {
                if (m.getName().equals("invoke")) { a.run(); return unit(); }
                return basic(p, m, args);
            }
        });
    }

    private static Object fn1i(final ActI a) throws Exception {
        Class<?> f = Class.forName("kotlin.jvm.functions.Function1");
        return Proxy.newProxyInstance(f.getClassLoader(), new Class<?>[]{f}, new InvocationHandler() {
            public Object invoke(Object p, Method m, Object[] args) throws Throwable {
                if (m.getName().equals("invoke")) { a.run(args[0]); return unit(); }
                return basic(p, m, args);
            }
        });
    }

    static Object fn2(final Act2 a) throws Exception {
        Class<?> f = Class.forName("kotlin.jvm.functions.Function2");
        return Proxy.newProxyInstance(f.getClassLoader(), new Class<?>[]{f}, new InvocationHandler() {
            public Object invoke(Object p, Method m, Object[] args) throws Throwable {
                if (m.getName().equals("invoke")) { a.run(Boolean.TRUE.equals(args[1])); return unit(); }
                return basic(p, m, args);
            }
        });
    }

    private static Object basic(Object p, Method m, Object[] args) {
        String n = m.getName();
        if (n.equals("hashCode")) return System.identityHashCode(p);
        if (n.equals("equals")) return p == args[0];
        if (n.equals("toString")) return "MqttUiFn";
        return null;
    }
    public static void populateWeb(Object page,View root){nativePage(page,root,"Web control");}

    public static void populateManagement(Object page,View root){nativePage(page,root,"Management");}

    private static void nativePage(Object page,View root,String label){
        try {
            TextView title=root.findViewById(0x7f0a045b);
            if(title!=null)title.setText(label);
            LinearLayout list=root.findViewById(0x7f0a038f);
            list.removeAllViews();
            MqttUi ui=new MqttUi(root.getContext(),list,page);
            if(label.equals("Web control"))ui.web(root);
            else if(label.equals("System apps"))ui.systemList();
            else if(label.equals("Outdoor weather"))ui.weather();
            else if(label.equals("AI sound"))ui.sound();
            else if(label.equals("Projector health"))ui.health();
            else {
                ui.nav("MQTT & Home Assistant","com.jmgo.setting.recovery.MqttCfg",0x7f0a093e,3);
                ui.nav("Projector health","com.jmgo.setting.recovery.HealthProCfg",0xfe1204,3);
                ui.button("DLP diagnostics",()->"",()->com.jmgo.setting.diagnostics.Dlp.show(root));
                android.content.SharedPreferences pref=LocalServer.options(ui.ctx);
                ui.button("HCFR direct",()->sentence(pref.getString("hcfr_pc","").isEmpty()?"not set":pref.getString("hcfr_pc","")),()->{
                    ui.ask("HCFR computer IPv4",pref.getString("hcfr_pc",""),InputType.TYPE_CLASS_TEXT,value->{
                        try{PGenerator.pc(value.trim());pref.edit().putString("hcfr_pc",value.trim()).apply();ui.refresh();}
                        catch(Exception ignored){}
                        root.postDelayed(()->{if(root.isShown())Hcfr.direct(root,value);},250);
                    });
                });
                ui.button("HCFR bridge",()->"",()->Hcfr.start(root));
            }
            ui.focusFirst(root);
        } catch(Exception e){android.util.Log.w("SettingPro","Page unavailable",e);}
    }

    public static void manageApps(Object page,LinearLayout list){
        try{
            MqttUi ui=new MqttUi(list.getContext(),list,page);
            ui.nav("System apps","com.jmgo.setting.recovery.SystemAppsProCfg",0xfe1201,3);
            ui.button("Clear all app caches",()->"",()->AppActions.ask(list,null,AppActions.Action.CACHE));
        }catch(Exception e){android.util.Log.w("Apps","List",e);}
    }
    public static void managePermissions(Object page,LinearLayout list,String pkg){
        try{
            MqttUi ui=new MqttUi(list.getContext(),list,page);
            android.content.pm.PackageManager pm=ui.ctx.getPackageManager();
            android.content.pm.ApplicationInfo a=pm.getApplicationInfo(pkg,0);
            android.content.Intent lean=pm.getLeanbackLaunchIntentForPackage(pkg);
            android.content.Intent launch=lean!=null?lean:pm.getLaunchIntentForPackage(pkg);
            if(launch!=null)ui.button("Open",()->"",()->ui.launch(launch));
            if(a.manageSpaceActivityName!=null)ui.button("Manage storage",()->"",()->ui.launch(new android.content.Intent().setClassName(pkg,a.manageSpaceActivityName)));
            if((a.flags&129)==0&&a.uid!=android.os.Process.myUid()){
                for(AppActions.Action op:new AppActions.Action[]{AppActions.Action.DATA,AppActions.Action.REMOVE})
                    ui.button(op.label,()->"",()->AppActions.ask(list,a,op));
            }
        }catch(Exception e){android.util.Log.w("Apps","Package unavailable",e);}
    }
    private void launch(android.content.Intent intent){
        try{ctx.startActivity(intent.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK));}
        catch(RuntimeException e){android.widget.Toast.makeText(ctx,"App unavailable",0).show();}
    }
    private void systemList()throws Exception{
        android.content.pm.PackageManager pm=ctx.getPackageManager();
        List<android.content.pm.ApplicationInfo> apps=pm.getInstalledApplications(0);
        java.util.Collections.sort(apps,new android.content.pm.ApplicationInfo.DisplayNameComparator(pm));
        for(android.content.pm.ApplicationInfo a:apps)if((a.flags&1)!=0){
            String name=shortName(a.loadLabel(pm).toString());
            android.content.Intent lean=pm.getLeanbackLaunchIntentForPackage(a.packageName);
            android.content.Intent i=lean!=null?lean:pm.getLaunchIntentForPackage(a.packageName);
            button(name,()->i==null?"":"Open",()->{
                if(i==null)android.widget.Toast.makeText(ctx,a.packageName,0).show();
                else launch(i);
            });
        }
    }
    private static String shortName(String label){
        return label.length()>24?label.substring(0,23)+"…":label;
    }
    private static final String WEATHER="com.jmgo.setting.recovery.OutdoorWeather";
    private static final String PREF="jmgo_weather_v1";
    public static void populateSystemApps(Object p,View v){nativePage(p,v,"System apps");}
    public static void populateWeather(Object p,View v){nativePage(p,v,"Outdoor weather");}
    public static void populateAudioAI(Object p,View v){nativePage(p,v,"AI sound");}

    private static java.lang.ref.WeakReference<List<View>> audio=new java.lang.ref.WeakReference<>(null);
    private static void entry(Object page,LinearLayout root,String label,String cls,int id,int pos,List<View> children)throws Exception{
        Context c=root.getContext();
        Object row=Class.forName(CI).getConstructor(Context.class).newInstance(c);
        Rf.call(row,"buildButton","button",label,null,fn1i(item->{
            try{
                if(children!=null)audio=new java.lang.ref.WeakReference<>(children);
                Object sub=Class.forName("com.jmgo.setting.recovery."+cls+"ProCfg").getConstructor(Context.class).newInstance(c);
                Rf.scall("com.jmgo.setting.recovery.CustomMenuNavigation","openSecondLevel",page,item,sub,id);
            }catch(Exception e){android.util.Log.w("Settings","Page",e);}
        }));
        Rf.scall("com.jmgo.setting.utils.ViewExtKt","addConfigItem",root,row);
        View v=(View)row;
        root.removeView(v);root.addView(v,Math.min(pos,root.getChildCount()));
        if(children==null){
            Runnable sync=()->{try{Rf.call(row,"setValueString",shortName(c.getSharedPreferences(PREF,0).getString("city","Paris")));}catch(Exception ignored){}};
            sync.run();
            v.getViewTreeObserver().addOnGlobalFocusChangeListener((old,next)->{if(next==v)sync.run();});
        }
    }
    public static void firstApplicationRow(View root){
        if(!(root instanceof LinearLayout))return;
        LinearLayout l=(LinearLayout)root;
        View row=l.findViewById(0x7f0a06f5);
        if(row!=null && l.indexOfChild(row)>1){
            l.removeView(row);
            l.addView(row,1); // Keep the original 20 dp header spacer.
        }
    }
    public static void weatherEntry(Object page,View root){
        try{entry(page,(LinearLayout)root,"Outdoor weather","Weather",0xfe1202,2,null);}
        catch(Exception e){android.util.Log.w("Weather","Entry",e);}
    }
    public static void soundEntry(Object page,View root){
        if(!(root instanceof LinearLayout))return;
        LinearLayout l=(LinearLayout)root;List<View> rows=new ArrayList<>();
        for(int i=0;i<l.getChildCount();i++){
            View v=l.getChildAt(i);
            if(String.valueOf(v.getTag()).startsWith("settings_plus_ai_")||Menu112.title(v).startsWith("ai "))rows.add(v);
        }
        if(rows.isEmpty())return;
        try{
            entry(page,l,"AI sound","AudioAI",0xfe1203,l.indexOfChild(rows.get(0)),rows);
            for(View v:rows)l.removeView(v);
        }catch(Exception e){android.util.Log.w("Audio","Entry",e);}
    }
    private void sound()throws Exception{
        List<View> rows=audio.get();
        if(rows!=null)for(View v:rows){
            if(v.getParent() instanceof ViewGroup)((ViewGroup)v.getParent()).removeView(v);
            if(firstItem==null)firstItem=v;
            group.addView(v);
        }
    }
    private void weather()throws Exception{
        android.content.SharedPreferences prefs=ctx.getSharedPreferences(PREF,0);
        button("City",()->shortName(prefs.getString("city","Paris")),()->ask("Search for a city","",InputType.TYPE_CLASS_TEXT,this::search));
        String[] providers={"Open-Meteo","MET Norway"};
        Index provider=()->"MET Norway".equals(prefs.getString("provider","Open-Meteo"))?1:0;
        choice("Provider",()->providers[provider.get()],providers,provider,i->{
            prefs.edit().putString("provider",providers[i]).apply();
            reloadWeather();
        },0xfe1206,3);
        button("Refresh weather",()->"",this::reloadWeather);
    }
    private void reloadWeather(){
        ctx.getSharedPreferences(PREF,0).edit().putLong("attempt",0).apply();
        try{Rf.scall(WEATHER,"repaint",ctx);Rf.scall(WEATHER,"refresh",ctx);}catch(Exception ignored){}
        refresh();
    }
    private int searchId;
    private void search(String key){
        if(key.trim().length()<2)return;
        final int request=++searchId;
        android.widget.Toast.makeText(ctx,"Searching…",0).show();
        new Thread(()->{
            org.json.JSONArray hits=null;
            try{
                java.net.URL url=new java.net.URL("https://geocoding-api.open-meteo.com/v1/search?count=6&language=en&name="+java.net.URLEncoder.encode(key.trim(),"UTF-8"));
                java.net.URLConnection conn=url.openConnection();conn.setConnectTimeout(5000);conn.setReadTimeout(6000);
                try(java.util.Scanner in=new java.util.Scanner(conn.getInputStream(),"UTF-8")){
                    hits=new org.json.JSONObject(in.useDelimiter("\\A").next()).optJSONArray("results");
                }
            }catch(Exception ignored){}
            org.json.JSONArray found=hits;
            main.post(()->{
                if(request!=searchId||!group.isAttachedToWindow())return;
                try{
                    while(group.getChildCount()>3)group.removeViewAt(3);
                    while(refreshers.size()>3)refreshers.remove(3);
                    if(found==null||found.length()==0){android.widget.Toast.makeText(ctx,"No results or connection",0).show();return;}
                    for(int i=0;i<found.length();i++){
                        org.json.JSONObject place=found.getJSONObject(i);
                        String city=place.getString("name");
                        button(shortName(city+" · "+place.optString("admin1","")),()->place.optString("country_code",""),()->{
                            ctx.getSharedPreferences(PREF,0).edit().putString("city",city)
                                .putString("lat",place.optString("latitude")).putString("lon",place.optString("longitude")).apply();
                            reloadWeather();giveFocus();
                        });
                    }
                    group.getChildAt(3).requestFocus();
                }catch(Exception e){android.util.Log.w("Weather","Selection",e);}
            });
        },"JMGO-City").start();
    }
    public static void populateHealth(Object p,View v){nativePage(p,v,"Projector health");}
    private static final class Reading {volatile String text="…";}
    private long nextHealth;
    private void health()throws Exception{
        Reading age=new Reading();
        List<Ent> list=new ArrayList<>();
        List<Reading> readings=new ArrayList<>();
        info("Last reading",()->age.text);
        for(Ent e:Ent.ALL)if(e.group.equals("health")&&!e.key.equals("sample_age")){
            Reading reading=new Reading();
            list.add(e);readings.add(reading);
            info(e.name,()->reading.text);
        }
        // Why the app or the projector stopped last time, kept across a power cut.
        String[] kept={"…","…","…","…"};
        Act read=()->{
            long now=android.os.SystemClock.elapsedRealtime();
            if(now<nextHealth){android.widget.Toast.makeText(ctx,"Read again in "+((nextHealth-now+999)/1000)+" s",0).show();return;}
            nextHealth=now+10000;
            new Thread(()->{
                Sources source=new Sources(ctx.getApplicationContext(),svc);
                long stamp=source.monitor().optLong("ts",0);
                age.text=stamp>0?Math.max(0,System.currentTimeMillis()/1000-stamp)+" s ago":"No data";
                for(int i=0;i<list.size();i++){
                    Ent e=list.get(i);
                    String value=null;
                    try{value=source.read(e);}catch(Exception ignored){}
                    readings.get(i).text=value==null?"—":value.equals("ON")?"Yes":value.equals("OFF")?"No":e.unit==null?value:value+" "+e.unit;
                }
                String[] fresh={com.jmgo.setting.diagnostics.Stability.appMemory(),com.jmgo.setting.diagnostics.Stability.freeMemory(),
                    com.jmgo.setting.diagnostics.Stability.restart(),com.jmgo.setting.diagnostics.Stability.stop()};
                for(int i=0;i<4;i++)kept[i]=fresh[i]==null?"—":fresh[i];
                main.post(this::refresh);
            },"JMGO-Health").start();
        };
        String[] names={"App memory","Free memory","Last sudden restart","Last app stop"};
        for(int i=0;i<4;i++){int n=i;info(names[i],()->kept[n],()->android.widget.Toast.makeText(ctx,kept[n],1).show());}
        button("Refresh",()->"",read);
        button("Reset cooling reference",()->"",()->AppActions.confirm(group,"Reset cooling reference",
            "Do this after cleaning or moving the projector. The app learns again over ten evenings. Laser hours are kept.",
            ()->{com.jmgo.setting.diagnostics.LaserWear.resetCooling();nextHealth=0;read.run();}));
        read.run();
    }
    private void web(View root)throws Exception{
        android.content.SharedPreferences pref=LocalServer.options(ctx);
        toggle("Web control",pref.getBoolean("on",false),v->LocalServer.set(ctx,"on",v));
        toggle("Read only",pref.getBoolean("read",true),v->LocalServer.set(ctx,"read",v));
        toggle("File manager",pref.getBoolean("files",true),v->LocalServer.set(ctx,"files",v));
        info("Address",LocalServer::url);
        info("Pairing code",LocalServer::code);
        info("Connection",LocalServer::state,()->android.widget.Toast.makeText(ctx,LocalServer.status(),1).show());
        button("New pairing code",()->"",()->LocalServer.restart(ctx));
        button("Forget paired devices",()->"",()->AppActions.confirm(root,"Forget devices","Every paired phone and computer will need a new pairing code.",
            ()->{LocalServer.stop();Pairing.revoke(ctx);LocalServer.restart(ctx);}));
        info("Security",()->"HTTP, private LAN only",()->android.widget.Toast.makeText(ctx,"Unencrypted connection. Do not forward port 8787.",1).show());
        root.post(new Runnable(){public void run(){
            if(!root.isAttachedToWindow())return;
            refresh();root.postDelayed(this,1500);
        }});
    }
}
