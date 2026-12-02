.class public final Lcom/jmgo/setting/recovery/Settings605RepeatBridge;
.super Ljava/lang/Object;
.source "Settings605RepeatBridge.java"


# static fields
.field private static final H:Landroid/os/Handler;

.field private static pressed:I

.field private static repeating:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 10
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->H:Landroid/os/Handler;

    .line 11
    const/4 v0, 0x0

    sput v0, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->pressed:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()I
    .locals 1

    .line 9
    sget v0, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->pressed:I

    return v0
.end method

.method static synthetic access$100(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 9
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->execute(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .locals 1

    .line 9
    sget-object v0, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->H:Landroid/os/Handler;

    return-object v0
.end method

.method private static dispatchShort(Landroid/content/Context;)V
    .locals 3

    .line 21
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "dispatchShort605"

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 22
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 23
    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "JmgoSettingsRepeat"

    const-string v1, "605 short failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 24
    :goto_0
    return-void
.end method

.method private static execute(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    .line 15
    :try_start_0
    const-string v0, "com.jmgo.setting.recovery.QuickActionExecutor"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "executeAction"

    const-class v2, Landroid/content/Context;

    const-class v3, Ljava/lang/String;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    .line 16
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "JmgoSettingsRepeat"

    const-string v0, "Quick step failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 18
    :goto_0
    return-void
.end method

.method public static declared-synchronized onKeyEvent(Landroid/content/Context;Landroid/view/KeyEvent;)Z
    .locals 7

    const-class v0, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;

    monitor-enter v0

    .line 26
    const/4 v1, 0x0

    if-nez p1, :cond_0

    monitor-exit v0

    return v1

    .line 27
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    const/16 v3, 0x25d

    if-eq v2, v3, :cond_1

    const/16 v3, 0xb0

    if-eq v2, v3, :cond_1

    monitor-exit v0

    return v1

    .line 29
    :cond_1
    :try_start_1
    const-string v3, "setting_config"

    invoke-virtual {p0, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 30
    const-string v4, "LEGACY"

    const-string v5, "settings_long_605_mode"

    const-string v6, "LEGACY"

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v4, :cond_2

    monitor-exit v0

    return v1

    .line 31
    :cond_2
    :try_start_2
    const-string v4, "settings_short_605_mode"

    const-string v5, "LEGACY"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 32
    const-string v5, "LEGACY"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v5, :cond_3

    :goto_0
    monitor-exit v0

    return v1

    .line 33
    :cond_3
    :try_start_3
    const-string v5, "settings_short_605_package"

    const-string v6, ""

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 34
    invoke-static {v4, v3}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatable(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_0

    .line 35
    :cond_4
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_6

    .line 36
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_5

    sget p1, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->pressed:I

    if-nez p1, :cond_5

    .line 37
    sput v2, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->pressed:I

    .line 38
    if-eqz v4, :cond_5

    .line 39
    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->execute(Landroid/content/Context;Ljava/lang/String;)V

    .line 40
    new-instance p1, Lcom/jmgo/setting/recovery/Settings605RepeatBridge$1;

    invoke-direct {p1, v2, p0, v3}, Lcom/jmgo/setting/recovery/Settings605RepeatBridge$1;-><init>(ILandroid/content/Context;Ljava/lang/String;)V

    sput-object p1, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->repeating:Ljava/lang/Runnable;

    .line 47
    sget-object p0, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->H:Landroid/os/Handler;

    sget-object p1, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->repeating:Ljava/lang/Runnable;

    invoke-static {v3}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatInterval(Ljava/lang/String;)J

    move-result-wide v1

    const-wide/16 v3, 0x465

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    invoke-virtual {p0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 50
    :cond_5
    monitor-exit v0

    return v6

    .line 52
    :cond_6
    :try_start_4
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    if-eq v3, v6, :cond_8

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    const/4 v5, 0x2

    if-eq v3, v5, :cond_8

    .line 53
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const/4 v5, 0x3

    if-ne v3, v5, :cond_7

    goto :goto_1

    .line 60
    :cond_7
    monitor-exit v0

    return v6

    .line 54
    :cond_8
    :goto_1
    :try_start_5
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v6, :cond_9

    sget p1, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->pressed:I

    if-ne p1, v2, :cond_9

    if-nez v4, :cond_9

    move p1, v6

    goto :goto_2

    :cond_9
    move p1, v1

    .line 55
    :goto_2
    sget-object v2, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->repeating:Ljava/lang/Runnable;

    if-eqz v2, :cond_a

    sget-object v2, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->H:Landroid/os/Handler;

    sget-object v3, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->repeating:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 56
    :cond_a
    const/4 v2, 0x0

    sput-object v2, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->repeating:Ljava/lang/Runnable;

    sput v1, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->pressed:I

    .line 57
    if-eqz p1, :cond_b

    invoke-static {p0}, Lcom/jmgo/setting/recovery/Settings605RepeatBridge;->dispatchShort(Landroid/content/Context;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 58
    :cond_b
    monitor-exit v0

    return v6

    .line 25
    :catchall_0
    move-exception p0

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw p0
.end method
