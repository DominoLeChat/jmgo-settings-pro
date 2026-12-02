.class public final Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;
.super Ljava/lang/Object;
.source "JmgoTempTelemetryKeeper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "JMGO_M4_History"

.field private static acquire:Ljava/lang/reflect/Method;

.field private static active:Z

.field private static app:Landroid/content/Context;

.field private static collector:Ljava/lang/Object;

.field private static final journalTick:Ljava/lang/Runnable;

.field private static latest:Ljava/lang/reflect/Method;

.field private static receiverRegistered:Z

.field private static release:Ljava/lang/reflect/Method;

.field private static final screen:Landroid/content/BroadcastReceiver;

.field private static final ui:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->active:Z

    sput-boolean v0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->receiverRegistered:Z

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->ui:Landroid/os/Handler;

    .line 25
    new-instance v0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper$1;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper$1;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->journalTick:Ljava/lang/Runnable;

    .line 42
    new-instance v0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper$2;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper$2;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->screen:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    .line 18
    sget-boolean v0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->active:Z

    return v0
.end method

.method static synthetic access$100()Ljava/lang/Object;
    .locals 1

    .line 18
    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->collector:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/reflect/Method;
    .locals 1

    .line 18
    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->latest:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$300()Landroid/content/Context;
    .locals 1

    .line 18
    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->app:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .locals 1

    .line 18
    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->ui:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$500()V
    .locals 0

    .line 18
    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->pause()V

    return-void
.end method

.method public static declared-synchronized enabled(Landroid/content/Context;)Z
    .locals 0

    const-class p0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;

    monitor-enter p0

    .line 49
    monitor-exit p0

    const/4 p0, 0x1

    return p0
.end method

.method public static declared-synchronized ensure(Landroid/content/Context;)V
    .locals 6

    invoke-static {}, Lcom/jmgo/setting/plus/Plus;->isStockLayout()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-class v0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;

    monitor-enter v0

    .line 51
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->app:Landroid/content/Context;

    if-nez v1, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->app:Landroid/content/Context;

    .line 52
    :cond_1
    sget-boolean p0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->receiverRegistered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v1, 0x1

    if-nez p0, :cond_2

    .line 53
    :try_start_1
    sget-object p0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->app:Landroid/content/Context;

    sget-object v2, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->screen:Landroid/content/BroadcastReceiver;

    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.SCREEN_OFF"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 54
    sget-object p0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->app:Landroid/content/Context;

    sget-object v2, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->screen:Landroid/content/BroadcastReceiver;

    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.SCREEN_ON"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    sput-boolean v1, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->receiverRegistered:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 55
    :catchall_0
    move-exception p0

    :try_start_2
    const-string v2, "JMGO_M4_History"

    const-string v3, "screen receiver unavailable"

    invoke-static {v2, v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    nop

    .line 57
    :cond_2
    sget-boolean p0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->active:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_3

    monitor-exit v0

    return-void

    .line 58
    :cond_3
    :try_start_3
    sget-object p0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->app:Landroid/content/Context;

    const-string v2, "power"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    .line 59
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-nez p0, :cond_4

    monitor-exit v0

    return-void

    .line 61
    :cond_4
    const/4 p0, 0x0

    const/4 v2, 0x0

    :try_start_4
    const-string v3, "io.github.jmgotemp.Monitor"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 62
    const-string v4, "get"

    const-class v5, Landroid/content/Context;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    sget-object v5, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->app:Landroid/content/Context;

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    sput-object v4, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->collector:Ljava/lang/Object;

    .line 63
    const-string v4, "acquire"

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    sput-object v4, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->acquire:Ljava/lang/reflect/Method;

    .line 64
    const-string v4, "release"

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    sput-object v4, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->release:Ljava/lang/reflect/Method;

    const-string v4, "latest"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->latest:Ljava/lang/reflect/Method;

    .line 65
    sget-object v3, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->acquire:Ljava/lang/reflect/Method;

    sget-object v4, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->collector:Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    sput-boolean v1, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->active:Z

    .line 66
    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->app:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->get(Landroid/content/Context;)Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->pruneAsync()V

    .line 67
    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->ui:Landroid/os/Handler;

    sget-object v3, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->journalTick:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->ui:Landroid/os/Handler;

    sget-object v3, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->journalTick:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 68
    const-string v1, "JMGO_M4_History"

    const-string v3, "Shared 5-second background history + event journal enabled; OEM Monitor only"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    .line 69
    :catchall_1
    move-exception v1

    :try_start_5
    const-string v3, "JMGO_M4_History"

    const-string v4, "cannot keep shared telemetry"

    invoke-static {v3, v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    sput-object p0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->collector:Ljava/lang/Object;

    sput-boolean v2, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->active:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :goto_1
    nop

    .line 70
    monitor-exit v0

    return-void

    .line 50
    :catchall_2
    move-exception p0

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw p0
.end method

.method private static declared-synchronized pause()V
    .locals 5

    const-class v0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;

    monitor-enter v0

    .line 72
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->ui:Landroid/os/Handler;

    sget-object v2, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->journalTick:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 73
    sget-boolean v1, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->active:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->collector:Ljava/lang/Object;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->release:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    :try_start_1
    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->release:Ljava/lang/reflect/Method;

    sget-object v3, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->collector:Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    const-string v3, "JMGO_M4_History"

    const-string v4, "pause error"

    invoke-static {v3, v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 74
    :cond_0
    :goto_0
    sput-boolean v2, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->active:Z

    .line 75
    const-string v1, "JMGO_M4_History"

    const-string v2, "Shared monitoring paused"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 76
    monitor-exit v0

    return-void

    .line 71
    :catchall_1
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method
