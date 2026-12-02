.class public final Lcom/jmgo/setting/recovery/RecentAppsLauncher;
.super Ljava/lang/Object;
.source "RecentAppsLauncher.java"


# static fields
.field private static final ACTION:Ljava/lang/String; = "OPEN_RECENTS"

.field private static final SWITCHER:Landroid/content/ComponentName;

.field private static final TAG:Ljava/lang/String; = "JMGO_RecentApps"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 14
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.jmgo.recentstask"

    const-string v2, "com.jmgo.recentstask.RecentTaskActivity"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/jmgo/setting/recovery/RecentAppsLauncher;->SWITCHER:Landroid/content/ComponentName;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dispatch(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .line 58
    invoke-static {p1}, Lcom/jmgo/setting/recovery/RecentAppsLauncher;->isAction(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 59
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->isConnected()Z

    move-result p1

    const-string v0, "JMGO_RecentApps"

    if-eqz p1, :cond_1

    .line 60
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->toggle(Landroid/content/Context;)V

    .line 61
    const-string p0, "N5S_ACCESSIBILITY_OVERLAY_TOGGLE"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 64
    :cond_1
    const-string p1, "N5S_RECENTS_OVERLAY_UNAVAILABLE_NATIVE_FALLBACK"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RecentAppsLauncher;->open(Landroid/content/Context;)Z

    .line 67
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static dispatchNativeBrightness(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 11

    .line 24
    const-string v0, "JMGO_RecentApps"

    const-string v1, "BRIGHTNESS_UP"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 25
    const-string v2, "BRIGHTNESS_DOWN"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 26
    const-string v3, "OPEN_NATIVE_BRIGHTNESS"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 27
    const/4 v4, 0x0

    if-nez v1, :cond_0

    if-nez v2, :cond_0

    if-nez v3, :cond_0

    return v4

    .line 28
    :cond_0
    const/4 v5, 0x1

    if-nez p0, :cond_1

    return v5

    .line 29
    :cond_1
    if-nez v1, :cond_2

    if-eqz v2, :cond_3

    :cond_2
    invoke-static {}, Lcom/jmgo/setting/recovery/QuickFeedback;->suppressNativeBrightnessTopOverlay()V

    .line 31
    :cond_3
    :try_start_0
    new-instance v6, Landroid/content/Intent;

    const-string v7, "android.settings.DLP_LUMINANCE"

    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 32
    const-string v7, "com.jmgo.setting.SettingService"

    invoke-virtual {v6, p0, v7}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 33
    const/16 v7, 0xdd

    const/16 v8, 0xdc

    if-nez v1, :cond_4

    if-eqz v2, :cond_6

    .line 36
    :cond_4
    const-string v9, "keycode"

    if-eqz v1, :cond_5

    move v10, v7

    goto :goto_0

    :cond_5
    move v10, v8

    :goto_0
    invoke-virtual {v6, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 37
    const-string v9, "clone_quick_panel"

    invoke-virtual {v6, v9, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 40
    const-string v9, "jmgo_quick_brightness_key_20261031"

    invoke-virtual {v6, v9, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 42
    :cond_6
    invoke-virtual {p0, v6}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object v6

    .line 43
    if-eqz v6, :cond_a

    .line 44
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "V94_NATIVE_BRIGHTNESS action="

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, " keycode="

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 45
    if-eqz v1, :cond_7

    goto :goto_1

    :cond_7
    if-eqz v2, :cond_8

    move v7, v8

    goto :goto_1

    :cond_8
    const/4 v7, -0x1

    :goto_1
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " autoDismiss="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez v3, :cond_9

    move v4, v5

    :cond_9
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 44
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    goto :goto_2

    .line 43
    :cond_a
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "JMGO SettingService not started"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    :catchall_0
    move-exception v1

    .line 47
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Native JMGO brightness quick action unavailable: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 48
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s541:Ljava/lang/String;

    invoke-static {p0, p1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 50
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 52
    :goto_2
    return v5
.end method

.method public static isAction(Ljava/lang/String;)Z
    .locals 1

    .line 55
    const-string v0, "OPEN_RECENTS"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static open(Landroid/content/Context;)Z
    .locals 5

    .line 71
    const-string v0, "JMGO_RecentApps"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    .line 74
    :cond_0
    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    sget-object v4, Lcom/jmgo/setting/recovery/RecentAppsLauncher;->SWITCHER:Landroid/content/ComponentName;

    invoke-virtual {v3, v4, v1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    .line 75
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    .line 76
    sget-object v4, Lcom/jmgo/setting/recovery/RecentAppsLauncher;->SWITCHER:Landroid/content/ComponentName;

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 77
    const/high16 v4, 0x10000000

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 78
    const-string v4, "longpress_launch_navigation"

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 79
    invoke-virtual {p0, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 80
    const-string v3, "OEM_RECENTS_START"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 81
    return v2

    .line 85
    :catch_0
    move-exception v3

    .line 86
    const-string v4, "OEM_RECENTS_FAILED"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    .line 82
    :catch_1
    move-exception v3

    goto :goto_0

    :catch_2
    move-exception v3

    goto :goto_0

    :catch_3
    move-exception v3

    .line 84
    :goto_0
    const-string v4, "OEM_RECENTS_UNAVAILABLE"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 87
    nop

    .line 92
    :goto_1
    :try_start_1
    invoke-static {}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->requestSystemRecents()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 93
    const-string v3, "ANDROID_RECENTS_GLOBAL_ACTION_ACCEPTED"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_4

    .line 94
    return v2

    .line 98
    :cond_1
    goto :goto_2

    .line 96
    :catch_4
    move-exception v2

    .line 97
    const-string v3, "ANDROID_RECENTS_GLOBAL_ACTION_FAILED"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 99
    :goto_2
    const-string v2, "RECENTS_UNSUPPORTED_BY_OEM_AND_ANDROID"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s542:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 101
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 102
    return v1
.end method
