.class public final Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;
.super Ljava/lang/Object;
.source "SettingsButtonOverrideController.java"


# static fields
.field private static bindingCheckScheduled:Z

.field private static serviceConnected:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isEnabled(Landroid/content/Context;)Z
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "enabled_accessibility_services"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "com.jmgo.setting.clone/com.jmgo.setting.recovery.SettingsButtonAccessibilityService"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isRequested(Landroid/content/Context;)Z
    .locals 5

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->migrateModes(Landroid/content/Context;)V

    const-string v0, "setting_config"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "LEGACY"

    const-string v3, "settings_short_605_mode"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v3, "settings_long_605_mode"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->hasInterceptActions(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method private static migrateModes(Landroid/content/Context;)V
    .locals 5

    const-string v0, "setting_config"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "settings_button_modes_migrated_v1"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v2, "settings_button_override_requested"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->isEnabled(Landroid/content/Context;)Z

    move-result v3

    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "settings_button_modes_migrated_v1"

    const/4 v4, 0x1

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "settings_short_605_mode"

    if-eqz v3, :cond_1

    const-string v3, "COMPACT"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    goto :goto_1

    :cond_1
    const-string v3, "LEGACY"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "settings_long_605_mode"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_2
    return-void
.end method

.method public static repairBinding(Landroid/content/Context;)V
    .locals 4

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->bindingCheckScheduled:Z

    sget-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->serviceConnected:Z

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->isRequested(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->requestState(Landroid/content/Context;Z)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->requestState(Landroid/content/Context;Z)V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/jmgo/setting/recovery/SettingsButtonOverrideReenableRunnable;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideReenableRunnable;-><init>(Landroid/content/Context;)V

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static requestRepairEnable(Landroid/content/Context;)V
    .locals 1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->isRequested(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->requestState(Landroid/content/Context;Z)V

    :cond_0
    return-void
.end method

.method private static requestState(Landroid/content/Context;Z)V
    .locals 3

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "action.jmgo.request.accessibility.service"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "compontentNameStr"

    const-string v2, "com.jmgo.setting.clone/com.jmgo.setting.recovery.SettingsButtonAccessibilityService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "enabled"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "JMGOSettingsButton"

    const-string v2, "Unable to change accessibility service state"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static restoreRequestedState(Landroid/content/Context;)V
    .locals 4

    if-eqz p0, :cond_2

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->isRequested(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->requestState(Landroid/content/Context;Z)V

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->requestState(Landroid/content/Context;Z)V

    :cond_1
    sget-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->bindingCheckScheduled:Z

    if-nez v0, :cond_2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->bindingCheckScheduled:Z

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/jmgo/setting/recovery/SettingsButtonOverrideBindingCheckRunnable;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideBindingCheckRunnable;-><init>(Landroid/content/Context;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    :goto_0
    return-void
.end method

.method private static saveRequested(Landroid/content/Context;Z)V
    .locals 3

    const-string v0, "setting_config"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "settings_button_override_requested"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static setServiceConnected(Z)V
    .locals 1

    sput-boolean p0, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->serviceConnected:Z

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->bindingCheckScheduled:Z

    :cond_0
    return-void
.end method

.method public static syncForModes(Landroid/content/Context;)V
    .locals 2

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->isRequested(Landroid/content/Context;)Z

    move-result v0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->saveRequested(Landroid/content/Context;Z)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->isEnabled(Landroid/content/Context;)Z

    move-result v1

    if-eq v0, v1, :cond_0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->requestState(Landroid/content/Context;Z)V

    :cond_0
    return-void
.end method
