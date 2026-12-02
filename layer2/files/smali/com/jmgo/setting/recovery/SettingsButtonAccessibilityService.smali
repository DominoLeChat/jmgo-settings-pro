.class public final Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "SettingsButtonAccessibilityService.java"


# static fields
.field private static lastCustomAction:Ljava/lang/String;

.field private static lastCustomKeyAt:J

.field private static lastRedirectAt:J

.field private static longPressHandled:Z

.field private static settingsKeyPressed:Z

.field private static stockBypassLatched:Z

.field private static stockBypassRequestedAt:J

.field private static stockBypassWindowSeen:Z

.field private static stockFirstSeenAt:J

.field private static stockWindowLatched:Z


# instance fields
.field private dialogStateReceiver:Landroid/content/BroadcastReceiver;

.field private longPressRunnable:Ljava/lang/Runnable;

.field private pollHandler:Landroid/os/Handler;

.field private poller:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    return-void
.end method

.method public static allowStockSettings()V
    .locals 2

    invoke-static {}, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->reset()V

    invoke-static {}, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->clearExpected()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassRequestedAt:J

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassLatched:Z

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassWindowSeen:Z

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockFirstSeenAt:J

    return-void
.end method

.method private dismissStockOverlay()V
    .locals 4

    invoke-static {}, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->allowDismiss()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "JMGOSettingsButton"

    const-string v1, "3825: blocked unowned factory-window dismissal"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.jmgo.setting.x"

    const-string v2, "com.jmgo.setting.DashboardService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "JMGOSettingsButton"

    const-string v2, "Unable to stop stock Settings dashboard"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SETTINGS_DISMISS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.jmgo.setting.x"

    const-string v2, "com.jmgo.setting.SettingService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    move-exception v0

    const-string v1, "JMGOSettingsButton"

    const-string v2, "Unable to dismiss legacy stock Settings overlay"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private dispatchLong605(Z)V
    .locals 4

    const-string v0, "setting_config"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "settings_long_605_mode"

    const-string v3, "LEGACY"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "NONE"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    :cond_0
    const-string v2, "COMPACT"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->launchClone(Z)V

    return-void

    :cond_1
    const-string v2, "FULL_SETTINGS"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->launchFullSettingsLong605()V

    return-void

    :cond_2
    const-string v2, "QUICK_ACTION"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v0, "settings_long_605_package"

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->executeConfiguredQuick605(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_3
    const-string v1, "APP"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->launchConfiguredLong605App()Z

    move-result v0

    if-nez v0, :cond_5

    :cond_4
    :goto_0
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->launchLegacySettingsLong605(Z)V

    :cond_5
    return-void
.end method

.method private dispatchShort605(Z)V
    .locals 4

    const-string v0, "setting_config"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "settings_short_605_mode"

    const-string v3, "LEGACY"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "NONE"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    :cond_0
    const-string v2, "COMPACT"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->launchClone(Z)V

    return-void

    :cond_1
    const-string v2, "FULL_SETTINGS"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->launchFullSettingsLong605()V

    return-void

    :cond_2
    const-string v2, "QUICK_ACTION"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v0, "settings_short_605_package"

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->executeConfiguredQuick605(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_3
    const-string v1, "APP"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->launchConfiguredShort605App()Z

    move-result v0

    if-nez v0, :cond_5

    :cond_4
    :goto_0
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->launchLegacySettingsShort605(Z)V

    :cond_5
    return-void
.end method

.method private executeConfiguredQuick605(Ljava/lang/String;)Z
    .locals 5

    const-string v0, "setting_config"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, ""

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isInterceptAction(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sput-wide v2, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->lastRedirectAt:J

    const/4 v2, 0x1

    sput-boolean v2, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dismissStockOverlay()V

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->executeAction(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_0
    return v1
.end method

.method private getStockCustomAction()Ljava/lang/String;
    .locals 8

    invoke-static {}, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->peekExpectedSettingsAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/app/ActivityManager;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/app/ActivityManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v0, v0, Landroid/app/TaskInfo;->baseIntent:Landroid/content/Intent;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, "com.jmgo.action.CUSTOM_APP_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    :cond_1
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->getStockCustomActionFromWindow()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    return-object v0

    :cond_2
    sget-object v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->lastCustomAction:Ljava/lang/String;

    if-eqz v0, :cond_3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->lastCustomKeyAt:J

    sub-long v1, v1, v3

    const-wide/16 v3, 0x1388

    cmp-long v1, v1, v3

    if-gtz v1, :cond_3

    return-object v0

    :cond_3
    const/4 v0, 0x0

    return-object v0
.end method

.method private getStockCustomActionFromWindow()Ljava/lang/String;
    .locals 5

    invoke-static {}, Lcom/jmgo/setting/plus/Plus;->shouldInspectStockWindow()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/StockCustomPageDetector;->findAction(Landroid/accessibilityservice/AccessibilityService;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    if-eqz v0, :cond_4

    const-string v1, "com.jmgo.setting.x:id/title"

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByViewId(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u84dd\u8272"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v0, "com.jmgo.action.CUSTOM_APP_BLUE"

    return-object v0

    :cond_2
    const-string v1, "\u7eff\u8272"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v0, "com.jmgo.action.CUSTOM_APP_GREEN"

    return-object v0

    :cond_3
    const-string v1, "\u9ec4\u8272"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "com.jmgo.action.CUSTOM_APP_YELLOW"

    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    :cond_4
    const/4 v0, 0x0

    return-object v0
.end method

.method private getStockWindowKind()I
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v1, "com.jmgo.setting.x:id/dash_root"

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByViewId(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const-string v1, "com.jmgo.setting.x:id/general_app_button_detail_root"

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByViewId(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v0, 0x3

    return v0

    :cond_1
    const-string v1, "com.jmgo.setting.x:id/main_container"

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByViewId(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x2

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method private isOriginalSettingsLabel(Ljava/lang/CharSequence;)Z
    .locals 2

    if-eqz p1, :cond_1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "JmGoLuna"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private isOriginalSettingsLauncherClick(Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 4

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.jmgo.projengmenu"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "com.jmgo.launcher"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityRecord;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->isOriginalSettingsLabel(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityRecord;->getSource()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->isOriginalSettingsLabel(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->isOriginalSettingsLabel(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[JmGoLuna]"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "[\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430]"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    const/4 v0, 0x1

    return v0

    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method private launchClone(Z)V
    .locals 4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->lastRedirectAt:J

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    const/4 v3, 0x0

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->consumeExpectedSettingsAction()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->getStockCustomAction()Ljava/lang/String;

    move-result-object v3

    :cond_0
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dismissStockOverlay()V

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    :cond_1
    new-instance v0, Landroid/content/Intent;

    if-eqz p1, :cond_3

    move-object v1, v3

    if-nez v1, :cond_2

    const-string v1, "android.settings.SETTINGS"

    :cond_2
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "JMGOSettingsButton"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "com.jmgo.setting.clone"

    const-string v2, "com.jmgo.setting.MainActivityTest"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    :cond_3
    const-string v0, "OPEN_COMPACT"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->executeAction(Landroid/content/Context;Ljava/lang/String;)Z

    return-void

    :goto_0
    const v1, 0x14000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V

    const-string v0, "JMGOSettingsButton"

    const-string v1, "Opened localized Settings clone"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "JMGOSettingsButton"

    const-string v2, "Unable to open localized Settings clone"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private launchConfiguredLong605App()Z
    .locals 4

    const/4 v1, 0x0

    :try_start_0
    const-string v0, "setting_config"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "settings_long_605_package"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sput-wide v2, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->lastRedirectAt:J

    const/4 v2, 0x1

    sput-boolean v2, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dismissStockOverlay()V

    const v3, 0x14000000

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V

    return v2

    :cond_0
    return v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    const-string v2, "JMGOSettingsButton"

    const-string v3, "Unable to open configured LONG 605 app; using LEGACY"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method private launchConfiguredShort605App()Z
    .locals 4

    const/4 v1, 0x0

    :try_start_0
    const-string v0, "setting_config"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "settings_short_605_package"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sput-wide v2, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->lastRedirectAt:J

    const/4 v2, 0x1

    sput-boolean v2, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dismissStockOverlay()V

    const v3, 0x14000000

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V

    return v2

    :cond_0
    return v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    const-string v2, "JMGOSettingsButton"

    const-string v3, "Unable to open configured SHORT 605 app; using LEGACY"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method private launchFullSettingsLong605()V
    .locals 4

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->lastRedirectAt:J

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dismissStockOverlay()V

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.jmgo.setting.clone"

    const-string v2, "com.jmgo.setting.MainActivityTest"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const v1, 0x14000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "JMGOSettingsButton"

    const-string v2, "Unable to open full Settings for LONG 605"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private launchLegacySettingsLong605(Z)V
    .locals 4

    invoke-static {}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->allowStockSettings()V

    if-nez p1, :cond_0

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.jmgo.setting.x"

    const-string v2, "com.jmgo.setting.SettingService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.action.LONG_PRESS_MENU_KEY"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    const-string v0, "JMGOSettingsButton"

    const-string v1, "Opened original JMGO menu for captured LONG 605"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :cond_0
    const-string v0, "JMGOSettingsButton"

    const-string v1, "Keeping original JMGO menu for LONG 605"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catch_0
    move-exception v0

    const-string v1, "JMGOSettingsButton"

    const-string v2, "Unable to open original JMGO menu for captured LONG 605"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {p0}, Lcom/jmgo/setting/plus/Plus;->launchLegacySettingsFallback(Landroid/content/Context;)Z

    return-void
.end method

.method private launchLegacySettingsShort605(Z)V
    .locals 4

    invoke-static {}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->allowStockSettings()V

    if-nez p1, :cond_0

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.jmgo.setting.x"

    const-string v2, "com.jmgo.setting.DashboardService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.action.DASH_SETTING_KEY"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    const-string v0, "JMGOSettingsButton"

    const-string v1, "Opened original JMGO menu for captured SHORT 605"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :cond_0
    const-string v0, "JMGOSettingsButton"

    const-string v1, "Keeping original JMGO menu for SHORT 605"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catch_0
    move-exception v0

    const-string v1, "JMGOSettingsButton"

    const-string v2, "Unable to open original JMGO menu for captured SHORT 605"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private rememberCustomAppKey(Landroid/view/KeyEvent;)V
    .locals 3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0xba

    if-ne v0, v1, :cond_0

    const-string v0, "com.jmgo.action.CUSTOM_APP_BLUE"

    goto :goto_0

    :cond_0
    const/16 v1, 0xb8

    if-ne v0, v1, :cond_1

    const-string v0, "com.jmgo.action.CUSTOM_APP_GREEN"

    goto :goto_0

    :cond_1
    const/16 v1, 0xb9

    if-ne v0, v1, :cond_2

    const-string v0, "com.jmgo.action.CUSTOM_APP_YELLOW"

    :goto_0
    sput-object v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->lastCustomAction:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sput-wide v1, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->lastCustomKeyAt:J

    :cond_2
    return-void
.end method


# virtual methods
.method public final handleLong605Threshold()V
    .locals 1

    sget-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->settingsKeyPressed:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->longPressHandled:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->longPressHandled:Z

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dispatchLong605(Z)V

    :cond_0
    return-void
.end method

.method public final handleStockDialogState(Ljava/lang/String;)V
    .locals 5

    invoke-static {}, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->allowGenericStock()Z

    move-result v0

    if-eqz v0, :cond_4

    if-eqz p1, :cond_4

    invoke-static {}, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->isSuppressingStock()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dismissStockOverlay()V

    goto :goto_0

    :cond_0
    sget-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassLatched:Z

    if-nez v0, :cond_4

    sget-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    if-nez v0, :cond_4

    const-string v0, "sys.jmgo.window.top"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.jmgo.setting.x"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->peekExpectedSettingsAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->launchClone(Z)V

    return-void

    :cond_1
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockFirstSeenAt:J

    const-string v0, "SETTINGS_SHOWING"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    const-string v0, "JMGOSettingsButton"

    const-string v1, "Replacing stock LONG Settings window"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dispatchLong605(Z)V

    return-void

    :cond_2
    const-string v0, "DASH_SHOWING"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "JMGOSettingsButton"

    const-string v1, "Replacing stock short Settings window"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->getStockCustomAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->launchClone(Z)V

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dispatchShort605(Z)V

    :cond_4
    :goto_0
    return-void
.end method

.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 7

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->observeAccessibility(Landroid/content/Context;Landroid/view/accessibility/AccessibilityEvent;)V

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/LaserIdleController;->event(Landroid/content/Context;Landroid/view/accessibility/AccessibilityEvent;)V

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RecentAppHistory;->observe(Landroid/content/Context;Landroid/view/accessibility/AccessibilityEvent;)V

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.jmgo.setting.x"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->getStockCustomActionFromWindow()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->recoverRecentStockCustom(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    const-string v0, "JMGOSettingsButton"

    const-string v1, "V15 intercepted physical OEM colour binding before stock settings bypass"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->markVerifiedColorRecovery()V

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dismissStockOverlay()V

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->isOriginalSettingsLauncherClick(Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->allowStockSettings()V

    const-string v0, "JMGOSettingsButton"

    const-string v1, "Original Settings launcher click detected"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.jmgo.setting.x"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->allowGenericStock()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->isSuppressingStock()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dismissStockOverlay()V

    goto :goto_0

    :cond_2
    sget-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassLatched:Z

    if-nez v0, :cond_6

    sget-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    if-nez v0, :cond_6

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->getStockCustomAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->recoverStockCustom(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dismissStockOverlay()V

    goto :goto_0

    :cond_3
    const-string v0, "JMGOSettingsButton"

    const-string v1, "Replacing stock custom-button Settings window"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->launchClone(Z)V

    goto :goto_0

    :cond_4
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->getStockWindowKind()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_5

    const-string v0, "JMGOSettingsButton"

    const-string v1, "Replacing stock short Settings accessibility window"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dispatchShort605(Z)V

    goto :goto_0

    :cond_5
    const/4 v1, 0x2

    if-ne v0, v1, :cond_6

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    const-string v0, "JMGOSettingsButton"

    const-string v1, "Replacing stock LONG Settings accessibility window"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dispatchLong605(Z)V

    :cond_6
    :goto_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    invoke-static {}, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->reset()V

    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->stop()V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->disconnected(Landroid/accessibilityservice/AccessibilityService;)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->onAccessibilityDestroyed(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->a11yDestroyed(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->pollHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->poller:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->pollHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->longPressRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dialogStateReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_2

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_2
    :goto_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassLatched:Z

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassWindowSeen:Z

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockFirstSeenAt:J

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->longPressHandled:Z

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->settingsKeyPressed:Z

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->setServiceConnected(Z)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->serviceDestroyed(Landroid/accessibilityservice/AccessibilityService;)V

    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onDestroy()V

    return-void
.end method

.method public onInterrupt()V
    .locals 0

    return-void
.end method

.method protected onKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 4

    invoke-static {p1}, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->observe(Landroid/view/KeyEvent;)V

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/LaserIdleController;->key(Landroid/content/Context;Landroid/view/KeyEvent;)V

    invoke-static {p1}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->onRemoteKey(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->onKeyEvent(Landroid/content/Context;Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    invoke-static {p1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->onRemoteKey(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    invoke-static {p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->onKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    return v0

    :cond_3
    invoke-static {p1}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->onRemoteKey(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    return v0

    :cond_4
    const-string v1, "A11Y"

    invoke-static {p1, v1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->onRemoteKey(Landroid/view/KeyEvent;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x1

    return v0

    :cond_5
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->onKeyEvent(Landroid/content/Context;Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->onColoredKeyEvent(Landroid/content/Context;Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->onKeyEvent(Landroid/content/Context;Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->rememberCustomAppKey(Landroid/view/KeyEvent;)V

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x25d

    if-eq v0, v1, :cond_9

    const/16 v1, 0xb0

    if-ne v0, v1, :cond_10

    :cond_9
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->pollHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->longPressRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_a

    if-eqz v1, :cond_a

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_a
    const/4 v1, 0x1

    sput-boolean v1, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->settingsKeyPressed:Z

    const/4 v1, 0x0

    sput-boolean v1, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->longPressHandled:Z

    if-eqz v0, :cond_f

    new-instance v1, Lcom/jmgo/setting/recovery/SettingsButtonLongPressRunnable;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/SettingsButtonLongPressRunnable;-><init>(Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->longPressRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x465

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_b
    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->settingsKeyPressed:Z

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->pollHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->longPressRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_c

    if-eqz v1, :cond_c

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_c
    sget-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->longPressHandled:Z

    if-nez v0, :cond_d

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dispatchShort605(Z)V

    :cond_d
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->longPressHandled:Z

    goto :goto_0

    :cond_e
    const/4 v1, 0x3

    if-ne v0, v1, :cond_f

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->settingsKeyPressed:Z

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->longPressHandled:Z

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->pollHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->longPressRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_f

    if-eqz v1, :cond_f

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_f
    :goto_0
    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method protected onServiceConnected()V
    .locals 4

    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserIdleController;->start(Landroid/accessibilityservice/AccessibilityService;)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->connected(Landroid/accessibilityservice/AccessibilityService;)V

    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->a11yConnected(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->onAccessibilityConnected(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->serviceConnected(Landroid/accessibilityservice/AccessibilityService;)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/QuickLaunchGuard;->install(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->install(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-static {v2}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->setServiceConnected(Z)V

    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getServiceInfo()Landroid/accessibilityservice/AccessibilityServiceInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    or-int/lit8 v1, v1, 0x20

    iput v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    invoke-virtual {p0, v0}, Landroid/accessibilityservice/AccessibilityService;->setServiceInfo(Landroid/accessibilityservice/AccessibilityServiceInfo;)V

    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->pollHandler:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/SettingsButtonWindowPoller;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/SettingsButtonWindowPoller;-><init>(Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->poller:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dialogStateReceiver:Landroid/content/BroadcastReceiver;

    if-nez v1, :cond_1

    new-instance v1, Lcom/jmgo/setting/recovery/SettingsButtonDialogStateReceiver;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/SettingsButtonDialogStateReceiver;-><init>(Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dialogStateReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const v3, 0x7fffffff

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->setPriority(I)V

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_1
    const-string v0, "JMGOSettingsButton"

    const-string v1, "Settings button interception enabled"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->ensureIfConfigured(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->ensureSlots(Landroid/content/Context;)V

    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 1

    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->stop()V

    invoke-static {}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->stop()V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->restoreStockOnStop(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->setServiceConnected(Z)V

    invoke-super {p0, p1}, Landroid/accessibilityservice/AccessibilityService;->onUnbind(Landroid/content/Intent;)Z

    move-result v0

    return v0
.end method

.method public final pollStockSettingsWindow()V
    .locals 7

    :try_start_0
    const-string v0, "sys.jmgo.window.top"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.jmgo.setting.x"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockFirstSeenAt:J

    sget-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassLatched:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassWindowSeen:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassLatched:Z

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassWindowSeen:Z

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    const-string v0, "JMGOSettingsButton"

    const-string v1, "Original Settings bypass released after window closed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassRequestedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v0, v2, v4

    if-lez v0, :cond_9

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassLatched:Z

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassWindowSeen:Z

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    const-string v0, "JMGOSettingsButton"

    const-string v1, "Original Settings bypass released"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    sget-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    if-eqz v0, :cond_9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->lastRedirectAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v0, v2, v4

    if-lez v0, :cond_9

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    goto/16 :goto_2

    :cond_2
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->getStockCustomActionFromWindow()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->recoverRecentStockCustom(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    const-string v0, "JMGOSettingsButton"

    const-string v1, "V16 polling intercepted physical OEM colour binding"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->markVerifiedColorRecovery()V

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dismissStockOverlay()V

    goto :goto_2

    :cond_3
    invoke-static {}, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->allowGenericStock()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {}, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->isSuppressingStock()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dismissStockOverlay()V

    goto :goto_2

    :cond_4
    sget-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassLatched:Z

    if-eqz v0, :cond_5

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockBypassWindowSeen:Z

    goto :goto_2

    :cond_5
    sget-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    if-nez v0, :cond_9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockFirstSeenAt:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_6

    sput-wide v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockFirstSeenAt:J

    goto :goto_2

    :cond_6
    sub-long v2, v0, v2

    const-wide/16 v4, 0x320

    cmp-long v0, v2, v4

    if-lez v0, :cond_9

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->stockWindowLatched:Z

    const-string v0, "JMGOSettingsButton"

    const-string v1, "Replacing stock Settings window from OEM top-window property"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->getStockCustomAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->recoverStockCustom(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dismissStockOverlay()V

    goto :goto_1

    :cond_7
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->launchClone(Z)V

    goto :goto_1

    :cond_8
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->dispatchShort605(Z)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    goto :goto_2

    :catch_0
    move-exception v0

    const-string v1, "JMGOSettingsButton"

    const-string v2, "Unable to read OEM top-window property"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_9
    :goto_2
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->pollHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->poller:Ljava/lang/Runnable;

    if-eqz v0, :cond_a

    if-eqz v1, :cond_a

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_a
    return-void
.end method
