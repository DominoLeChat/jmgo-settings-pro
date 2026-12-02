.class public final Lcom/jmgo/setting/recovery/HippoA11yGuard;
.super Ljava/lang/Object;
.source "HippoA11yGuard.java"


# static fields
.field private static final ACTION:Ljava/lang/String; = "action.jmgo.request.accessibility.service"

.field private static final CHECK:Ljava/lang/Runnable;

.field private static final HIPPO:Ljava/lang/String; = "com.jmgo.hippo/com.jmgo.middleware.service.JmgoKeyAccessibilityService"

.field private static final MAIN:Landroid/os/Handler;

.field private static final OPT_IN:Ljava/lang/String; = "jarvis_hippo_key_override"

.field private static final TAG:Ljava/lang/String; = "JmgoHippoGuard"

.field private static final TARGET_PACKAGE:Ljava/lang/String; = "com.jmgo.hippo"

.field private static app:Landroid/content/Context;

.field private static attempted:I

.field private static installed:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/HippoA11yGuard;->MAIN:Landroid/os/Handler;

    .line 28
    new-instance v0, Lcom/jmgo/setting/recovery/HippoA11yGuard$1;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/HippoA11yGuard$1;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/HippoA11yGuard;->CHECK:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    .line 18
    sget-boolean v0, Lcom/jmgo/setting/recovery/HippoA11yGuard;->installed:Z

    return v0
.end method

.method static synthetic access$100()Landroid/content/Context;
    .locals 1

    .line 18
    sget-object v0, Lcom/jmgo/setting/recovery/HippoA11yGuard;->app:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$200(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 18
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->containsService(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300()I
    .locals 1

    .line 18
    sget v0, Lcom/jmgo/setting/recovery/HippoA11yGuard;->attempted:I

    return v0
.end method

.method static synthetic access$308()I
    .locals 2

    .line 18
    sget v0, Lcom/jmgo/setting/recovery/HippoA11yGuard;->attempted:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/jmgo/setting/recovery/HippoA11yGuard;->attempted:I

    return v0
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .locals 1

    .line 18
    sget-object v0, Lcom/jmgo/setting/recovery/HippoA11yGuard;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method private static containsService(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .line 78
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 79
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 80
    :cond_1
    return v1
.end method

.method public static declared-synchronized install(Landroid/content/Context;)V
    .locals 2

    const-class v0, Lcom/jmgo/setting/recovery/HippoA11yGuard;

    monitor-enter v0

    .line 83
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/HippoA11yGuard;->installed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 84
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/jmgo/setting/recovery/HippoA11yGuard;->app:Landroid/content/Context;

    .line 85
    const/4 p0, 0x1

    sput-boolean p0, Lcom/jmgo/setting/recovery/HippoA11yGuard;->installed:Z

    .line 86
    const/4 p0, 0x0

    sput p0, Lcom/jmgo/setting/recovery/HippoA11yGuard;->attempted:I

    .line 87
    const-string p0, "JmgoHippoGuard"

    const-string v1, "Boot-safe Hippo accessibility guard active; absent jarvis_hippo_key_override means auto, 0 disables"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    sget-object p0, Lcom/jmgo/setting/recovery/HippoA11yGuard;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/jmgo/setting/recovery/HippoA11yGuard;->CHECK:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 89
    monitor-exit v0

    return-void

    .line 82
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized stop()V
    .locals 3

    const-class v0, Lcom/jmgo/setting/recovery/HippoA11yGuard;

    monitor-enter v0

    .line 91
    const/4 v1, 0x0

    :try_start_0
    sput-boolean v1, Lcom/jmgo/setting/recovery/HippoA11yGuard;->installed:Z

    .line 92
    sget-object v1, Lcom/jmgo/setting/recovery/HippoA11yGuard;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/jmgo/setting/recovery/HippoA11yGuard;->CHECK:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 93
    const/4 v1, 0x0

    sput-object v1, Lcom/jmgo/setting/recovery/HippoA11yGuard;->app:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 94
    monitor-exit v0

    return-void

    .line 90
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
