.class public final Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras;
.super Ljava/lang/Object;
.source "SettingsPlusSystemExtras.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "JMGO_SYSTEM_3827"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachSystemPage(Landroid/view/View;)V
    .locals 14

    .line 17
    const-string v0, "addConfigItem"

    const-string v1, "com.jmgo.setting.utils.ViewExtKt"

    const-string v2, "JMGO_SYSTEM_3827"

    instance-of v3, p0, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_3

    const-string v3, "KD11CN"

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_2

    .line 18
    :cond_0
    move-object v3, p0

    check-cast v3, Landroid/widget/LinearLayout;

    .line 19
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 21
    const/4 v4, 0x0

    :goto_0
    :try_start_0
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v6, "settingsplus_3827_adb5558"

    if-ge v4, v5, :cond_2

    .line 22
    :try_start_1
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    return-void

    .line 21
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 24
    :cond_2
    const-string v4, "com.jmgo.setting.widget.ConfigItem"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 25
    const-string v5, "kotlin.jvm.functions.Function2"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 26
    const-string v7, "kotlin.Unit"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    const-string v8, "INSTANCE"

    invoke-virtual {v7, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 27
    const-class v9, Landroid/content/Context;

    filled-new-array {v9}, [Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v9

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    .line 28
    invoke-virtual {v9, v6}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 29
    const-string v6, "setChecked"

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v10}, [Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v4, v6, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 31
    invoke-virtual {v5}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v10

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v11

    new-instance v12, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda0;

    invoke-direct {v12, p0, v6, v9, v7}, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/reflect/Method;Landroid/view/View;Ljava/lang/Object;)V

    invoke-static {v10, v11, v12}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v10

    .line 76
    const-string v11, "buildToggle"

    const-class v12, Ljava/lang/String;

    const-class v13, Ljava/lang/String;

    filled-new-array {v12, v13, v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v11, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    const-string v11, "toggle"

    sget-object v12, Lcom/jmgo/setting/plus/Tr;->s657:Ljava/lang/String;

    invoke-static/range {v12 .. v12}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    filled-new-array {v11, v12, v10}, [Ljava/lang/Object;

    move-result-object v10

    .line 77
    invoke-virtual {v5, v9, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    invoke-static {p0}, Lcom/jmgo/setting/recovery/WirelessAdb5558;->isEnabled(Landroid/content/Context;)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v6, v9, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-class v6, Landroid/widget/LinearLayout;

    filled-new-array {v6, v4}, [Ljava/lang/Class;

    move-result-object v6

    .line 80
    invoke-virtual {v5, v0, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    filled-new-array {v3, v9}, [Ljava/lang/Object;

    move-result-object v6

    .line 81
    invoke-virtual {v5, v8, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ADB_ROW_ATTACHED enabled="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {p0}, Lcom/jmgo/setting/recovery/WirelessAdb5558;->isEnabled(Landroid/content/Context;)Z

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    const-class v5, Landroid/content/Context;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    .line 84
    const-string v6, "settingsplus_3830_diagnostics"

    invoke-virtual {v5, v6}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 85
    const-string v6, "kotlin.jvm.functions.Function1"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 86
    invoke-virtual {v6}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v9

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v10

    new-instance v11, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda1;

    invoke-direct {v11, p0, v7}, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    invoke-static {v9, v10, v11}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v7

    .line 97
    const-string v9, "buildButtonSubTitle"

    const-class v10, Ljava/lang/String;

    const-class v11, Ljava/lang/String;

    const-class v12, Ljava/lang/String;

    const-class v13, Ljava/lang/String;

    filled-new-array {v10, v11, v12, v13, v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v4, v9, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    const-string v9, "button"

    sget-object v10, Lcom/jmgo/setting/plus/Tr;->s658:Ljava/lang/String;

    invoke-static/range {v10 .. v10}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    sget-object v11, Lcom/jmgo/setting/plus/Tr;->s659:Ljava/lang/String;

    invoke-static/range {v11 .. v11}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    filled-new-array {v9, v10, v11, v8, v7}, [Ljava/lang/Object;

    move-result-object v7

    .line 99
    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v6, Landroid/widget/LinearLayout;

    filled-new-array {v6, v4}, [Ljava/lang/Class;

    move-result-object v4

    .line 103
    invoke-virtual {v1, v0, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v1

    .line 104
    invoke-virtual {v0, v8, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    const-string v0, "ui"

    const-string v1, "system_page"

    const-string v3, "attached"

    invoke-static {p0, v0, v1, v3}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 109
    goto :goto_1

    .line 106
    :catchall_0
    move-exception v0

    .line 107
    const-string v1, "system"

    const-string v3, "attach"

    invoke-static {p0, v1, v3, v0}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->failure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 108
    const-string p0, "ADB_ROW_ATTACH_FAILED"

    invoke-static {v2, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 110
    :goto_1
    return-void

    .line 17
    :cond_3
    :goto_2
    return-void
.end method

.method static synthetic lambda$attachSystemPage$0(Landroid/content/Context;Ljava/lang/reflect/Method;Landroid/view/View;)V
    .locals 3

    .line 51
    const-string v0, "JMGO_SYSTEM_3827"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/WirelessAdb5558;->enable(Landroid/content/Context;)Z

    move-result v1

    .line 52
    :try_start_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, p2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string p2, "CHECKED_RESULT"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 53
    :goto_0
    if-eqz v1, :cond_0

    .line 54
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s660:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 55
    :cond_0
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s661:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_1
    nop

    .line 53
    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 56
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 57
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "OWNER_ENABLE_RESULT "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    return-void
.end method

.method static synthetic lambda$attachSystemPage$1(Ljava/lang/reflect/Method;Landroid/view/View;Landroid/content/Context;)V
    .locals 1

    .line 60
    const-string v0, "JMGO_SYSTEM_3827"

    :try_start_0
    invoke-static {p2}, Lcom/jmgo/setting/recovery/WirelessAdb5558;->isEnabled(Landroid/content/Context;)Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 61
    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "CHECKED_CANCEL"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 62
    :goto_0
    const-string p0, "OWNER_CANCELLED_ADB_5558"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    return-void
.end method

.method static synthetic lambda$attachSystemPage$2(Landroid/content/Context;Ljava/lang/reflect/Method;Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 33
    const-string v0, "invoke"

    invoke-virtual {p5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 42
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 33
    if-eqz v0, :cond_3

    .line 34
    if-eqz p6, :cond_0

    array-length p4, p6

    if-le p4, v1, :cond_0

    sget-object p4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aget-object p5, p6, v1

    invoke-virtual {p4, p5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_0

    move p4, v1

    goto :goto_0

    :cond_0
    move p4, v2

    .line 35
    :goto_0
    const-string p5, "JMGO_SYSTEM_3827"

    if-nez p4, :cond_1

    .line 36
    invoke-static {p0}, Lcom/jmgo/setting/recovery/WirelessAdb5558;->disable(Landroid/content/Context;)V

    .line 37
    :try_start_0
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    const-string p2, "CHECKED_FALSE"

    invoke-static {p5, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 38
    :goto_1
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s662:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 39
    const-string p0, "OWNER_DISABLED_ADB_5558"

    invoke-static {p5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    return-object p3

    .line 42
    :cond_1
    :try_start_1
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p4

    const-string p6, "REVERT_PRE_CONFIRM"

    invoke-static {p5, p6, p4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 43
    :goto_2
    new-instance v6, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda2;

    invoke-direct {v6, p0, p1, p2}, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;Ljava/lang/reflect/Method;Landroid/view/View;)V

    new-instance v8, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda3;

    invoke-direct {v8, p1, p2, p0}, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda3;-><init>(Ljava/lang/reflect/Method;Landroid/view/View;Landroid/content/Context;)V

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s657:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s663:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s664:Ljava/lang/String;

    invoke-static/range {v5 .. v5}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s72:Ljava/lang/String;

    invoke-static/range {v7 .. v7}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object v2, p2

    invoke-static/range {v2 .. v8}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->show(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)Z

    move-result p4

    .line 65
    if-nez p4, :cond_2

    .line 66
    :try_start_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/WirelessAdb5558;->isEnabled(Landroid/content/Context;)Z

    move-result p4

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    filled-new-array {p4}, [Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p1

    .line 67
    :goto_3
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s665:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 68
    const-string p0, "ADB_5558_POPUP_NOT_SHOWN"

    invoke-static {p5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    :cond_2
    return-object p3

    .line 72
    :cond_3
    const-string p0, "hashCode"

    invoke-virtual {p5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-static {p4}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 73
    :cond_4
    const-string p0, "equals"

    invoke-virtual {p5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    if-eqz p6, :cond_5

    array-length p0, p6

    if-lez p0, :cond_5

    aget-object p0, p6, v2

    if-ne p4, p0, :cond_5

    goto :goto_4

    :cond_5
    move v1, v2

    :goto_4
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 74
    :cond_6
    const-string p0, "Settings+ ADB 5558 toggle"

    return-object p0
.end method

.method static synthetic lambda$attachSystemPage$3(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 88
    const-string v0, "invoke"

    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 89
    const-string p2, "diagnostics_button"

    const-string p3, "clicked"

    const-string p4, "ui"

    invoke-static {p0, p4, p2, p3}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->sendOneTap(Landroid/content/Context;)V

    .line 91
    return-object p1

    .line 93
    :cond_0
    const-string p0, "hashCode"

    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 94
    :cond_1
    const-string p0, "equals"

    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x0

    if-eqz p4, :cond_2

    array-length p1, p4

    if-lez p1, :cond_2

    aget-object p1, p4, p0

    if-ne p2, p1, :cond_2

    const/4 p0, 0x1

    :cond_2
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 95
    :cond_3
    const-string p0, "Settings+ Diagnostics"

    return-object p0
.end method
