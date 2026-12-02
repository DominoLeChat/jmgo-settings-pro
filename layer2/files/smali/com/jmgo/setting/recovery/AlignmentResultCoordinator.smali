.class public final Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;
.super Ljava/lang/Object;
.source "AlignmentResultCoordinator.java"


# static fields
.field private static expectedSettingsAction:Ljava/lang/String;

.field private static expectedSettingsActionUntil:J

.field private static expectedUntil:J

.field private static receiver:Lcom/jmgo/setting/module/projection/AlignReceiver;

.field private static suppressStockUntil:J


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clearExpected()V
    .locals 2

    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->expectedSettingsAction:Ljava/lang/String;

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->expectedSettingsActionUntil:J

    sput-wide v0, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->expectedUntil:J

    sput-wide v0, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->suppressStockUntil:J

    return-void
.end method

.method public static clearExpectedSettingsAction()V
    .locals 2

    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->expectedSettingsAction:Ljava/lang/String;

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->expectedSettingsActionUntil:J

    return-void
.end method

.method public static consumeExpected(Landroid/content/Context;)Z
    .locals 7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->expectedUntil:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_1

    cmp-long v6, v0, v2

    if-gtz v6, :cond_0

    sput-wide v4, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->expectedUntil:J

    const-wide/32 v2, 0x2710

    add-long/2addr v0, v2

    sput-wide v0, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->suppressStockUntil:J

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->dismissStockOverlay(Landroid/content/Context;)V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/jmgo/setting/recovery/AlignmentStockDismissRunnable;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/jmgo/setting/recovery/AlignmentStockDismissRunnable;-><init>(Landroid/content/Context;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 v0, 0x1

    return v0

    :cond_0
    sput-wide v4, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->expectedUntil:J

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static consumeExpectedSettingsAction()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->peekExpectedSettingsAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->clearExpectedSettingsAction()V

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static dismissStockOverlay(Landroid/content/Context;)V
    .locals 4

    if-eqz p0, :cond_0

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

    goto :goto_1

    :catch_1
    move-exception v0

    :cond_0
    :goto_1
    return-void
.end method

.method public static ensureReceiver(Landroid/content/Context;)V
    .locals 3

    sget-object v0, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->receiver:Lcom/jmgo/setting/module/projection/AlignReceiver;

    if-nez v0, :cond_0

    if-eqz p0, :cond_0

    new-instance v0, Lcom/jmgo/setting/module/projection/AlignReceiver;

    invoke-direct {v0}, Lcom/jmgo/setting/module/projection/AlignReceiver;-><init>()V

    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "action.com.jmgo.aligningscreen.success"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "action.com.jmgo.aligningscreen.failure"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "action.com.jmgo.aialign.failure"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    sput-object v0, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->receiver:Lcom/jmgo/setting/module/projection/AlignReceiver;

    :cond_0
    return-void
.end method

.method public static isSuppressingStock()Z
    .locals 5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->suppressStockUntil:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->suppressStockUntil:J

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public static markExpected()V
    .locals 4

    invoke-static {}, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->clearExpectedSettingsAction()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/32 v2, 0x1d4c0

    add-long/2addr v0, v2

    sput-wide v0, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->expectedUntil:J

    sput-wide v0, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->suppressStockUntil:J

    return-void
.end method

.method public static markExpectedSettingsAction(Ljava/lang/String;)V
    .locals 4

    invoke-static {}, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->clearExpected()V

    if-eqz p0, :cond_0

    sput-object p0, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->expectedSettingsAction:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/32 v2, 0xdbba0

    add-long/2addr v0, v2

    sput-wide v0, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->expectedSettingsActionUntil:J

    :cond_0
    return-void
.end method

.method public static peekExpectedSettingsAction()Ljava/lang/String;
    .locals 6

    sget-object v0, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->expectedSettingsAction:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->expectedSettingsActionUntil:J

    cmp-long v5, v1, v3

    if-gtz v5, :cond_0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/AlignmentResultCoordinator;->clearExpectedSettingsAction()V

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method
