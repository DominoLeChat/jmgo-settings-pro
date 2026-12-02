.class public final Lcom/jmgo/setting/recovery/QuickActionExecutor;
.super Ljava/lang/Object;
.source "QuickActionExecutor.java"


# static fields
.field private static lastQuickKeyAt:J

.field private static latchedCode:I

.field private static pendingUiAction:Ljava/lang/String;

.field private static pendingUiAt:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static brightnessToast(Landroid/content/Context;I)V
    .locals 1

    const-string v0, "android.settings.DLP_LUMINANCE"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->showNativePanel(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static consumePendingUiAction()Ljava/lang/String;
    .locals 6

    sget-object v0, Lcom/jmgo/setting/recovery/QuickActionExecutor;->pendingUiAction:Ljava/lang/String;

    const/4 v1, 0x0

    sput-object v1, Lcom/jmgo/setting/recovery/QuickActionExecutor;->pendingUiAction:Ljava/lang/String;

    sget-wide v2, Lcom/jmgo/setting/recovery/QuickActionExecutor;->pendingUiAt:J

    const-wide/16 v4, 0x0

    sput-wide v4, Lcom/jmgo/setting/recovery/QuickActionExecutor;->pendingUiAt:J

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isUiAction(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v4, v2

    const-wide/16 v2, 0x0

    cmp-long v1, v4, v2

    if-ltz v1, :cond_0

    const-wide/16 v2, 0xbb8

    cmp-long v1, v4, v2

    if-gtz v1, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static executeAction(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    const-string v0, "MEMC_CYCLE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggleMemcHotkey(Landroid/content/Context;)Z

    move-result v0

    return v0

    :cond_0
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RecentAppsLauncher;->dispatchNativeBrightness(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RecentAppsLauncher;->dispatch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->dispatchAction(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    return v0

    :cond_3
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/InputCycleController;->dispatch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    return v0

    :cond_4
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SmartLightController;->dispatch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x1

    return v0

    :cond_5
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SerialLightController;->dispatch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const-string v0, "OPEN_COMPACT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->launchSettings(Landroid/content/Context;Z)Z

    move-result v0

    return v0

    :cond_7
    const-string v0, "OPEN_FULL"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->launchSettings(Landroid/content/Context;Z)Z

    move-result v0

    return v0

    :cond_8
    const-string v0, "BRIGHTNESS_UP"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->stepBrightness(Landroid/content/Context;I)V

    return v0

    :cond_9
    const-string v0, "BRIGHTNESS_DOWN"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v1, -0x1

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->stepBrightness(Landroid/content/Context;I)V

    const/4 v0, 0x1

    return v0

    :cond_a
    const-string v0, "APERTURE_UP"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->stepAperture(Landroid/content/Context;I)V

    return v0

    :cond_b
    const-string v0, "APERTURE_DOWN"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v1, -0x1

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->stepAperture(Landroid/content/Context;I)V

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method private static getActionForCode(Landroid/content/Context;I)Ljava/lang/String;
    .locals 6

    const/16 v1, 0xba

    if-eq p1, v1, :cond_3

    const/16 v1, 0x2c8

    if-eq p1, v1, :cond_3

    const/16 v1, 0xb8

    if-eq p1, v1, :cond_2

    const/16 v1, 0x2c9

    if-eq p1, v1, :cond_2

    const/16 v1, 0xb9

    if-eq p1, v1, :cond_1

    const/16 v1, 0x2ca

    if-eq p1, v1, :cond_1

    const/16 v1, 0x2c6

    if-eq p1, v1, :cond_0

    const/16 v1, 0x2c7

    if-ne p1, v1, :cond_7

    const-string v1, "quick_cast_action"

    const/16 v4, 0x2f1

    goto :goto_0

    :cond_0
    const-string v1, "quick_karaoke_action"

    const/16 v4, 0x2f0

    goto :goto_0

    :cond_1
    const-string v1, "quick_yellow_action"

    const/16 v4, 0x2f4

    goto :goto_0

    :cond_2
    const-string v1, "quick_green_action"

    const/16 v4, 0x2f3

    goto :goto_0

    :cond_3
    const-string v1, "quick_blue_action"

    const/16 v4, 0x2f2

    :goto_0
    if-nez p0, :cond_4

    const-string v2, ""

    return-object v2

    :cond_4
    invoke-static {v4}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v2, "com.jmgo.setting.clone"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v2, ""

    return-object v2

    :cond_5
    const-string v2, "setting_config"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, ""

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6

    return-object v2

    :cond_6
    const-string v2, ""

    return-object v2

    :cond_7
    const-string v2, ""

    return-object v2
.end method

.method public static hasInterceptActions(Landroid/content/Context;)Z
    .locals 2

    if-eqz p0, :cond_7

    const/16 v0, 0xba

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->getActionForCode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isInterceptAction(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/16 v0, 0x2c8

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->getActionForCode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isInterceptAction(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/16 v0, 0xb8

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->getActionForCode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isInterceptAction(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    const/16 v0, 0x2c9

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->getActionForCode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isInterceptAction(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x1

    return v0

    :cond_3
    const/16 v0, 0xb9

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->getActionForCode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isInterceptAction(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v0, 0x1

    return v0

    :cond_4
    const/16 v0, 0x2ca

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->getActionForCode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isInterceptAction(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v0, 0x1

    return v0

    :cond_5
    const/16 v0, 0x2c6

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->getActionForCode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isInterceptAction(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/16 v0, 0x2c7

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->getActionForCode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isInterceptAction(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public static isInterceptAction(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "MEMC_CYCLE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RecentAppsLauncher;->isAction(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/InputCycleController;->isInputAction(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SmartLightController;->isSmartAction(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    return v0

    :cond_3
    const-string v0, "OPEN_COMPACT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    return v0

    :cond_4
    const-string v0, "OPEN_FULL"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x1

    return v0

    :cond_5
    const-string v0, "BRIGHTNESS_UP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const-string v0, "BRIGHTNESS_DOWN"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const-string v0, "APERTURE_UP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const-string v0, "APERTURE_DOWN"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public static isQuickKeyCode(I)Z
    .locals 1

    const/16 v0, 0xba

    if-eq p0, v0, :cond_0

    const/16 v0, 0xb8

    if-eq p0, v0, :cond_0

    const/16 v0, 0xb9

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2c6

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2c7

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2c8

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2c9

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2ca

    if-eq p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    return v0

    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isRecentQuickLaunchClose(Landroid/content/Intent;)Z
    .locals 6

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "reason"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    sget-wide v0, Lcom/jmgo/setting/recovery/QuickActionExecutor;->lastQuickKeyAt:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v4, v0

    cmp-long v0, v4, v2

    if-ltz v0, :cond_0

    const-wide/16 v2, 0x2ee

    cmp-long v0, v4, v2

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isUiAction(Ljava/lang/String;)Z
    .locals 1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RecentAppsLauncher;->isAction(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const-string v0, "OPEN_COMPACT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "OPEN_FULL"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method private static launchPendingUiAction(Landroid/content/Context;)V
    .locals 3

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.jmgo.setting.clone"

    const-string v2, "com.jmgo.setting.recovery.QuickActionTrampoline"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->consumePendingUiAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->executeAction(Landroid/content/Context;Ljava/lang/String;)Z

    :cond_0
    return-void
.end method

.method private static launchSettings(Landroid/content/Context;Z)Z
    .locals 4

    if-eqz p0, :cond_2

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    if-eqz p1, :cond_0

    const-string v1, "android.settings.SETTINGS"

    const-string v2, "com.jmgo.setting.MainActivityTest"

    goto :goto_0

    :cond_0
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "android.intent.action.DASH_SETTING_KEY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.jmgo.setting.clone"

    const-string v2, "com.jmgo.setting.DashboardService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    const/4 v0, 0x1

    return v0

    :cond_1
    const-string v1, "android.intent.action.DASH_SETTING_KEY"

    const-string v2, "com.jmgo.setting.DashboardActivity"

    :goto_0
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.jmgo.setting.clone"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const v1, 0x14000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method private static localize(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getLocalizedString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static onColoredKeyEvent(Landroid/content/Context;Landroid/view/KeyEvent;)Z
    .locals 5

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isQuickKeyCode(I)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    if-nez v2, :cond_1

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->getActionForCode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isInterceptAction(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    sput v0, Lcom/jmgo/setting/recovery/QuickActionExecutor;->latchedCode:I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sput-wide v3, Lcom/jmgo/setting/recovery/QuickActionExecutor;->lastQuickKeyAt:J

    const-string v3, "OPEN_COMPACT"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-static {v2}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->stageUiAction(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isUiAction(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->launchPendingUiAction(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->executeAction(Landroid/content/Context;Ljava/lang/String;)Z

    :goto_0
    const/4 v0, 0x1

    return v0

    :cond_1
    sget v3, Lcom/jmgo/setting/recovery/QuickActionExecutor;->latchedCode:I

    if-ne v3, v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_2
    sget v3, Lcom/jmgo/setting/recovery/QuickActionExecutor;->latchedCode:I

    if-ne v3, v0, :cond_6

    const/4 v4, 0x1

    if-eq v1, v4, :cond_3

    const/4 v4, 0x3

    if-ne v1, v4, :cond_4

    :cond_3
    const/4 v4, 0x0

    sput v4, Lcom/jmgo/setting/recovery/QuickActionExecutor;->latchedCode:I

    :cond_4
    const/4 v0, 0x1

    return v0

    :cond_5
    goto :goto_1

    :cond_6
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method private static showNativePanel(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/jmgo/setting/recovery/SmartLightController;->isNativeStepActive()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v1, "android.settings.APERTURE_ADJUST"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/NativeOpticalOverlay;->showAperture(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/QuickFeedback;->showOpticalStatus(Landroid/content/Context;)V

    :cond_1
    return-void
.end method

.method private static showToast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 5

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    :try_start_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_1

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/jmgo/setting/recovery/QuickActionToastRunnable;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object p0, v0

    :cond_0
    invoke-direct {v2, p0, p1}, Lcom/jmgo/setting/recovery/QuickActionToastRunnable;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_1
    new-instance v1, Lcom/jmgo/setting/recovery/QuickActionToastRunnable;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2

    move-object p0, v0

    :cond_2
    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/QuickActionToastRunnable;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    :cond_3
    return-void
.end method

.method private static stageUiAction(Ljava/lang/String;)V
    .locals 2

    invoke-static {p0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isUiAction(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    sput-object p0, Lcom/jmgo/setting/recovery/QuickActionExecutor;->pendingUiAction:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/jmgo/setting/recovery/QuickActionExecutor;->pendingUiAt:J

    :cond_0
    return-void
.end method

.method private static stepAperture(Landroid/content/Context;I)V
    .locals 10

    const/16 v0, 0x212

    invoke-static {v0}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->getArray(I)[I

    move-result-object v1

    if-eqz v1, :cond_0

    array-length v2, v1

    const/4 v3, 0x2

    if-ge v2, v3, :cond_1

    :cond_0
    const-string v4, "quick_aperture_unavailable"

    const-string v5, "Aperture is unavailable on this model"

    invoke-static {p0, v4, v5}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getLocalizedString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_1
    const/16 v3, 0x213

    invoke-static {v3}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->get(I)I

    move-result v4

    const/4 v5, -0x1

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v2, :cond_3

    aget v7, v1, v6

    if-ne v7, v4, :cond_2

    move v5, v6

    goto :goto_1

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    if-ltz v5, :cond_4

    goto :goto_2

    :cond_4
    const/4 v5, 0x0

    :goto_2
    add-int v6, v5, p1

    if-ltz v6, :cond_5

    add-int/lit8 v7, v2, -0x1

    if-gt v6, v7, :cond_6

    goto :goto_3

    :cond_5
    const/4 v6, 0x0

    goto :goto_3

    :cond_6
    move v6, v7

    :goto_3
    if-ne v6, v5, :cond_7

    goto :goto_4

    :cond_7
    aget v7, v1, v6

    invoke-static {v3, v7}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->set(II)Z

    move-result v7

    if-eqz v7, :cond_8

    :goto_4
    const-string v0, "android.settings.APERTURE_ADJUST"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->showNativePanel(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_8
    const-string v6, "quick_apply_failed"

    const-string v7, "Could not apply the change"

    invoke-static {p0, v6, v7}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getLocalizedString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static stepBrightness(Landroid/content/Context;I)V
    .locals 8

    const/16 v0, 0x200

    invoke-static {v0}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->get(I)I

    move-result v1

    if-ltz v1, :cond_8

    const/16 v2, 0x64

    if-ne v1, v2, :cond_0

    const/16 v3, 0xa

    goto :goto_0

    :cond_0
    div-int/lit8 v3, v1, 0xb

    add-int/lit8 v3, v3, 0x1

    :goto_0
    const/4 v2, 0x1

    if-ge v3, v2, :cond_1

    const/4 v3, 0x1

    :cond_1
    const/16 v2, 0xa

    if-le v3, v2, :cond_2

    const/16 v3, 0xa

    :cond_2
    add-int/2addr v3, p1

    const/4 v2, 0x1

    if-ge v3, v2, :cond_3

    const/4 v3, 0x1

    :cond_3
    const/16 v2, 0xa

    if-le v3, v2, :cond_4

    const/16 v3, 0xa

    :cond_4
    const/16 v2, 0xa

    if-ne v3, v2, :cond_5

    const/16 v4, 0x64

    goto :goto_1

    :cond_5
    add-int/lit8 v4, v3, -0x1

    mul-int/lit8 v4, v4, 0xb

    :goto_1
    if-eq v4, v1, :cond_6

    goto :goto_2

    :cond_6
    goto :goto_3

    :goto_2
    const/16 v5, 0x64

    invoke-static {v5}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->get(I)I

    move-result v7

    const/4 v6, -0x1

    if-eq v7, v6, :cond_7

    invoke-static {v5, v6}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->set(II)Z

    move-result v7

    if-eqz v7, :cond_9

    :cond_7
    invoke-static {v0, v4}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->set(II)Z

    move-result v5

    if-eqz v5, :cond_9

    :goto_3
    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->brightnessToast(Landroid/content/Context;I)V

    return-void

    :cond_8
    const-string v5, "quick_brightness_unavailable"

    const-string v6, "Brightness is unavailable"

    invoke-static {p0, v5, v6}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getLocalizedString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_9
    const-string v5, "quick_apply_failed"

    const-string v6, "Could not apply the change"

    invoke-static {p0, v5, v6}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getLocalizedString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
