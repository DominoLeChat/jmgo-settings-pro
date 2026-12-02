.class public final Lcom/jmgo/setting/recovery/LaserIdleController;
.super Ljava/lang/Object;
.source "LaserIdleController.java"


# static fields
.field private static final CHOICES:[Ljava/lang/String;

.field private static final IO:Ljava/util/concurrent/ExecutorService;

.field private static final KEY:Ljava/lang/String; = "minutes"

.field private static final MAIN:Landroid/os/Handler;

.field private static final MINUTES:[I

.field private static final POLL:Ljava/lang/Runnable;

.field private static final POLL_MS:J = 0x2ee0L

.field private static final PREF:Ljava/lang/String; = "jmgo_laser_idle_v1"

.field private static final TAG:Ljava/lang/String; = "JMGO_LASER_IDLE"

.field private static app:Landroid/content/Context;

.field private static dark:Z

.field private static foreground:Ljava/lang/String;

.field private static generation:J

.field private static lastAcceptedScroll:J

.field private static lastHardInput:J

.field private static lastHeartbeat:J

.field private static lastHeartbeatMinutes:I

.field private static lastInput:J

.field private static lastProtectedReason:Ljava/lang/String;

.field private static started:Z

.field private static turningOff:Z

.field private static waking:Z

.field private static volatile wasPlaying:Z


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 55
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->MAIN:Landroid/os/Handler;

    .line 56
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->IO:Ljava/util/concurrent/ExecutorService;

    .line 59
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastInput:J

    .line 60
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    .line 61
    const/4 v2, 0x0

    sput-boolean v2, Lcom/jmgo/setting/recovery/LaserIdleController;->started:Z

    sput-boolean v2, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    sput-boolean v2, Lcom/jmgo/setting/recovery/LaserIdleController;->turningOff:Z

    sput-boolean v2, Lcom/jmgo/setting/recovery/LaserIdleController;->waking:Z

    .line 62
    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastHardInput:J

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastAcceptedScroll:J

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastHeartbeat:J

    .line 63
    sput-boolean v2, Lcom/jmgo/setting/recovery/LaserIdleController;->wasPlaying:Z

    .line 64
    const-string v0, ""

    sput-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastProtectedReason:Ljava/lang/String;

    .line 65
    sput-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->foreground:Ljava/lang/String;

    .line 66
    const/4 v0, -0x1

    sput v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastHeartbeatMinutes:I

    .line 67
    const/16 v0, 0xf

    const/16 v1, 0x1e

    const/4 v3, 0x5

    const/16 v4, 0xa

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->MINUTES:[I

    .line 68
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s266:Ljava/lang/String;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s267:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s268:Ljava/lang/String;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s269:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s270:Ljava/lang/String;

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->CHOICES:[Ljava/lang/String;

    .line 69
    new-instance v0, Lcom/jmgo/setting/recovery/LaserIdleController$1;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/LaserIdleController$1;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->POLL:Ljava/lang/Runnable;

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

    .line 51
    sget-boolean v0, Lcom/jmgo/setting/recovery/LaserIdleController;->started:Z

    return v0
.end method

.method static synthetic access$100()Landroid/content/Context;
    .locals 1

    .line 51
    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$200()V
    .locals 0

    .line 51
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->tick()V

    return-void
.end method

.method static synthetic access$300()Landroid/os/Handler;
    .locals 1

    .line 51
    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method public static attachProjectionPage(Landroid/view/View;)V
    .locals 10

    .line 290
    const-string v0, "JMGO_LASER_IDLE"

    :try_start_0
    instance-of v1, p0, Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    return-void

    .line 291
    :cond_0
    move-object v1, p0

    check-cast v1, Landroid/widget/LinearLayout;

    .line 292
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 293
    sget-object v2, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    if-nez v2, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    sput-object v2, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    .line 294
    :cond_1
    const-string v2, "com.jmgo.setting.widget.ConfigItem"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 295
    const-string v3, "kotlin.jvm.functions.Function1"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 296
    const-string v4, "kotlin.Unit"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "INSTANCE"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 297
    const-class v6, Landroid/content/Context;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    .line 298
    const-string v7, "settings_plus_laser_idle"

    invoke-virtual {v6, v7}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 299
    nop

    .line 300
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v7

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v8

    new-instance v9, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda3;

    invoke-direct {v9, p0, v6, v4}, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;Landroid/view/View;Ljava/lang/Object;)V

    .line 299
    invoke-static {v7, v8, v9}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    .line 309
    const-string v4, "buildButton"

    const-class v7, Ljava/lang/String;

    const-class v8, Ljava/lang/String;

    const-class v9, Ljava/lang/String;

    filled-new-array {v7, v8, v9, v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const-string v4, "button"

    .line 310
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->label()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v4, v7, v5, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v3, v6, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 311
    const-string p0, "com.jmgo.setting.utils.ViewExtKt"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v3, "addConfigItem"

    const-class v4, Landroid/widget/LinearLayout;

    filled-new-array {v4, v2}, [Ljava/lang/Class;

    move-result-object v2

    .line 312
    invoke-virtual {p0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    filled-new-array {v1, v6}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v5, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 314
    const-string p0, "com.jmgo.setting.widget.ConfigItemKt"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v1, "showPopString"

    const-class v2, Landroid/view/View;

    const-class v3, Ljava/lang/String;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    .line 315
    invoke-virtual {p0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s271:Ljava/lang/String;

    filled-new-array {v6, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 316
    invoke-virtual {p0, v5, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 317
    const-string p0, "PROJECTION_PAGE_ROW_ADDED"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 318
    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v1, "PROJECTION_PAGE_ROW_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 319
    :goto_0
    return-void
.end method

.method private static configured()I
    .locals 6

    .line 79
    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 80
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    const-string v2, "jmgo_laser_idle_v1"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "minutes"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 81
    sget-object v2, Lcom/jmgo/setting/recovery/LaserIdleController;->MINUTES:[I

    array-length v3, v2

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_2

    aget v5, v2, v4

    if-ne v5, v0, :cond_1

    return v0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 82
    :cond_2
    return v1
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 326
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method public static event(Landroid/content/Context;Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 9

    .line 115
    if-nez p1, :cond_0

    return-void

    .line 116
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    .line 117
    :cond_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result p0

    .line 119
    const/16 v0, 0x20

    if-eq p0, v0, :cond_2

    const/high16 v0, 0x400000

    if-ne p0, v0, :cond_3

    .line 121
    :cond_2
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object p1

    .line 122
    if-eqz p1, :cond_3

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_3

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/jmgo/setting/recovery/LaserIdleController;->foreground:Ljava/lang/String;

    .line 124
    :cond_3
    const/4 p1, 0x1

    const-wide/16 v0, 0x1

    if-eq p0, p1, :cond_7

    const/high16 p1, 0x100000

    if-ne p0, p1, :cond_4

    goto :goto_0

    .line 131
    :cond_4
    const/16 p1, 0x1000

    if-ne p0, p1, :cond_9

    .line 134
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    .line 136
    const-class v8, Lcom/jmgo/setting/recovery/LaserIdleController;

    monitor-enter v8

    .line 137
    :try_start_0
    sget-wide v2, Lcom/jmgo/setting/recovery/LaserIdleController;->lastHardInput:J

    sget-wide v4, Lcom/jmgo/setting/recovery/LaserIdleController;->lastAcceptedScroll:J

    move-wide v6, p0

    invoke-static/range {v2 .. v7}, Lcom/jmgo/setting/recovery/LaserIdleInputPolicy;->scrollIsHumanInput(JJJ)Z

    move-result v2

    .line 139
    if-eqz v2, :cond_5

    sget-wide v3, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    add-long/2addr v3, v0

    sput-wide v3, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    sput-wide p0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastInput:J

    sput-wide p0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastAcceptedScroll:J

    .line 140
    :cond_5
    monitor-exit v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    if-eqz v2, :cond_9

    sget-boolean p0, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    if-nez p0, :cond_6

    sget-boolean p0, Lcom/jmgo/setting/recovery/LaserIdleController;->turningOff:Z

    if-eqz p0, :cond_9

    :cond_6
    const-string p0, "projector-scroll"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserIdleController;->wake(Ljava/lang/String;)V

    goto :goto_1

    .line 140
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 126
    :cond_7
    :goto_0
    const-class p0, Lcom/jmgo/setting/recovery/LaserIdleController;

    monitor-enter p0

    .line 127
    :try_start_2
    sget-wide v2, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    add-long/2addr v2, v0

    sput-wide v2, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastInput:J

    .line 128
    sget-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastInput:J

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastHardInput:J

    .line 129
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 130
    sget-boolean p0, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    if-nez p0, :cond_8

    sget-boolean p0, Lcom/jmgo/setting/recovery/LaserIdleController;->turningOff:Z

    if-eqz p0, :cond_9

    :cond_8
    const-string p0, "projector-touch-or-click"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserIdleController;->wake(Ljava/lang/String;)V

    .line 145
    :cond_9
    :goto_1
    return-void

    .line 129
    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method private static heartbeat(IJ)V
    .locals 6

    .line 147
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 148
    sget v2, Lcom/jmgo/setting/recovery/LaserIdleController;->lastHeartbeatMinutes:I

    if-ne v2, p0, :cond_0

    sget-wide v2, Lcom/jmgo/setting/recovery/LaserIdleController;->lastHeartbeat:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    .line 149
    return-void

    .line 150
    :cond_0
    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastHeartbeat:J

    .line 151
    sput p0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastHeartbeatMinutes:I

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HEARTBEAT idleSeconds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    div-long/2addr p1, v1

    const-wide/16 v1, 0x0

    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " minutes="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " dark="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean p1, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_LASER_IDLE"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    sget-object p0, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    const-string p1, "timer"

    const-string p2, "counting"

    const-string v0, "laser_idle"

    invoke-static {p0, v0, p1, p2}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    return-void
.end method

.method private static isPlaybackActive()Z
    .locals 5

    .line 159
    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 161
    :cond_0
    :try_start_0
    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    const-string v2, "audio"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 162
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 163
    :cond_1
    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    const-string v2, "media_session"

    .line 164
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 165
    if-nez v0, :cond_2

    return v1

    .line 166
    :cond_2
    new-instance v2, Landroid/content/ComponentName;

    sget-object v3, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    const-class v4, Lcom/jmgo/setting/recovery/LaserIdleListenerService;

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v2}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    .line 168
    if-nez v0, :cond_3

    return v1

    .line 169
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaController;

    .line 170
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v2

    .line 171
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/media/session/PlaybackState;->getState()I

    move-result v2

    invoke-static {v2}, Lcom/jmgo/setting/recovery/LaserIdlePlaybackPolicy;->isActive(I)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_4

    .line 172
    return v1

    .line 173
    :cond_4
    goto :goto_0

    .line 174
    :cond_5
    const/4 v0, 0x0

    return v0

    .line 175
    :catchall_0
    move-exception v0

    .line 176
    const-string v2, "JMGO_LASER_IDLE"

    const-string v3, "PLAYBACK_STATE_UNKNOWN"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 177
    return v1
.end method

.method public static key(Landroid/content/Context;Landroid/view/KeyEvent;)V
    .locals 4

    .line 106
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 107
    :cond_0
    sget-object p1, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    if-nez p1, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    .line 108
    :cond_1
    const-class p0, Lcom/jmgo/setting/recovery/LaserIdleController;

    monitor-enter p0

    .line 109
    :try_start_0
    sget-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastInput:J

    .line 110
    sget-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastInput:J

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastHardInput:J

    .line 111
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 112
    sget-boolean p0, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    if-nez p0, :cond_2

    sget-boolean p0, Lcom/jmgo/setting/recovery/LaserIdleController;->turningOff:Z

    if-eqz p0, :cond_3

    :cond_2
    const-string p0, "remote-key"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserIdleController;->wake(Ljava/lang/String;)V

    .line 113
    :cond_3
    return-void

    .line 111
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 106
    :cond_4
    :goto_0
    return-void
.end method

.method private static label()Ljava/lang/String;
    .locals 3

    .line 321
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->configured()I

    move-result v0

    .line 322
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s272:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s273:Ljava/lang/String;

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s274:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$attachProjectionPage$2(Landroid/content/Context;Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 301
    const-string v0, "invoke"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 302
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/LaserIdleController;->showChoices(Landroid/content/Context;Landroid/view/View;)V

    .line 303
    return-object p2

    .line 305
    :cond_0
    const-string p0, "hashCode"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {p3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 306
    :cond_1
    const-string p0, "equals"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x0

    if-eqz p5, :cond_2

    aget-object p1, p5, p0

    if-ne p3, p1, :cond_2

    const/4 p0, 0x1

    :cond_2
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 307
    :cond_3
    const-string p0, "JMGO Settings+ laser idle"

    return-object p0
.end method

.method static synthetic lambda$showChoices$3(Landroid/widget/TextView;Landroid/content/Context;ZLandroid/view/View;Z)V
    .locals 0

    .line 380
    invoke-static {p1, p4, p2}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 381
    if-eqz p4, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    .line 382
    :cond_0
    if-eqz p2, :cond_1

    const p1, -0x330b24

    goto :goto_0

    :cond_1
    const p1, -0xe0e12

    .line 381
    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 383
    return-void
.end method

.method static synthetic lambda$showChoices$4(ILandroid/view/View;Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 4

    .line 385
    sget-object p3, Lcom/jmgo/setting/recovery/LaserIdleController;->MINUTES:[I

    aget p0, p3, p0

    .line 386
    sget-object p3, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    const-string v0, "jmgo_laser_idle_v1"

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p3

    .line 387
    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string v0, "minutes"

    invoke-interface {p3, v0, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 388
    const-class p3, Lcom/jmgo/setting/recovery/LaserIdleController;

    monitor-enter p3

    .line 389
    :try_start_0
    sget-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastInput:J

    .line 390
    sget-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastInput:J

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastHardInput:J

    .line 391
    monitor-exit p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 392
    if-nez p0, :cond_1

    sget-boolean p3, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    if-nez p3, :cond_0

    sget-boolean p3, Lcom/jmgo/setting/recovery/LaserIdleController;->turningOff:Z

    if-eqz p3, :cond_1

    :cond_0
    const-string p3, "user-disabled"

    invoke-static {p3}, Lcom/jmgo/setting/recovery/LaserIdleController;->wake(Ljava/lang/String;)V

    .line 393
    :cond_1
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    const-string v0, "setMTitleString"

    const-class v1, Ljava/lang/CharSequence;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p3, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    .line 394
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->label()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p3, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 395
    goto :goto_0

    :catchall_0
    move-exception p1

    const-string p3, "JMGO_LASER_IDLE"

    const-string v0, "ROW_LABEL_REFRESH"

    invoke-static {p3, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 396
    :goto_0
    const-string p1, "JMGO_LASER_IDLE"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "SETTING_CHANGED minutes="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    sget-object p1, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    const-string p3, "laser_idle"

    const-string v0, "setting"

    .line 398
    if-nez p0, :cond_2

    const-string p0, "disabled"

    goto :goto_1

    :cond_2
    const-string p0, "enabled"

    .line 397
    :goto_1
    invoke-static {p1, p3, v0, p0}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 399
    invoke-virtual {p2}, Landroid/widget/PopupWindow;->dismiss()V

    .line 400
    return-void

    .line 391
    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit p3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method static synthetic lambda$tick$0(J)V
    .locals 6

    .line 218
    const-class v0, Lcom/jmgo/setting/recovery/LaserIdleController;

    monitor-enter v0

    .line 219
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/LaserIdleController;->started:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->configured()I

    move-result v1

    if-lez v1, :cond_0

    sget-wide v4, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    cmp-long v1, p0, v4

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    .line 220
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 222
    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    sget-object v4, Lcom/jmgo/setting/recovery/LaserIdleController;->foreground:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/jmgo/setting/recovery/LaserIdleSourceGate;->protectedReason(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 223
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->isPlaybackActive()Z

    move-result v4

    .line 224
    if-eqz v1, :cond_6

    if-nez v4, :cond_6

    const-string v4, "IDLE_ALLOWED"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_3

    .line 229
    :cond_1
    invoke-static {v2}, Lcom/jmgo/setting/recovery/LaserIdleController;->nativeLed(I)I

    move-result v0

    .line 230
    if-ltz v0, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    sput-boolean v2, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    .line 231
    sput-boolean v3, Lcom/jmgo/setting/recovery/LaserIdleController;->turningOff:Z

    .line 232
    const-string v1, "JMGO_LASER_IDLE"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AUTO_OFF result="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " dark="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v2, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    const-string v1, "laser_idle"

    const-string v2, "auto_off"

    .line 234
    sget-boolean v3, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    if-eqz v3, :cond_3

    const-string v3, "success"

    goto :goto_2

    :cond_3
    const-string v3, "failed"

    .line 233
    :goto_2
    invoke-static {v0, v1, v2, v3}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    sget-boolean v0, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    if-eqz v0, :cond_5

    sget-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    cmp-long p0, p0, v0

    if-nez p0, :cond_4

    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->isPlaybackActive()Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "IDLE_ALLOWED"

    sget-object p1, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->foreground:Ljava/lang/String;

    .line 237
    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/LaserIdleSourceGate;->protectedReason(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 236
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    .line 238
    :cond_4
    const-string p0, "post-off-race"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserIdleController;->wake(Ljava/lang/String;)V

    .line 239
    :cond_5
    return-void

    .line 225
    :cond_6
    :goto_3
    sput-boolean v3, Lcom/jmgo/setting/recovery/LaserIdleController;->turningOff:Z

    .line 226
    if-eqz v1, :cond_7

    const-string p0, "JMGO_LASER_IDLE"

    const-string p1, "ACTIVE_USE off_cancelled"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    :cond_7
    return-void

    .line 220
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static synthetic lambda$wake$1(Ljava/lang/String;)V
    .locals 4

    .line 249
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/LaserIdleController;->nativeLed(I)I

    move-result v1

    .line 250
    if-ltz v1, :cond_0

    sput-boolean v0, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    .line 251
    :cond_0
    sput-boolean v0, Lcom/jmgo/setting/recovery/LaserIdleController;->waking:Z

    .line 252
    const-class v0, Lcom/jmgo/setting/recovery/LaserIdleController;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sput-wide v2, Lcom/jmgo/setting/recovery/LaserIdleController;->lastInput:J

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 253
    const-string v0, "JMGO_LASER_IDLE"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AUTO_WAKE reason="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " result="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " dark="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v2, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    sget-object p0, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    const-string v0, "laser_idle"

    const-string v2, "wake"

    .line 255
    if-ltz v1, :cond_1

    const-string v1, "success"

    goto :goto_0

    :cond_1
    const-string v1, "failed"

    .line 254
    :goto_0
    invoke-static {p0, v0, v2, v1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    return-void

    .line 252
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static nativeLed(I)I
    .locals 8

    .line 260
    const-string v0, "LASER_IDLE_LED"

    invoke-static {v0}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->allowHardwareAction(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/16 p0, -0x63

    return p0

    .line 261
    :cond_0
    nop

    .line 263
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.os.ServiceManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getService"

    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 264
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 265
    const-string v3, "jmgomiddle-01"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder;

    .line 266
    if-nez v1, :cond_1

    .line 284
    nop

    .line 285
    nop

    .line 266
    const/4 p0, -0x1

    return p0

    .line 267
    :cond_1
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 268
    :try_start_2
    const-string v5, "com.jmgo.middleware.service.IJmGOSystemService"

    invoke-virtual {v3, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 269
    const/4 v5, 0x5

    const/4 v6, 0x0

    invoke-interface {v1, v5, v3, v4, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v1, :cond_4

    .line 284
    nop

    .line 285
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    :cond_2
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 269
    :cond_3
    const/4 p0, -0x2

    return p0

    .line 270
    :cond_4
    :try_start_3
    invoke-virtual {v4}, Landroid/os/Parcel;->readException()V

    .line 271
    invoke-virtual {v4}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 272
    if-nez v1, :cond_7

    .line 284
    nop

    .line 285
    if-eqz v4, :cond_5

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    :cond_5
    if-eqz v3, :cond_6

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 272
    :cond_6
    const/4 p0, -0x3

    return p0

    .line 273
    :cond_7
    :try_start_4
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 274
    const-string v7, "com.jmgo.middleware.dlp.IJmGODlpManagerService"

    invoke-virtual {v5, v7}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 275
    const/16 v7, 0x78

    invoke-virtual {v5, v7}, Landroid/os/Parcel;->writeInt(I)V

    .line 276
    invoke-virtual {v5, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 277
    invoke-interface {v1, v2, v5, v0, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-nez v1, :cond_c

    .line 284
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    :cond_8
    if-eqz v5, :cond_9

    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 285
    :cond_9
    if-eqz v4, :cond_a

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    :cond_a
    if-eqz v3, :cond_b

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 277
    :cond_b
    const/4 p0, -0x4

    return p0

    .line 278
    :cond_c
    :try_start_6
    invoke-virtual {v0}, Landroid/os/Parcel;->readException()V

    .line 279
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 284
    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    :cond_d
    if-eqz v5, :cond_e

    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 285
    :cond_e
    if-eqz v4, :cond_f

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    :cond_f
    if-eqz v3, :cond_10

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 279
    :cond_10
    return p0

    .line 280
    :catchall_0
    move-exception v1

    move-object v2, v1

    move-object v1, v0

    goto :goto_1

    :catchall_1
    move-exception v1

    move-object v5, v0

    goto :goto_0

    :catchall_2
    move-exception v1

    move-object v4, v0

    move-object v5, v4

    :goto_0
    move-object v2, v1

    move-object v1, v5

    :goto_1
    move-object v0, v3

    goto :goto_2

    :catchall_3
    move-exception v1

    move-object v4, v0

    move-object v5, v4

    move-object v2, v1

    move-object v1, v5

    .line 281
    :goto_2
    :try_start_7
    const-string v3, "JMGO_LASER_IDLE"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "NATIVE_LED_ERROR state="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 282
    nop

    .line 284
    if-eqz v1, :cond_11

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    :cond_11
    if-eqz v5, :cond_12

    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 285
    :cond_12
    if-eqz v4, :cond_13

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    :cond_13
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 282
    :cond_14
    const/4 p0, -0x5

    return p0

    .line 284
    :catchall_4
    move-exception p0

    if-eqz v1, :cond_15

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    :cond_15
    if-eqz v5, :cond_16

    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 285
    :cond_16
    if-eqz v4, :cond_17

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    :cond_17
    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 286
    :cond_18
    throw p0
.end method

.method private static showChoices(Landroid/content/Context;Landroid/view/View;)V
    .locals 17

    .line 331
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "sans-serif-medium"

    const-string v3, "JMGO_LASER_IDLE"

    :try_start_0
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 332
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 333
    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {v0, v6}, Lcom/jmgo/setting/recovery/LaserIdleController;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41880000    # 17.0f

    invoke-static {v0, v8}, Lcom/jmgo/setting/recovery/LaserIdleController;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v6}, Lcom/jmgo/setting/recovery/LaserIdleController;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v8}, Lcom/jmgo/setting/recovery/LaserIdleController;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v4, v7, v9, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 334
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayPanel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 338
    new-instance v6, Landroid/widget/PopupWindow;

    const/high16 v7, 0x43cd0000    # 410.0f

    invoke-static {v0, v7}, Lcom/jmgo/setting/recovery/LaserIdleController;->dp(Landroid/content/Context;F)I

    move-result v7

    const/4 v8, -0x2

    invoke-direct {v6, v4, v7, v8, v5}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 340
    new-instance v7, Landroid/graphics/drawable/ColorDrawable;

    const/4 v9, 0x0

    invoke-direct {v7, v9}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v6, v7}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 341
    invoke-virtual {v6, v5}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 342
    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v0, v7}, Lcom/jmgo/setting/recovery/LaserIdleController;->dp(Landroid/content/Context;F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v6, v10}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 343
    const/4 v10, 0x2

    invoke-virtual {v6, v10}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    .line 345
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 346
    sget-object v12, Lcom/jmgo/setting/plus/Tr;->s275:Ljava/lang/String;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 347
    const/high16 v12, 0x41980000    # 19.0f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 348
    const v12, -0xe0e12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 349
    invoke-static {v2, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 350
    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 351
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x420c0000    # 35.0f

    invoke-static {v0, v14}, Lcom/jmgo/setting/recovery/LaserIdleController;->dp(Landroid/content/Context;F)I

    move-result v14

    const/4 v15, -0x1

    invoke-direct {v13, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 353
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 354
    sget-object v13, Lcom/jmgo/setting/plus/Tr;->s276:Ljava/lang/String;

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 355
    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 356
    const v13, -0x403733

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 357
    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 358
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v15, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 359
    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v0, v8}, Lcom/jmgo/setting/recovery/LaserIdleController;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 360
    invoke-virtual {v4, v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 361
    nop

    .line 362
    move v8, v9

    move v10, v8

    :goto_0
    sget-object v11, Lcom/jmgo/setting/recovery/LaserIdleController;->MINUTES:[I

    array-length v11, v11

    if-ge v8, v11, :cond_1

    .line 363
    sget-object v11, Lcom/jmgo/setting/recovery/LaserIdleController;->MINUTES:[I

    aget v11, v11, v8

    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->configured()I

    move-result v13

    if-ne v11, v13, :cond_0

    move v10, v8

    .line 362
    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 364
    :cond_1
    nop

    .line 365
    const/4 v8, 0x0

    move v11, v9

    :goto_1
    sget-object v13, Lcom/jmgo/setting/recovery/LaserIdleController;->MINUTES:[I

    array-length v13, v13

    if-ge v11, v13, :cond_7

    .line 366
    nop

    .line 367
    if-ne v11, v10, :cond_2

    move v13, v5

    goto :goto_2

    :cond_2
    move v13, v9

    .line 368
    :goto_2
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 369
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v13, :cond_3

    const-string v16, "\u2713   "

    goto :goto_3

    :cond_3
    const-string v16, "     "

    :goto_3
    move-object/from16 v15, v16

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    sget-object v15, Lcom/jmgo/setting/recovery/LaserIdleController;->CHOICES:[Ljava/lang/String;

    aget-object v15, v15, v11

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v14, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 370
    const/high16 v12, 0x41700000    # 15.0f

    invoke-virtual {v14, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 371
    if-eqz v13, :cond_4

    const v15, -0x330b24

    goto :goto_4

    :cond_4
    const v15, -0xe0e12

    :goto_4
    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 372
    const/16 v15, 0x10

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 373
    nop

    .line 374
    if-eqz v13, :cond_5

    move-object v15, v2

    goto :goto_5

    :cond_5
    const-string v15, "sans-serif"

    .line 373
    :goto_5
    invoke-static {v15, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 375
    invoke-static {v0, v12}, Lcom/jmgo/setting/recovery/LaserIdleController;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v7}, Lcom/jmgo/setting/recovery/LaserIdleController;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v14, v12, v9, v15, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 376
    invoke-virtual {v14, v5}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 377
    invoke-virtual {v14, v5}, Landroid/widget/TextView;->setClickable(Z)V

    .line 378
    invoke-static {v0, v9, v13}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    invoke-virtual {v14, v12}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 379
    new-instance v12, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda0;

    invoke-direct {v12, v14, v0, v13}, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;Landroid/content/Context;Z)V

    invoke-virtual {v14, v12}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 384
    new-instance v12, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda1;

    invoke-direct {v12, v11, v1, v6}, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda1;-><init>(ILandroid/view/View;Landroid/widget/PopupWindow;)V

    invoke-virtual {v14, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 401
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x42300000    # 44.0f

    invoke-static {v0, v15}, Lcom/jmgo/setting/recovery/LaserIdleController;->dp(Landroid/content/Context;F)I

    move-result v15

    const/4 v5, -0x1

    invoke-direct {v12, v5, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 402
    const/high16 v15, 0x40a00000    # 5.0f

    invoke-static {v0, v15}, Lcom/jmgo/setting/recovery/LaserIdleController;->dp(Landroid/content/Context;F)I

    move-result v15

    iput v15, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 403
    invoke-virtual {v4, v14, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 404
    if-eqz v13, :cond_6

    move-object v8, v14

    .line 365
    :cond_6
    add-int/lit8 v11, v11, 0x1

    move v15, v5

    const/4 v5, 0x1

    const v12, -0xe0e12

    goto/16 :goto_1

    .line 406
    :cond_7
    const/16 v0, 0x11

    invoke-virtual {v6, v1, v0, v9, v9}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 407
    if-eqz v8, :cond_8

    invoke-virtual {v8}, Landroid/widget/TextView;->requestFocus()Z

    .line 408
    :cond_8
    const-string v0, "CHOICES_SHOWN graphite_projection_anchor"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 409
    goto :goto_6

    :catchall_0
    move-exception v0

    const-string v1, "CHOICES_FAILED"

    invoke-static {v3, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 410
    :goto_6
    return-void
.end method

.method public static start(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 3

    .line 85
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    .line 86
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastInput:J

    .line 87
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastHardInput:J

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastAcceptedScroll:J

    sput-wide v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastHeartbeat:J

    .line 88
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/LaserIdleController;->wasPlaying:Z

    const-string v0, ""

    sput-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastProtectedReason:Ljava/lang/String;

    sput-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->foreground:Ljava/lang/String;

    .line 90
    :try_start_0
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    .line 91
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 92
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/jmgo/setting/recovery/LaserIdleController;->foreground:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 93
    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    .line 94
    const/4 p0, -0x1

    sput p0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastHeartbeatMinutes:I

    .line 95
    sget-boolean p0, Lcom/jmgo/setting/recovery/LaserIdleController;->started:Z

    if-nez p0, :cond_1

    const/4 p0, 0x1

    sput-boolean p0, Lcom/jmgo/setting/recovery/LaserIdleController;->started:Z

    sget-object p0, Lcom/jmgo/setting/recovery/LaserIdleController;->MAIN:Landroid/os/Handler;

    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->POLL:Ljava/lang/Runnable;

    const-wide/16 v1, 0x2ee0

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 96
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "START minutes="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->configured()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "JMGO_LASER_IDLE"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    sget-object p0, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    const-string v0, "service"

    const-string v1, "started"

    const-string v2, "laser_idle"

    invoke-static {p0, v2, v0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    return-void
.end method

.method public static stop()V
    .locals 5

    .line 100
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/LaserIdleController;->started:Z

    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/jmgo/setting/recovery/LaserIdleController;->POLL:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 101
    const-class v0, Lcom/jmgo/setting/recovery/LaserIdleController;

    monitor-enter v0

    :try_start_0
    sget-wide v1, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sput-wide v1, Lcom/jmgo/setting/recovery/LaserIdleController;->lastInput:J

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    sget-boolean v0, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/jmgo/setting/recovery/LaserIdleController;->turningOff:Z

    if-eqz v0, :cond_1

    :cond_0
    const-string v0, "service-stopped"

    invoke-static {v0}, Lcom/jmgo/setting/recovery/LaserIdleController;->wake(Ljava/lang/String;)V

    .line 103
    :cond_1
    const-string v0, "JMGO_LASER_IDLE"

    const-string v1, "STOP"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    return-void

    .line 101
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static tick()V
    .locals 12

    .line 181
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->configured()I

    move-result v0

    .line 182
    if-nez v0, :cond_0

    return-void

    .line 183
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->isPlaybackActive()Z

    move-result v1

    .line 184
    sget-object v2, Lcom/jmgo/setting/recovery/LaserIdleController;->app:Landroid/content/Context;

    sget-object v3, Lcom/jmgo/setting/recovery/LaserIdleController;->foreground:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/LaserIdleSourceGate;->protectedReason(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 185
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v1, :cond_2

    const-string v5, "IDLE_ALLOWED"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    :cond_1
    move v5, v3

    goto :goto_1

    :cond_2
    :goto_0
    move v5, v4

    .line 186
    :goto_1
    if-eqz v1, :cond_3

    const-string v2, "PLAYBACK_ACTIVE"

    .line 187
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 188
    const-wide/16 v8, 0x1

    if-eqz v5, :cond_7

    .line 189
    const-class v1, Lcom/jmgo/setting/recovery/LaserIdleController;

    monitor-enter v1

    .line 190
    :try_start_0
    sget-wide v10, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    add-long/2addr v10, v8

    sput-wide v10, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    .line 191
    sput-wide v6, Lcom/jmgo/setting/recovery/LaserIdleController;->lastInput:J

    .line 192
    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->lastProtectedReason:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 193
    const-string v0, "JMGO_LASER_IDLE"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PROTECTED_USE "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " countdown_suspended"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    :cond_4
    sput-object v2, Lcom/jmgo/setting/recovery/LaserIdleController;->lastProtectedReason:Ljava/lang/String;

    .line 195
    sput-boolean v4, Lcom/jmgo/setting/recovery/LaserIdleController;->wasPlaying:Z

    .line 196
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 197
    sget-boolean v0, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    if-nez v0, :cond_5

    sget-boolean v0, Lcom/jmgo/setting/recovery/LaserIdleController;->turningOff:Z

    if-eqz v0, :cond_6

    :cond_5
    const-string v0, "use-resumed"

    invoke-static {v0}, Lcom/jmgo/setting/recovery/LaserIdleController;->wake(Ljava/lang/String;)V

    .line 198
    :cond_6
    return-void

    .line 196
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 200
    :cond_7
    const-class v1, Lcom/jmgo/setting/recovery/LaserIdleController;

    monitor-enter v1

    .line 201
    :try_start_2
    sget-boolean v2, Lcom/jmgo/setting/recovery/LaserIdleController;->wasPlaying:Z

    if-eqz v2, :cond_8

    .line 202
    sget-wide v10, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    add-long/2addr v10, v8

    sput-wide v10, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    sput-wide v6, Lcom/jmgo/setting/recovery/LaserIdleController;->lastInput:J

    sput-boolean v3, Lcom/jmgo/setting/recovery/LaserIdleController;->wasPlaying:Z

    .line 203
    const-string v2, "JMGO_LASER_IDLE"

    const-string v3, "NO_PROTECTED_USE countdown_resumed"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    :cond_8
    const-string v2, "IDLE_ALLOWED"

    sput-object v2, Lcom/jmgo/setting/recovery/LaserIdleController;->lastProtectedReason:Ljava/lang/String;

    .line 206
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 207
    sget-boolean v1, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    if-nez v1, :cond_d

    sget-boolean v1, Lcom/jmgo/setting/recovery/LaserIdleController;->turningOff:Z

    if-nez v1, :cond_d

    sget-boolean v1, Lcom/jmgo/setting/recovery/LaserIdleController;->waking:Z

    if-eqz v1, :cond_9

    goto :goto_3

    .line 208
    :cond_9
    sget-wide v1, Lcom/jmgo/setting/recovery/LaserIdleController;->lastInput:J

    sub-long/2addr v6, v1

    .line 209
    invoke-static {v0, v6, v7}, Lcom/jmgo/setting/recovery/LaserIdleController;->heartbeat(IJ)V

    .line 210
    invoke-static {v0, v6, v7}, Lcom/jmgo/setting/recovery/LaserIdleInputPolicy;->shouldTurnOff(IJ)Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 212
    :cond_a
    const-class v0, Lcom/jmgo/setting/recovery/LaserIdleController;

    monitor-enter v0

    .line 213
    :try_start_3
    sget-boolean v1, Lcom/jmgo/setting/recovery/LaserIdleController;->turningOff:Z

    if-nez v1, :cond_c

    sget-boolean v1, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    if-nez v1, :cond_c

    sget-boolean v1, Lcom/jmgo/setting/recovery/LaserIdleController;->waking:Z

    if-eqz v1, :cond_b

    goto :goto_2

    .line 214
    :cond_b
    sput-boolean v4, Lcom/jmgo/setting/recovery/LaserIdleController;->turningOff:Z

    sget-wide v1, Lcom/jmgo/setting/recovery/LaserIdleController;->generation:J

    .line 215
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 216
    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda4;

    invoke-direct {v3, v1, v2}, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda4;-><init>(J)V

    invoke-interface {v0, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 240
    return-void

    .line 213
    :cond_c
    :goto_2
    :try_start_4
    monitor-exit v0

    return-void

    .line 215
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v1

    .line 207
    :cond_d
    :goto_3
    return-void

    .line 206
    :catchall_2
    move-exception v0

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw v0
.end method

.method private static wake(Ljava/lang/String;)V
    .locals 2

    .line 242
    const-class v0, Lcom/jmgo/setting/recovery/LaserIdleController;

    monitor-enter v0

    .line 243
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/LaserIdleController;->waking:Z

    if-nez v1, :cond_1

    sget-boolean v1, Lcom/jmgo/setting/recovery/LaserIdleController;->dark:Z

    if-nez v1, :cond_0

    sget-boolean v1, Lcom/jmgo/setting/recovery/LaserIdleController;->turningOff:Z

    if-nez v1, :cond_0

    goto :goto_0

    .line 244
    :cond_0
    const/4 v1, 0x1

    sput-boolean v1, Lcom/jmgo/setting/recovery/LaserIdleController;->waking:Z

    .line 245
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 246
    sget-object v0, Lcom/jmgo/setting/recovery/LaserIdleController;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 257
    return-void

    .line 243
    :cond_1
    :goto_0
    :try_start_1
    monitor-exit v0

    return-void

    .line 245
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
