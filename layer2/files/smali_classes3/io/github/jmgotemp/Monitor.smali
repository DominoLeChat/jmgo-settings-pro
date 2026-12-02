.class public final Lio/github/jmgotemp/Monitor;
.super Ljava/lang/Object;
.source "Monitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/jmgotemp/Monitor$Listener;
    }
.end annotation


# static fields
.field private static final DLP:Ljava/lang/String; = "com.jmgo.middleware.dlp.IJmGODlpManagerService"

.field private static final FAN_CTL_MODELS:[Ljava/lang/String;

.field static final FAN_HI_LEVEL:I = 0x7

.field private static final IDX_APERTURE:I = 0x213

.field private static final IDX_BRIGHTNESS:I = 0x200

.field private static final IDX_BRIGHTNESS_MODE:I = 0x64

.field private static final IDX_FAN_DUTY:I = 0xa7

.field private static final IDX_FAN_MODE:I = 0x70

.field private static final IDX_FAN_STATUS:I = 0x76

.field private static final IDX_FAN_TARGET:I = 0x11a

.field private static final IDX_LENS:I = 0x138

.field private static final IDX_OVERLAP_LEVEL:I = 0x334

.field private static final IDX_TEMPS:I = 0x105

.field private static final LASER_SENSOR:[I

.field static final MODE_WHITE:I = 0x16

.field private static final NAMES:[[Ljava/lang/String;

.field private static final SRC:Ljava/lang/String; = "com.jmgo.middleware.tv.IJmGOTvInputSrcService"

.field private static final SYS:Ljava/lang/String; = "com.jmgo.middleware.service.IJmGOSystemService"

.field private static final TACH_PERIOD_MS:J = 0x1388L

.field private static final T_GET:I = 0x2

.field private static final T_GET_ARRAY:I = 0x6

.field private static final T_GET_STRING:I = 0x4

.field private static final T_SET:I = 0x1

.field private static instance:Lio/github/jmgotemp/Monitor;


# instance fields
.field private capBase:Ljava/lang/Integer;

.field private configName:Ljava/lang/String;

.field private coolType:Ljava/lang/String;

.field private final ctx:Landroid/content/Context;

.field private dlp:Landroid/os/IBinder;

.field private dlpVersion:Ljava/lang/String;

.field private dmdDlpCfg:[D

.field private dmdMux:[D

.field private fanApplied:Ljava/lang/Integer;

.field private fanAuto:I

.field private volatile fanBoot:Z

.field private volatile fanHi:Ljava/lang/Integer;

.field private volatile fanLo:Ljava/lang/Integer;

.field private volatile fanLoaded:Z

.field private fanOpts:[I

.field private fastUsers:I

.field private final history:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private final laserIdx:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private lastFan1:Ljava/lang/Integer;

.field private lastFan2:Ljava/lang/Integer;

.field private lastHistory:J

.field private volatile latest:Lorg/json/JSONObject;

.field private limits:Lorg/json/JSONObject;

.field private final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/github/jmgotemp/Monitor$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private maxCpu:Ljava/lang/Integer;

.field private maxDmd:Ljava/lang/Double;

.field private maxLaser:Ljava/lang/Double;

.field private final modeCurrents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation
.end field

.field private nextTachAt:J

.field private prevCpu:[J

.field private final rnd:Ljava/util/Random;

.field private final sessionStart:J

.field private sleeping:Z

.field private src:Landroid/os/IBinder;

.field private thrState:Z

.field private thrStreak:I

.field private thread:Ljava/lang/Thread;

.field private throttleFirst:Ljava/lang/Long;

.field private throttleSince:Ljava/lang/Long;

.field private users:I

.field private zeroFan1:I

.field private zeroFan2:I


# direct methods
.method public static synthetic $r8$lambda$kn_lFUzqJE6zV62GRxJEcc60yjU(Lio/github/jmgotemp/Monitor;)V
    .locals 0

    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->loop()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 14

    .line 55
    const-string v6, "K940"

    const-string v7, "K941"

    const-string v0, "K981"

    const-string v1, "K983"

    const-string v2, "KD11"

    const-string v3, "KD21"

    const-string v4, "K930"

    const-string v5, "K931"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/github/jmgotemp/Monitor;->FAN_CTL_MODELS:[Ljava/lang/String;

    .line 457
    const-string v0, "K981CN"

    const-string v1, "JMGO N5 Pro"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "KD11CN"

    const-string v1, "JMGO N5S Ultra Max"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "KD11AX"

    const-string v1, "JMGO IRIS Ultra Max"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "K931AO"

    const-string v1, "JMGO N3 Ultimate"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "S70A"

    const-string v1, "JMGO N1"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "H80A"

    const-string v1, "JMGO N1 Pro"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "K92A"

    const-string v1, "JMGO N1S Infinity"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "K93A"

    const-string v1, "JMGO N1S Pro"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "K610AO"

    const-string v1, "JMGO N1S SE"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "T91A"

    const-string v1, "JMGO O2S Ultra"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "m7642_JmGO_H79P"

    const-string v1, "JMGO O1"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "m7642_JmGO_T72A"

    const-string v1, "JMGO O1 Pro"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v13

    filled-new-array/range {v2 .. v13}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/github/jmgotemp/Monitor;->NAMES:[[Ljava/lang/String;

    .line 588
    const/16 v0, 0xc

    const/16 v1, 0xe

    const/4 v2, 0x0

    const/16 v3, 0xa

    const/16 v4, 0xb

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lio/github/jmgotemp/Monitor;->LASER_SENSOR:[I

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lio/github/jmgotemp/Monitor;->history:Ljava/util/ArrayDeque;

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/jmgotemp/Monitor;->listeners:Ljava/util/List;

    .line 72
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lio/github/jmgotemp/Monitor;->latest:Lorg/json/JSONObject;

    .line 79
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    iput-wide v0, p0, Lio/github/jmgotemp/Monitor;->sessionStart:J

    .line 90
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lio/github/jmgotemp/Monitor;->rnd:Ljava/util/Random;

    .line 106
    const/4 v0, -0x1

    iput v0, p0, Lio/github/jmgotemp/Monitor;->fanAuto:I

    .line 107
    const/4 v0, 0x0

    new-array v1, v0, [I

    iput-object v1, p0, Lio/github/jmgotemp/Monitor;->fanOpts:[I

    .line 585
    new-array v1, v0, [D

    iput-object v1, p0, Lio/github/jmgotemp/Monitor;->dmdMux:[D

    new-array v0, v0, [D

    iput-object v0, p0, Lio/github/jmgotemp/Monitor;->dmdDlpCfg:[D

    .line 587
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Lio/github/jmgotemp/Monitor;->laserIdx:Ljava/util/Set;

    .line 589
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/jmgotemp/Monitor;->modeCurrents:Ljava/util/List;

    .line 109
    iput-object p1, p0, Lio/github/jmgotemp/Monitor;->ctx:Landroid/content/Context;

    return-void
.end method

.method private allowed(I)Z
    .locals 6

    .line 366
    const/4 v0, 0x1

    if-gtz p1, :cond_0

    return v0

    .line 367
    :cond_0
    iget-object v1, p0, Lio/github/jmgotemp/Monitor;->fanOpts:[I

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget v5, v1, v4

    if-ne v5, p1, :cond_1

    return v0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 368
    :cond_2
    return v3
.end method

.method private declared-synchronized applyFanTarget(Lorg/json/JSONObject;Ljava/lang/Integer;Z)Ljava/lang/Integer;
    .locals 6

    monitor-enter p0

    .line 405
    if-eqz p1, :cond_c

    :try_start_0
    const-string v0, "brightness_mode"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0x16

    if-ne v0, v2, :cond_0

    goto/16 :goto_6

    .line 407
    :cond_0
    const/16 v0, 0x11a

    if-nez p2, :cond_1

    :try_start_1
    invoke-direct {p0, v0}, Lio/github/jmgotemp/Monitor;->getInt(I)Ljava/lang/Integer;

    move-result-object p2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 418
    :catch_0
    move-exception p1

    goto/16 :goto_5

    .line 408
    :cond_1
    :goto_0
    if-nez p2, :cond_2

    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 409
    :cond_2
    :try_start_2
    invoke-static {p1}, Lio/github/jmgotemp/Monitor;->useHi(Lorg/json/JSONObject;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lio/github/jmgotemp/Monitor;->fanHi:Ljava/lang/Integer;

    goto :goto_1

    :cond_3
    iget-object p1, p0, Lio/github/jmgotemp/Monitor;->fanLo:Ljava/lang/Integer;

    .line 410
    :goto_1
    if-nez p1, :cond_4

    move v2, v1

    goto :goto_2

    :cond_4
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 411
    :goto_2
    iget-object v3, p0, Lio/github/jmgotemp/Monitor;->fanApplied:Ljava/lang/Integer;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_6

    if-nez p1, :cond_5

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-lez v3, :cond_7

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {p0, v3}, Lio/github/jmgotemp/Monitor;->allowed(I)Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, p0, Lio/github/jmgotemp/Monitor;->fanLo:Ljava/lang/Integer;

    if-nez v3, :cond_5

    iget-object v3, p0, Lio/github/jmgotemp/Monitor;->fanHi:Ljava/lang/Integer;

    if-eqz v3, :cond_7

    :cond_5
    move v4, v5

    goto :goto_3

    .line 412
    :cond_6
    iget-object v3, p0, Lio/github/jmgotemp/Monitor;->fanApplied:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eq v3, v2, :cond_7

    move v4, v5

    .line 413
    :cond_7
    :goto_3
    if-eqz p1, :cond_9

    if-nez v4, :cond_8

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v1, :cond_9

    :cond_8
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eq v3, v2, :cond_9

    invoke-direct {p0, v0, v2}, Lio/github/jmgotemp/Monitor;->setInt(II)I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    move-object p2, p1

    goto :goto_4

    .line 416
    :cond_9
    if-nez p1, :cond_b

    if-nez v4, :cond_a

    if-eqz p3, :cond_b

    :cond_a
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-lez p1, :cond_b

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lio/github/jmgotemp/Monitor;->allowed(I)Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-direct {p0, v0, v1}, Lio/github/jmgotemp/Monitor;->setInt(II)I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    move-object p2, p1

    .line 417
    :cond_b
    :goto_4
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lio/github/jmgotemp/Monitor;->fanApplied:Ljava/lang/Integer;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 418
    :goto_5
    nop

    .line 419
    monitor-exit p0

    return-object p2

    .line 404
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 405
    :cond_c
    :goto_6
    monitor-exit p0

    return-object p2
.end method

.method private asleep()Z
    .locals 4

    .line 137
    const-string v0, "sys.jmgo.sleep"

    invoke-static {v0}, Lio/github/jmgotemp/Monitor;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 140
    :cond_0
    const-string v0, "jmgo.system.power.state"

    invoke-static {v0}, Lio/github/jmgotemp/Monitor;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 141
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "0"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 143
    :cond_1
    const/4 v0, 0x0

    :try_start_0
    iget-object v2, p0, Lio/github/jmgotemp/Monitor;->ctx:Landroid/content/Context;

    const-string v3, "power"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    .line 144
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    move v1, v0

    :goto_0
    return v1

    .line 145
    :catchall_0
    move-exception v1

    return v0
.end method

.method private bootId()I
    .locals 4

    .line 326
    :try_start_0
    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "boot_count"

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 327
    if-ltz v0, :cond_0

    return v0

    .line 328
    :catchall_0
    move-exception v0

    :cond_0
    nop

    .line 329
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    div-long/2addr v0, v2

    long-to-int v0, v0

    neg-int v0, v0

    return v0
.end method

.method static bootTargetSaved(Landroid/content/Context;)Z
    .locals 2

    .line 336
    const-string v0, "overlay"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 337
    const-string v0, "fan_boot"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "fan_lo"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-gtz v0, :cond_0

    const-string v0, "fan_hi"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-lez p0, :cond_1

    :cond_0
    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private cpuUsage()I
    .locals 15

    .line 660
    const-string v0, "/proc/stat"

    invoke-static {v0}, Lio/github/jmgotemp/Monitor;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 661
    const/4 v1, -0x1

    if-eqz v0, :cond_7

    const-string v2, "cpu "

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_4

    .line 662
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v2, "\\s+"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 663
    array-length v2, v0

    const/16 v3, 0x8

    if-ge v2, v3, :cond_1

    return v1

    .line 664
    :cond_1
    array-length v2, v0

    const/4 v4, 0x1

    sub-int/2addr v2, v4

    new-array v5, v2, [J

    .line 665
    move v6, v4

    :goto_0
    array-length v7, v0

    if-ge v6, v7, :cond_2

    add-int/lit8 v7, v6, -0x1

    :try_start_0
    aget-object v8, v0, v6

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    aput-wide v8, v5, v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    return v1

    .line 666
    :cond_2
    const/4 v0, 0x3

    aget-wide v6, v5, v0

    const/4 v0, 0x4

    const-wide/16 v8, 0x0

    if-le v2, v0, :cond_3

    aget-wide v10, v5, v0

    goto :goto_1

    :cond_3
    move-wide v10, v8

    :goto_1
    add-long/2addr v6, v10

    .line 667
    const/4 v0, 0x0

    move v10, v0

    move-wide v11, v8

    :goto_2
    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v13

    if-ge v10, v13, :cond_4

    aget-wide v13, v5, v10

    add-long/2addr v11, v13

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 668
    :cond_4
    const/4 v2, 0x2

    new-array v2, v2, [J

    aput-wide v11, v2, v0

    aput-wide v6, v2, v4

    .line 669
    iget-object v3, p0, Lio/github/jmgotemp/Monitor;->prevCpu:[J

    iput-object v2, p0, Lio/github/jmgotemp/Monitor;->prevCpu:[J

    .line 670
    if-eqz v3, :cond_6

    aget-wide v5, v2, v0

    aget-wide v10, v3, v0

    cmp-long v5, v5, v10

    if-gtz v5, :cond_5

    goto :goto_3

    .line 671
    :cond_5
    aget-wide v5, v2, v0

    aget-wide v0, v3, v0

    sub-long/2addr v5, v0

    aget-wide v0, v2, v4

    aget-wide v2, v3, v4

    sub-long/2addr v0, v2

    .line 672
    sub-long v0, v5, v0

    long-to-double v0, v0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v2

    long-to-double v2, v5

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    const-wide/16 v2, 0x64

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-static {v8, v9, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    return v0

    .line 670
    :cond_6
    :goto_3
    return v1

    .line 661
    :cond_7
    :goto_4
    return v1
.end method

.method private dlp()Landroid/os/IBinder;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 228
    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->dlp:Landroid/os/IBinder;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->dlp:Landroid/os/IBinder;

    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->dlp:Landroid/os/IBinder;

    return-object v0

    .line 229
    :cond_0
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 230
    const-class v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getService"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 231
    const-string v1, "jmgomiddle-01"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 232
    if-eqz v0, :cond_2

    .line 233
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 235
    :try_start_0
    const-string v3, "com.jmgo.middleware.service.IJmGOSystemService"

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 236
    const/4 v3, 0x5

    const/4 v4, 0x0

    invoke-interface {v0, v3, v1, v2, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 237
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    .line 238
    invoke-virtual {v2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    iput-object v0, p0, Lio/github/jmgotemp/Monitor;->dlp:Landroid/os/IBinder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 239
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 240
    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->dlp:Landroid/os/IBinder;

    if-eqz v0, :cond_1

    .line 241
    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->dlp:Landroid/os/IBinder;

    return-object v0

    .line 240
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no_dlp"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 239
    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    throw v0

    .line 232
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no_service"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static dlpVersionInt(Ljava/lang/String;)I
    .locals 5

    .line 604
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 605
    :cond_0
    const-string v1, "\\d+"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 606
    const/16 v1, 0x64

    const/16 v2, 0xa

    const/4 v3, 0x1

    filled-new-array {v1, v2, v3}, [I

    move-result-object v1

    move v2, v0

    .line 607
    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x3

    if-ge v0, v3, :cond_1

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v4, v0, 0x1

    aget v0, v1, v0

    mul-int/2addr v3, v0

    add-int/2addr v2, v3

    move v0, v4

    goto :goto_0

    .line 608
    :cond_1
    return v2
.end method

.method private dmdByDlp(Ljava/lang/String;)Z
    .locals 10

    .line 613
    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->dmdMux:[D

    .line 615
    array-length v1, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_0

    aget-wide v4, v0, v3

    const-wide/high16 v6, -0x4000000000000000L    # -2.0

    cmpl-double v1, v4, v6

    if-nez v1, :cond_0

    return v2

    .line 616
    :cond_0
    array-length v1, v0

    if-eqz v1, :cond_5

    aget-wide v4, v0, v3

    const-wide/16 v6, 0x0

    cmpg-double v1, v4, v6

    if-gez v1, :cond_1

    goto :goto_1

    .line 617
    :cond_1
    array-length v1, v0

    const/4 v4, 0x7

    const/4 v5, 0x6

    if-lt v1, v4, :cond_3

    aget-wide v8, v0, v5

    cmpl-double v1, v8, v6

    if-lez v1, :cond_3

    .line 618
    invoke-static {p1}, Lio/github/jmgotemp/Monitor;->dlpVersionInt(Ljava/lang/String;)I

    move-result p1

    .line 619
    int-to-double v6, p1

    aget-wide v8, v0, v5

    cmpl-double v1, v6, v8

    if-ltz v1, :cond_2

    return v2

    .line 620
    :cond_2
    if-lez p1, :cond_3

    return v3

    .line 622
    :cond_3
    array-length p1, v0

    if-lt p1, v5, :cond_4

    const/4 p1, 0x5

    aget-wide v0, v0, p1

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpl-double p1, v0, v4

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    move v2, v3

    :goto_0
    return v2

    .line 616
    :cond_5
    :goto_1
    return v3
.end method

.method static fanCtlModel(Ljava/lang/String;)Z
    .locals 5

    .line 313
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 314
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 315
    sget-object v1, Lio/github/jmgotemp/Monitor;->FAN_CTL_MODELS:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 316
    :cond_2
    return v0
.end method

.method public static declared-synchronized get(Landroid/content/Context;)Lio/github/jmgotemp/Monitor;
    .locals 2

    const-class v0, Lio/github/jmgotemp/Monitor;

    monitor-enter v0

    .line 63
    :try_start_0
    sget-object v1, Lio/github/jmgotemp/Monitor;->instance:Lio/github/jmgotemp/Monitor;

    if-nez v1, :cond_0

    new-instance v1, Lio/github/jmgotemp/Monitor;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lio/github/jmgotemp/Monitor;-><init>(Landroid/content/Context;)V

    sput-object v1, Lio/github/jmgotemp/Monitor;->instance:Lio/github/jmgotemp/Monitor;

    .line 64
    :cond_0
    sget-object p0, Lio/github/jmgotemp/Monitor;->instance:Lio/github/jmgotemp/Monitor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 62
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private getArray(I)[I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 284
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 286
    :try_start_0
    const-string v2, "com.jmgo.middleware.dlp.IJmGODlpManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 287
    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->dlp()Landroid/os/IBinder;

    move-result-object p1

    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-interface {p1, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 288
    invoke-virtual {v1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 289
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 288
    return-object p1

    .line 289
    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method private getInt(I)Ljava/lang/Integer;
    .locals 4

    .line 293
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 295
    :try_start_0
    const-string v2, "com.jmgo.middleware.dlp.IJmGODlpManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 296
    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->dlp()Landroid/os/IBinder;

    move-result-object p1

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-interface {p1, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 297
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 298
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 297
    return-object p1

    .line 298
    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p1

    :catch_0
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    const/4 p1, 0x0

    return-object p1
.end method

.method private getString(I)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 275
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 277
    :try_start_0
    const-string v2, "com.jmgo.middleware.dlp.IJmGODlpManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 278
    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->dlp()Landroid/os/IBinder;

    move-result-object p1

    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-interface {p1, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 279
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 280
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 279
    return-object p1

    .line 280
    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method static levelFromCurrent(ILorg/json/JSONArray;)Ljava/lang/Integer;
    .locals 5

    .line 647
    const/4 v0, 0x0

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    goto :goto_1

    .line 648
    :cond_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    .line 649
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optInt(I)I

    move-result v3

    if-gt p0, v3, :cond_1

    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 650
    :cond_1
    add-int/lit8 v3, v1, -0x1

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optInt(I)I

    move-result v4

    if-lt p0, v4, :cond_2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 651
    :cond_2
    if-ge v2, v3, :cond_4

    .line 652
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optInt(I)I

    move-result v1

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optInt(I)I

    move-result v4

    .line 653
    if-lt p0, v1, :cond_2

    if-gt p0, v4, :cond_2

    int-to-float p1, v2

    if-ne v4, v1, :cond_3

    const/4 p0, 0x0

    goto :goto_0

    :cond_3
    sub-int/2addr p0, v1

    int-to-float p0, p0

    sub-int/2addr v4, v1

    int-to-float v0, v4

    div-float/2addr p0, v0

    :goto_0
    add-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 655
    :cond_4
    return-object v0

    .line 647
    :cond_5
    :goto_1
    return-object v0
.end method

.method private limits()Lorg/json/JSONObject;
    .locals 26

    .line 481
    move-object/from16 v1, p0

    const-string v0, "from_firmware"

    const-string v2, "value_max"

    const-string v3, "interp_r"

    const-string v4, "pid_targets"

    const-string v5, "laser_shutdown"

    const-string v6, "laser_derate"

    const-string v7, "dmd_shutdown"

    iget-object v8, v1, Lio/github/jmgotemp/Monitor;->limits:Lorg/json/JSONObject;

    if-eqz v8, :cond_0

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->limits:Lorg/json/JSONObject;

    return-object v0

    .line 482
    :cond_0
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 484
    const-wide v9, 0x404b800000000000L    # 55.0

    :try_start_0
    invoke-virtual {v8, v7, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-wide v9, 0x404c400000000000L    # 56.5

    invoke-virtual {v8, v6, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-wide v9, 0x404c800000000000L    # 57.0

    invoke-virtual {v8, v5, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 485
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    const-wide/high16 v10, 0x4044000000000000L    # 40.0

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;

    move-result-object v9

    const-wide/high16 v10, 0x4047000000000000L    # 46.0

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;

    move-result-object v9

    const-wide v10, 0x4049800000000000L    # 51.0

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;

    move-result-object v9

    invoke-virtual {v8, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 486
    new-instance v9, Lorg/json/JSONArray;

    const/16 v10, 0xa

    new-array v11, v10, [I

    fill-array-data v11, :array_0

    invoke-direct {v9, v11}, Lorg/json/JSONArray;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v8, v3, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 487
    new-instance v9, Lorg/json/JSONArray;

    const/16 v11, 0x3ff

    filled-new-array {v11, v11, v11}, [I

    move-result-object v11

    invoke-direct {v9, v11}, Lorg/json/JSONArray;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v8, v2, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 488
    const/4 v9, 0x0

    invoke-virtual {v8, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 489
    invoke-direct/range {p0 .. p0}, Lio/github/jmgotemp/Monitor;->readHippoConfig()Ljava/lang/String;

    move-result-object v11

    .line 490
    if-eqz v11, :cond_1

    const-string v12, "(?s)<!--.*?-->"

    const-string v13, ""

    invoke-virtual {v11, v12, v13}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 491
    :cond_1
    if-eqz v11, :cond_24

    .line 492
    const-string v12, "SYSTEM_CHECK_TEMPERATURE_CONFIG"

    invoke-static {v11, v12}, Lio/github/jmgotemp/Monitor;->rows(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v12

    .line 493
    nop

    .line 494
    nop

    .line 495
    iget-object v13, v1, Lio/github/jmgotemp/Monitor;->laserIdx:Ljava/util/Set;

    invoke-interface {v13}, Ljava/util/Set;->clear()V

    .line 496
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    const/4 v13, 0x0

    move v15, v9

    move-object v14, v13

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    const-wide/16 v19, 0x0

    if-eqz v16, :cond_9

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v9, v16

    check-cast v9, [D

    .line 497
    array-length v10, v9

    move-object/from16 v21, v12

    const/4 v12, 0x2

    if-ge v10, v12, :cond_2

    move-object/from16 v12, v21

    const/4 v9, 0x0

    const/16 v10, 0xa

    goto :goto_0

    .line 498
    :cond_2
    move-object v12, v2

    move-object/from16 v22, v3

    const/4 v10, 0x0

    aget-wide v2, v9, v10

    double-to-int v2, v2

    .line 499
    const/4 v3, 0x7

    if-ne v2, v3, :cond_3

    const/4 v2, 0x1

    aget-wide v9, v9, v2

    invoke-virtual {v8, v7, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-object/from16 v23, v12

    const/4 v15, 0x1

    goto :goto_4

    .line 500
    :cond_3
    const/16 v3, 0xa

    if-eq v2, v3, :cond_5

    const/16 v3, 0xb

    if-eq v2, v3, :cond_5

    const/16 v3, 0xc

    if-eq v2, v3, :cond_5

    const/16 v3, 0xe

    if-ne v2, v3, :cond_4

    goto :goto_1

    :cond_4
    move-object/from16 v23, v12

    goto :goto_4

    .line 501
    :cond_5
    :goto_1
    iget-object v3, v1, Lio/github/jmgotemp/Monitor;->laserIdx:Ljava/util/Set;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 502
    if-nez v13, :cond_6

    const/4 v2, 0x1

    aget-wide v2, v9, v2

    move-object/from16 v23, v12

    goto :goto_2

    :cond_6
    const/4 v2, 0x1

    invoke-virtual {v13}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    move-object/from16 v23, v12

    const/4 v10, 0x1

    aget-wide v12, v9, v10

    invoke-static {v2, v3, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    :goto_2
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 503
    array-length v3, v9

    const/4 v10, 0x2

    if-le v3, v10, :cond_8

    aget-wide v12, v9, v10

    cmpl-double v3, v12, v19

    if-lez v3, :cond_8

    if-nez v14, :cond_7

    aget-wide v9, v9, v10

    goto :goto_3

    :cond_7
    invoke-virtual {v14}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    aget-wide v9, v9, v10

    invoke-static {v12, v13, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    :goto_3
    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    move-object v13, v2

    move-object v14, v3

    goto :goto_4

    .line 505
    :cond_8
    move-object v13, v2

    :goto_4
    move-object/from16 v12, v21

    move-object/from16 v3, v22

    move-object/from16 v2, v23

    const/4 v9, 0x0

    const/16 v10, 0xa

    goto/16 :goto_0

    .line 507
    :cond_9
    move-object/from16 v23, v2

    move-object/from16 v22, v3

    if-nez v15, :cond_a

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 508
    :cond_a
    if-eqz v13, :cond_b

    invoke-virtual {v8, v5, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_5

    :cond_b
    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 509
    :goto_5
    if-eqz v14, :cond_c

    invoke-virtual {v8, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_6

    :cond_c
    invoke-virtual {v8, v6}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 510
    :goto_6
    const-string v2, "INTELLIGENT_FAN_CONTROL"

    invoke-static {v11, v2}, Lio/github/jmgotemp/Monitor;->list(Ljava/lang/String;Ljava/lang/String;)[D

    move-result-object v2

    array-length v3, v2

    const/4 v5, 0x0

    :goto_7
    if-ge v5, v3, :cond_11

    aget-wide v6, v2, v5

    .line 511
    double-to-int v6, v6

    .line 512
    const/16 v7, 0xa

    if-eq v6, v7, :cond_d

    const/16 v9, 0xb

    if-eq v6, v9, :cond_e

    const/16 v10, 0xc

    if-eq v6, v10, :cond_f

    const/16 v12, 0xe

    if-ne v6, v12, :cond_10

    goto :goto_8

    :cond_d
    const/16 v9, 0xb

    :cond_e
    const/16 v10, 0xc

    :cond_f
    const/16 v12, 0xe

    :goto_8
    iget-object v13, v1, Lio/github/jmgotemp/Monitor;->laserIdx:Ljava/util/Set;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v13, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 510
    :cond_10
    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    .line 514
    :cond_11
    const-string v2, "FAN_PID_CONTROL_CONFIG"

    invoke-static {v11, v2}, Lio/github/jmgotemp/Monitor;->rows(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 515
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/4 v7, 0x3

    if-nez v3, :cond_1d

    .line 516
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    .line 517
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_12
    :goto_9
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_14

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [D

    array-length v13, v12

    if-lez v13, :cond_12

    const/4 v13, 0x0

    aget-wide v5, v12, v13

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;

    array-length v5, v12

    const/4 v6, 0x2

    if-le v5, v6, :cond_13

    const/4 v5, 0x1

    aget-wide v17, v12, v5

    aget-wide v12, v12, v6

    cmpl-double v5, v17, v12

    if-ltz v5, :cond_13

    const/4 v5, 0x1

    goto :goto_a

    :cond_13
    const/4 v5, 0x0

    :goto_a
    invoke-virtual {v9, v5}, Lorg/json/JSONArray;->put(Z)Lorg/json/JSONArray;

    goto :goto_9

    .line 518
    :cond_14
    invoke-virtual {v8, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 519
    const-string v3, "pid_fixed"

    invoke-virtual {v8, v3, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 523
    nop

    .line 524
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    move-wide v5, v3

    :cond_15
    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_17

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [D

    array-length v10, v9

    const/4 v12, 0x2

    if-le v10, v12, :cond_15

    const/4 v10, 0x1

    aget-wide v17, v9, v10

    aget-wide v24, v9, v12

    cmpg-double v10, v17, v24

    if-gez v10, :cond_15

    cmpg-double v10, v3, v19

    if-gez v10, :cond_16

    const/4 v10, 0x0

    aget-wide v3, v9, v10

    goto :goto_c

    :cond_16
    const/4 v10, 0x0

    :goto_c
    aget-wide v12, v9, v10

    invoke-static {v5, v6, v12, v13}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    goto :goto_b

    .line 525
    :cond_17
    cmpl-double v2, v3, v19

    if-lez v2, :cond_1d

    .line 526
    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v2, v2

    .line 527
    if-eqz v14, :cond_18

    invoke-virtual {v14}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    const-wide/high16 v5, 0x4010000000000000L    # 4.0

    sub-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    goto :goto_d

    :cond_18
    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 528
    :goto_d
    add-int/lit8 v4, v2, -0x2

    const/4 v5, 0x2

    div-int/2addr v4, v5

    mul-int/2addr v4, v5

    div-int/lit8 v6, v2, 0x2

    mul-int/2addr v6, v5

    add-int/2addr v6, v5

    .line 530
    invoke-static {}, Lio/github/jmgotemp/Monitor;->model()Ljava/lang/String;

    move-result-object v5

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v9, "KD11CN"

    invoke-virtual {v5, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    .line 531
    if-eqz v5, :cond_19

    const/4 v9, 0x5

    goto :goto_e

    :cond_19
    const/4 v9, 0x4

    :goto_e
    if-eqz v5, :cond_1a

    const/4 v5, 0x2

    goto :goto_f

    :cond_1a
    move v5, v7

    .line 532
    :goto_f
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 533
    const/4 v12, 0x1

    sub-int/2addr v9, v12

    const/4 v12, 0x2

    mul-int/2addr v9, v12

    sub-int v9, v4, v9

    const/16 v12, 0x22

    invoke-static {v12, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    :goto_10
    if-gt v9, v4, :cond_1b

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v10, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x2

    goto :goto_10

    .line 534
    :cond_1b
    move v4, v6

    :goto_11
    const/4 v9, 0x1

    add-int/lit8 v12, v5, -0x1

    const/4 v9, 0x2

    mul-int/2addr v12, v9

    add-int/2addr v12, v6

    invoke-static {v12, v3}, Ljava/lang/Math;->min(II)I

    move-result v9

    if-gt v4, v9, :cond_1c

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v10, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x2

    goto :goto_11

    .line 535
    :cond_1c
    iput v2, v1, Lio/github/jmgotemp/Monitor;->fanAuto:I

    .line 536
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [I

    iput-object v2, v1, Lio/github/jmgotemp/Monitor;->fanOpts:[I

    .line 537
    const/4 v2, 0x0

    :goto_12
    iget-object v3, v1, Lio/github/jmgotemp/Monitor;->fanOpts:[I

    array-length v3, v3

    if-ge v2, v3, :cond_1d

    iget-object v3, v1, Lio/github/jmgotemp/Monitor;->fanOpts:[I

    invoke-interface {v10, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 540
    :cond_1d
    const-string v2, "TEMPERATURE_DMD_CHANNEL_MUX"

    invoke-static {v11, v2}, Lio/github/jmgotemp/Monitor;->list(Ljava/lang/String;Ljava/lang/String;)[D

    move-result-object v2

    iput-object v2, v1, Lio/github/jmgotemp/Monitor;->dmdMux:[D

    .line 541
    iget-object v2, v1, Lio/github/jmgotemp/Monitor;->modeCurrents:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 542
    const-string v2, "BRIGHTNESS_VALUE"

    invoke-static {v11, v2}, Lio/github/jmgotemp/Monitor;->rows(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [D

    array-length v4, v3

    const/4 v5, 0x5

    if-lt v4, v5, :cond_1e

    const/4 v4, 0x0

    aget-wide v9, v3, v4

    cmpl-double v4, v9, v19

    if-lez v4, :cond_1e

    const/4 v4, 0x2

    aget-wide v9, v3, v4

    cmpl-double v4, v9, v19

    if-ltz v4, :cond_1e

    iget-object v4, v1, Lio/github/jmgotemp/Monitor;->modeCurrents:Ljava/util/List;

    const/4 v6, 0x0

    aget-wide v9, v3, v6

    double-to-int v6, v9

    const/4 v9, 0x2

    aget-wide v12, v3, v9

    double-to-int v9, v12

    aget-wide v12, v3, v7

    double-to-int v10, v12

    const/4 v12, 0x4

    aget-wide v13, v3, v12

    double-to-int v3, v13

    filled-new-array {v6, v9, v10, v3}, [I

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_1e
    const/4 v12, 0x4

    goto :goto_13

    .line 543
    :cond_1f
    const-string v2, "DMD_TEMPERATURE_CHECK_CONFIG"

    invoke-static {v11, v2}, Lio/github/jmgotemp/Monitor;->list(Ljava/lang/String;Ljava/lang/String;)[D

    move-result-object v2

    iput-object v2, v1, Lio/github/jmgotemp/Monitor;->dmdDlpCfg:[D

    .line 544
    const-string v2, "DISPLAY_BRIGHTNESS_INTERPOLATOR"

    invoke-static {v11, v2}, Lio/github/jmgotemp/Monitor;->rows(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 545
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_21

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [D

    array-length v3, v4

    const/4 v4, 0x2

    if-lt v3, v4, :cond_21

    .line 546
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 547
    const/4 v10, 0x0

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [D

    array-length v4, v2

    move v5, v10

    :goto_14
    if-ge v5, v4, :cond_20

    aget-wide v12, v2, v5

    double-to-int v6, v12

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    .line 548
    :cond_20
    move-object/from16 v2, v22

    invoke-virtual {v8, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_15

    .line 545
    :cond_21
    const/4 v10, 0x0

    .line 550
    :goto_15
    const-string v2, "key=\"BRIGHTNESS_VALUE_MAX\"\\s+value=\"([^\"]*)\""

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 551
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_23

    .line 552
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 553
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 554
    move v9, v10

    :goto_16
    array-length v4, v2

    invoke-static {v7, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge v9, v4, :cond_22

    aget-object v4, v2, v9

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    add-int/lit8 v9, v9, 0x1

    goto :goto_16

    .line 555
    :cond_22
    move-object/from16 v2, v23

    invoke-virtual {v8, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 557
    :cond_23
    const/4 v2, 0x1

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 558
    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->configName:Ljava/lang/String;

    if-eqz v0, :cond_24

    const-string v0, "config"

    iget-object v2, v1, Lio/github/jmgotemp/Monitor;->configName:Ljava/lang/String;

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_17

    .line 560
    :catch_0
    move-exception v0

    :cond_24
    :goto_17
    nop

    .line 561
    iput-object v8, v1, Lio/github/jmgotemp/Monitor;->limits:Lorg/json/JSONObject;

    .line 562
    return-object v8

    nop

    :array_0
    .array-data 4
        0x168
        0x1a4
        0x1e0
        0x21c
        0x258
        0x294
        0x2d0
        0x316
        0x366
        0x3ff
    .end array-data
.end method

.method private static list(Ljava/lang/String;Ljava/lang/String;)[D
    .locals 4

    .line 592
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "key=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\"\\s+value=\"([^\"]*)\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 593
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    new-array p0, v0, [D

    return-object p0

    .line 594
    :cond_0
    const-string p1, "-?\\d+(?:\\.\\d+)?"

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 595
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 596
    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 597
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    new-array v1, p0, [D

    .line 598
    nop

    :goto_1
    if-ge v0, p0, :cond_2

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    aput-wide v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 599
    :cond_2
    return-object v1
.end method

.method private declared-synchronized loadFanPrefs()V
    .locals 6

    monitor-enter p0

    .line 342
    :try_start_0
    iget-boolean v0, p0, Lio/github/jmgotemp/Monitor;->fanLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 343
    :cond_0
    const/4 v0, 0x1

    :try_start_1
    iput-boolean v0, p0, Lio/github/jmgotemp/Monitor;->fanLoaded:Z

    .line 344
    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 345
    const-string v1, "fan_boot"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lio/github/jmgotemp/Monitor;->fanBoot:Z

    .line 346
    const-string v1, "fan_lo"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v3, "fan_hi"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 347
    if-gtz v1, :cond_1

    if-gtz v2, :cond_1

    monitor-exit p0

    return-void

    .line 348
    :cond_1
    :try_start_2
    iget-boolean v3, p0, Lio/github/jmgotemp/Monitor;->fanBoot:Z

    if-nez v3, :cond_3

    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->bootId()I

    move-result v3

    const-string v4, "fan_bootid"

    const/high16 v5, -0x80000000

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v3, v4}, Lio/github/jmgotemp/Monitor;->sameBoot(II)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    .line 353
    :cond_2
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fan_lo"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fan_hi"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_2

    .line 349
    :cond_3
    :goto_0
    const/4 v3, 0x0

    if-lez v1, :cond_4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_1

    :cond_4
    move-object v1, v3

    :goto_1
    iput-object v1, p0, Lio/github/jmgotemp/Monitor;->fanLo:Ljava/lang/Integer;

    .line 350
    if-lez v2, :cond_5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    :cond_5
    iput-object v3, p0, Lio/github/jmgotemp/Monitor;->fanHi:Ljava/lang/Integer;

    .line 351
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fan_bootid"

    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->bootId()I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 355
    :goto_2
    monitor-exit p0

    return-void

    .line 341
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private loop()V
    .locals 9

    .line 149
    nop

    :goto_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_9

    .line 150
    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->asleep()Z

    move-result v0

    const/4 v1, 0x0

    const-wide/16 v2, 0x1388

    if-eqz v0, :cond_1

    .line 152
    iget-boolean v0, p0, Lio/github/jmgotemp/Monitor;->sleeping:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/jmgotemp/Monitor;->sleeping:Z

    const-string v0, "JmgoTemp"

    const-string v4, "jmgo.system.power.state"

    invoke-static {v4}, Lio/github/jmgotemp/Monitor;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "projector asleep (power.state="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "): polling paused"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    :cond_0
    monitor-enter p0

    :try_start_0
    iput-object v1, p0, Lio/github/jmgotemp/Monitor;->fanApplied:Ljava/lang/Integer;

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 154
    :try_start_1
    monitor-enter p0
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    invoke-virtual {p0, v2, v3}, Ljava/lang/Object;->wait(J)V

    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v0
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    move-exception v0

    return-void

    .line 153
    :catchall_1
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0

    .line 157
    :cond_1
    iget-boolean v0, p0, Lio/github/jmgotemp/Monitor;->sleeping:Z

    const/4 v4, 0x0

    if-eqz v0, :cond_2

    iput-boolean v4, p0, Lio/github/jmgotemp/Monitor;->sleeping:Z

    const-string v0, "JmgoTemp"

    const-string v5, "projector awake: polling resumed"

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    :cond_2
    :try_start_5
    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->snapshot()Lorg/json/JSONObject;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 168
    goto :goto_3

    .line 159
    :catchall_2
    move-exception v0

    .line 160
    iput-object v1, p0, Lio/github/jmgotemp/Monitor;->dlp:Landroid/os/IBinder;

    .line 161
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 163
    :try_start_6
    instance-of v5, v0, Ljava/lang/IllegalStateException;

    if-eqz v5, :cond_3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    const-string v6, "no_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_3
    const-string v5, "service"

    .line 164
    :goto_1
    const-string v6, "error_code"

    invoke-virtual {v1, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 165
    const-string v6, "error"

    const-string v7, "service"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    :cond_4
    invoke-virtual {v1, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 166
    const-string v0, "ts"

    invoke-static {}, Lio/github/jmgotemp/Monitor;->now()J

    move-result-wide v5

    invoke-virtual {v1, v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_2

    .line 167
    :catch_1
    move-exception v0

    :goto_2
    nop

    .line 169
    move-object v0, v1

    :goto_3
    iput-object v0, p0, Lio/github/jmgotemp/Monitor;->latest:Lorg/json/JSONObject;

    .line 171
    monitor-enter p0

    .line 172
    :try_start_7
    const-string v1, "error"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, p0, Lio/github/jmgotemp/Monitor;->lastHistory:J

    sub-long/2addr v5, v7

    cmp-long v1, v5, v2

    if-ltz v1, :cond_6

    .line 173
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lio/github/jmgotemp/Monitor;->lastHistory:J
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 175
    :try_start_8
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 176
    const-string v5, "thermal"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 177
    const-string v6, "ts"

    const-string v7, "ts"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 178
    const-string v6, "temp"

    const-string v7, "temp"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 179
    const-string v6, "fan1"

    const-string v7, "fan1"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 180
    const-string v6, "fan2"

    const-string v7, "fan2"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 181
    const-string v6, "dmd"

    const-string v7, "dmd"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 182
    const-string v6, "l"

    const-string v7, "lasers"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 183
    const-string v5, "load"

    const-string v6, "cpu_usage"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 184
    const-string v5, "fpct"

    const-string v6, "freq_pct"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 185
    const-string v5, "thr"

    const-string v6, "throttled"

    invoke-virtual {v0, v6, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 186
    iget-object v4, p0, Lio/github/jmgotemp/Monitor;->history:Ljava/util/ArrayDeque;

    invoke-virtual {v4, v1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 187
    :goto_4
    iget-object v1, p0, Lio/github/jmgotemp/Monitor;->history:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v1

    const/16 v4, 0x2d0

    if-le v1, v4, :cond_5

    iget-object v1, p0, Lio/github/jmgotemp/Monitor;->history:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto :goto_4

    .line 188
    :catch_2
    move-exception v1

    :cond_5
    nop

    .line 190
    :cond_6
    :try_start_9
    new-instance v1, Ljava/util/ArrayList;

    iget-object v4, p0, Lio/github/jmgotemp/Monitor;->listeners:Ljava/util/List;

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 191
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 192
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/github/jmgotemp/Monitor$Listener;

    :try_start_a
    invoke-interface {v4, v0}, Lio/github/jmgotemp/Monitor$Listener;->onUpdate(Lorg/json/JSONObject;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v4

    goto :goto_5

    .line 193
    :cond_7
    :try_start_b
    monitor-enter p0
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_b .. :try_end_b} :catch_3

    :try_start_c
    iget v0, p0, Lio/github/jmgotemp/Monitor;->fastUsers:I

    if-lez v0, :cond_8

    const-wide/16 v2, 0x3e8

    :cond_8
    invoke-virtual {p0, v2, v3}, Ljava/lang/Object;->wait(J)V

    monitor-exit p0

    .line 194
    goto/16 :goto_0

    .line 193
    :catchall_4
    move-exception v0

    monitor-exit p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    :try_start_d
    throw v0
    :try_end_d
    .catch Ljava/lang/InterruptedException; {:try_start_d .. :try_end_d} :catch_3

    :catch_3
    move-exception v0

    return-void

    .line 191
    :catchall_5
    move-exception v0

    :try_start_e
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    throw v0

    .line 195
    :cond_9
    return-void
.end method

.method static menuLevel(I)I
    .locals 2

    .line 643
    mul-int/lit8 p0, p0, 0x9

    int-to-float p0, p0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 v0, 0x1

    add-int/2addr p0, v0

    const/16 v1, 0xa

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static model()Ljava/lang/String;
    .locals 3

    .line 449
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 450
    const-string v1, "get"

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v1, "ro.boot.jmgo.model"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 451
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    return-object v0

    .line 452
    :catchall_0
    move-exception v0

    :cond_0
    nop

    .line 453
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v0
.end method

.method private static modelName(Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 464
    const-string v0, "vendor.jmgo.internal.salename"

    invoke-static {v0}, Lio/github/jmgotemp/Monitor;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 465
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, "JMGO "

    if-nez v1, :cond_1

    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, p0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "JMGO"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    .line 466
    :cond_1
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    sget-object v1, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    filled-new-array {p0, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v3, v1

    :goto_1
    const/4 v4, 0x3

    if-ge v3, v4, :cond_4

    aget-object v4, v0, v3

    .line 467
    sget-object v5, Lio/github/jmgotemp/Monitor;->NAMES:[[Ljava/lang/String;

    array-length v6, v5

    move v7, v1

    :goto_2
    if-ge v7, v6, :cond_3

    aget-object v8, v5, v7

    aget-object v9, v8, v1

    invoke-virtual {v9, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/4 p0, 0x1

    aget-object p0, v8, p0

    return-object p0

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 466
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 468
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private nearestOpt(Ljava/lang/Integer;)Ljava/lang/Integer;
    .locals 8

    .line 359
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Lio/github/jmgotemp/Monitor;->allowed(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 360
    :cond_0
    nop

    .line 361
    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->fanOpts:[I

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget v4, v0, v3

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    sub-int v5, v4, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    if-ge v5, v6, :cond_2

    :cond_1
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 362
    :cond_3
    return-object v2

    .line 359
    :cond_4
    :goto_1
    return-object p1
.end method

.method private static now()J
    .locals 4

    .line 424
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method private static num(Ljava/lang/String;)Ljava/lang/Double;
    .locals 5

    .line 441
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 442
    const-wide/high16 v3, -0x3fa7000000000000L    # -100.0

    cmpg-double p0, v1, v3

    if-lez p0, :cond_1

    const-wide/high16 v3, 0x4069000000000000L    # 200.0

    cmpl-double p0, v1, v3

    if-lez p0, :cond_0

    goto :goto_0

    .line 443
    :cond_0
    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    mul-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-double v1, v1

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 442
    :cond_1
    :goto_0
    return-object v0

    .line 444
    :catch_0
    move-exception p0

    return-object v0
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 321
    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->ctx:Landroid/content/Context;

    const-string v1, "overlay"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static prop(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 473
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 474
    const-string v1, "get"

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 475
    :catchall_0
    move-exception p0

    const-string p0, ""

    return-object p0
.end method

.method private static readFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 427
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 428
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    .line 429
    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 430
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 429
    return-object p0

    .line 427
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 430
    :catch_0
    move-exception p0

    return-object v0
.end method

.method private readHippoConfig()Ljava/lang/String;
    .locals 8

    .line 570
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lio/github/jmgotemp/Monitor;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "com.jmgo.hippo"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 571
    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    const-string v2, "ro.jmgo.product.device"

    .line 572
    invoke-static {v2}, Lio/github/jmgotemp/Monitor;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-static {}, Lio/github/jmgotemp/Monitor;->model()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    sget-object v3, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    const-string v4, "ro.boot.dlpModel"

    .line 573
    invoke-static {v4}, Lio/github/jmgotemp/Monitor;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ro.boot.hardware_version"

    invoke-static {v5}, Lio/github/jmgotemp/Monitor;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 571
    invoke-static {v1, v2, v3, v4, v5}, Lio/github/jmgotemp/HippoConfig;->load(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/github/jmgotemp/HippoConfig$Result;

    move-result-object v1

    .line 574
    if-nez v1, :cond_0

    return-object v0

    .line 575
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, v1, Lio/github/jmgotemp/HippoConfig$Result;->dir:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 576
    iget-object v3, v1, Lio/github/jmgotemp/HippoConfig$Result;->files:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 577
    const-string v5, "hippo_configs-"

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    .line 578
    iget-object v6, v1, Lio/github/jmgotemp/HippoConfig$Result;->dir:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    if-ltz v5, :cond_1

    const-string v6, " + "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    add-int/lit8 v5, v5, 0xe

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, -0x4

    invoke-virtual {v4, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 579
    :cond_1
    goto :goto_0

    .line 580
    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lio/github/jmgotemp/Monitor;->configName:Ljava/lang/String;

    .line 581
    iget-object v0, v1, Lio/github/jmgotemp/HippoConfig$Result;->xml:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 582
    :catch_0
    move-exception v1

    return-object v0
.end method

.method private static readInt(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 1

    .line 434
    invoke-static {p0}, Lio/github/jmgotemp/Monitor;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 435
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 436
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    return-object v0
.end method

.method private static rows(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "[D>;"
        }
    .end annotation

    .line 626
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 627
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "key=\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\"[^>]*>(.*?)</setting-2-dimen-array>"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x20

    invoke-static {p1, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 628
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-nez p1, :cond_0

    return-object v0

    .line 629
    :cond_0
    const-string p1, "<item>(.*?)</item>"

    invoke-static {p1, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 630
    const-string p1, "-?\\d+(?:\\.\\d+)?"

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    .line 631
    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 632
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 633
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 634
    :goto_1
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 635
    :cond_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    new-array v4, v2, [D

    .line 636
    const/4 v5, 0x0

    :goto_2
    if-ge v5, v2, :cond_2

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Double;

    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    aput-wide v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 637
    :cond_2
    if-lez v2, :cond_3

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 638
    :cond_3
    goto :goto_0

    .line 639
    :cond_4
    return-object v0
.end method

.method private static sameBoot(II)Z
    .locals 2

    .line 332
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ltz p0, :cond_0

    if-ne p0, p1, :cond_1

    :goto_0
    move v0, v1

    goto :goto_1

    :cond_0
    if-gez p1, :cond_1

    sub-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    if-gt p0, v1, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    return v0
.end method

.method private setInt(II)I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method private snapshot()Lorg/json/JSONObject;
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 678
    move-object/from16 v1, p0

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 679
    invoke-direct/range {p0 .. p0}, Lio/github/jmgotemp/Monitor;->limits()Lorg/json/JSONObject;

    move-result-object v3

    .line 680
    invoke-static {}, Lio/github/jmgotemp/Monitor;->model()Ljava/lang/String;

    move-result-object v4

    .line 681
    const-string v0, "ts"

    invoke-static {}, Lio/github/jmgotemp/Monitor;->now()J

    move-result-wide v5

    invoke-virtual {v2, v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 682
    const-string v0, "model"

    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 683
    const-string v0, "name"

    invoke-static {v4}, Lio/github/jmgotemp/Monitor;->modelName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 684
    const-string v0, "firmware_version"

    sget-object v5, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    invoke-virtual {v2, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 686
    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->dlpVersion:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "/sys/class/jmgo_dlp/version"

    invoke-static {v0}, Lio/github/jmgotemp/Monitor;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lio/github/jmgotemp/Monitor;->dlpVersion:Ljava/lang/String;

    .line 687
    :cond_0
    iget-object v5, v1, Lio/github/jmgotemp/Monitor;->dlpVersion:Ljava/lang/String;

    .line 688
    if-eqz v5, :cond_1

    const-string v0, "dlp_version"

    invoke-virtual {v2, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 689
    :cond_1
    const-string v0, "vendor.jmgo.dlp.model"

    invoke-static {v0}, Lio/github/jmgotemp/Monitor;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v6, "dlp_model"

    invoke-virtual {v2, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 690
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    const-string v0, "uptime"

    invoke-virtual {v2, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 693
    new-instance v0, Lorg/json/JSONObject;

    const/16 v6, 0x105

    invoke-direct {v1, v6}, Lio/github/jmgotemp/Monitor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 694
    new-instance v6, Ljava/util/TreeMap;

    invoke-direct {v6}, Ljava/util/TreeMap;-><init>()V

    .line 695
    nop

    .line 696
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v7

    .line 697
    const-string v8, "laser(\\d+)_temperatures"

    invoke-static {v8}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v8

    const/4 v10, 0x0

    .line 698
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const/4 v12, 0x1

    if-eqz v11, :cond_6

    .line 699
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 700
    invoke-virtual {v8, v11}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v13

    .line 701
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->matches()Z

    move-result v14

    if-eqz v14, :cond_4

    .line 702
    invoke-virtual {v13, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    .line 704
    iget-object v14, v1, Lio/github/jmgotemp/Monitor;->laserIdx:Ljava/util/Set;

    invoke-interface {v14}, Ljava/util/Set;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_2

    if-lt v13, v12, :cond_2

    const/4 v12, 0x4

    if-gt v13, v12, :cond_2

    iget-object v12, v1, Lio/github/jmgotemp/Monitor;->laserIdx:Ljava/util/Set;

    sget-object v14, Lio/github/jmgotemp/Monitor;->LASER_SENSOR:[I

    aget v14, v14, v13

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v12, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_2

    goto :goto_0

    .line 705
    :cond_2
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lio/github/jmgotemp/Monitor;->num(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v11

    if-eqz v11, :cond_3

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v6, v12, v11}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 706
    :cond_3
    goto :goto_1

    .line 707
    :cond_4
    const-string v12, "dmd_temperatures"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lio/github/jmgotemp/Monitor;->num(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v10

    .line 708
    :cond_5
    :goto_1
    goto :goto_0

    .line 709
    :cond_6
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 710
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 711
    nop

    .line 712
    invoke-virtual {v6}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v8, 0x0

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Double;

    invoke-virtual {v0, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    if-nez v8, :cond_7

    invoke-virtual {v11}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    move-object/from16 v16, v10

    goto :goto_3

    :cond_7
    invoke-virtual {v8}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    move-object/from16 v16, v10

    invoke-virtual {v11}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    invoke-static {v13, v14, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v13

    :goto_3
    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    move-object/from16 v10, v16

    goto :goto_2

    .line 713
    :cond_8
    move-object/from16 v16, v10

    const-string v6, "fresh"

    invoke-virtual {v7, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v6, "age"

    const/4 v9, 0x0

    invoke-virtual {v7, v6, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 714
    if-nez v16, :cond_9

    sget-object v6, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_4

    :cond_9
    move-object/from16 v6, v16

    :goto_4
    const-string v10, "dmd"

    invoke-virtual {v7, v10, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 715
    const-string v6, "lasers"

    invoke-virtual {v7, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 716
    if-nez v8, :cond_a

    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_5

    :cond_a
    move-object v0, v8

    :goto_5
    const-string v6, "laser_max"

    invoke-virtual {v7, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 718
    const/16 v0, 0x138

    :try_start_0
    invoke-direct {v1, v0}, Lio/github/jmgotemp/Monitor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/jmgotemp/Monitor;->num(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    if-eqz v0, :cond_b

    const-string v6, "lens"

    invoke-virtual {v7, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :catch_0
    move-exception v0

    .line 719
    :cond_b
    :goto_6
    const/16 v0, 0xa7

    invoke-direct {v1, v0}, Lio/github/jmgotemp/Monitor;->getArray(I)[I

    move-result-object v0

    .line 720
    if-eqz v0, :cond_d

    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    array-length v11, v0

    move v13, v9

    :goto_7
    if-ge v13, v11, :cond_c

    aget v14, v0, v13

    invoke-virtual {v6, v14}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    add-int/lit8 v13, v13, 0x1

    goto :goto_7

    :cond_c
    const-string v0, "fan_duty"

    invoke-virtual {v7, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 721
    :cond_d
    const/16 v0, 0x70

    invoke-direct {v1, v0}, Lio/github/jmgotemp/Monitor;->getInt(I)Ljava/lang/Integer;

    move-result-object v0

    .line 722
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-nez v6, :cond_e

    const-string v6, "PID"

    goto :goto_8

    :cond_e
    const-string v6, "manual"

    :goto_8
    const-string v11, "fan_mode"

    invoke-virtual {v7, v11, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 723
    nop

    .line 724
    nop

    .line 725
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_10

    iget v0, v1, Lio/github/jmgotemp/Monitor;->fanAuto:I

    if-lez v0, :cond_10

    invoke-static {v4}, Lio/github/jmgotemp/Monitor;->fanCtlModel(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 726
    const/16 v0, 0x11a

    invoke-direct {v1, v0}, Lio/github/jmgotemp/Monitor;->getInt(I)Ljava/lang/Integer;

    move-result-object v0

    .line 727
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 728
    const-string v6, "auto"

    iget v11, v1, Lio/github/jmgotemp/Monitor;->fanAuto:I

    invoke-virtual {v4, v6, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 729
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    .line 730
    iget-object v11, v1, Lio/github/jmgotemp/Monitor;->fanOpts:[I

    array-length v13, v11

    move v14, v9

    :goto_9
    if-ge v14, v13, :cond_f

    aget v15, v11, v14

    invoke-virtual {v6, v15}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    add-int/lit8 v14, v14, 0x1

    goto :goto_9

    .line 731
    :cond_f
    const-string v11, "opts"

    invoke-virtual {v4, v11, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object v6, v4

    move-object v4, v0

    goto :goto_a

    .line 733
    :cond_10
    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_a
    const/16 v0, 0x334

    invoke-direct {v1, v0}, Lio/github/jmgotemp/Monitor;->getInt(I)Ljava/lang/Integer;

    move-result-object v0

    .line 734
    if-nez v0, :cond_11

    move v0, v9

    goto :goto_b

    :cond_11
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_b
    const-string v11, "overlap_level"

    invoke-virtual {v7, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 736
    const-string v0, "thermal"

    invoke-virtual {v2, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 737
    new-instance v7, Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 738
    invoke-direct {v1, v5}, Lio/github/jmgotemp/Monitor;->dmdByDlp(Ljava/lang/String;)Z

    move-result v0

    .line 740
    if-eqz v0, :cond_12

    const-string v3, "dlp"

    goto :goto_c

    :cond_12
    const-string v3, "ntc"

    :goto_c
    const-string v5, "dmd_source"

    invoke-virtual {v7, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 741
    if-eqz v0, :cond_14

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->dmdDlpCfg:[D

    invoke-static {v0}, Lio/github/jmgotemp/DmdThresholdCompat;->shutdown([D)D

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string v0, "dmd_shutdown"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_d

    :cond_13
    const-string v0, "dmd_shutdown"

    invoke-virtual {v7, v0, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 742
    :cond_14
    :goto_d
    const-string v0, "limits"

    invoke-virtual {v2, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 743
    nop

    .line 746
    nop

    .line 747
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    .line 748
    iget v0, v1, Lio/github/jmgotemp/Monitor;->users:I

    if-lez v0, :cond_15

    move-object v5, v10

    iget-wide v9, v1, Lio/github/jmgotemp/Monitor;->nextTachAt:J

    cmp-long v0, v13, v9

    if-ltz v0, :cond_16

    .line 749
    const-wide/16 v9, 0x1388

    add-long/2addr v13, v9

    const-wide/16 v9, 0x1f4

    sub-long/2addr v13, v9

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->rnd:Ljava/util/Random;

    const/16 v9, 0x3e9

    invoke-virtual {v0, v9}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    int-to-long v9, v0

    add-long/2addr v13, v9

    iput-wide v13, v1, Lio/github/jmgotemp/Monitor;->nextTachAt:J

    .line 750
    const-string v0, "/sys/class/jmgo_fan/tachometer"

    invoke-static {v0}, Lio/github/jmgotemp/Monitor;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    .line 748
    :cond_15
    move-object v5, v10

    .line 752
    :cond_16
    const/4 v0, 0x0

    :goto_e
    const-string v9, "fan2"

    const-string v10, "fan1"

    const/4 v11, 0x3

    if-nez v0, :cond_18

    .line 754
    iget v0, v1, Lio/github/jmgotemp/Monitor;->users:I

    if-lez v0, :cond_17

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->lastFan1:Ljava/lang/Integer;

    if-eqz v0, :cond_17

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->lastFan1:Ljava/lang/Integer;

    invoke-virtual {v2, v10, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 755
    :cond_17
    iget v0, v1, Lio/github/jmgotemp/Monitor;->users:I

    if-lez v0, :cond_21

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->lastFan2:Ljava/lang/Integer;

    if-eqz v0, :cond_21

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->lastFan2:Ljava/lang/Integer;

    invoke-virtual {v2, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_14

    .line 757
    :cond_18
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v13, "\\s+"

    invoke-virtual {v0, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 760
    :try_start_1
    array-length v13, v0

    if-lez v13, :cond_19

    const/4 v3, 0x0

    aget-object v13, v0, v3

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    goto :goto_f

    :cond_19
    const/4 v13, 0x0

    :goto_f
    array-length v14, v0

    if-le v14, v12, :cond_1a

    aget-object v0, v0, v12

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_10

    :cond_1a
    const/4 v0, 0x0

    .line 762
    :goto_10
    const/16 v14, 0x12c

    if-eqz v13, :cond_1b

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-nez v15, :cond_1b

    iget-object v15, v1, Lio/github/jmgotemp/Monitor;->lastFan1:Ljava/lang/Integer;

    if-eqz v15, :cond_1b

    iget-object v15, v1, Lio/github/jmgotemp/Monitor;->lastFan1:Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-le v15, v14, :cond_1b

    iget v15, v1, Lio/github/jmgotemp/Monitor;->zeroFan1:I

    add-int/2addr v15, v12

    iput v15, v1, Lio/github/jmgotemp/Monitor;->zeroFan1:I

    if-ge v15, v11, :cond_1b

    iget-object v13, v1, Lio/github/jmgotemp/Monitor;->lastFan1:Ljava/lang/Integer;

    goto :goto_11

    :cond_1b
    if-eqz v13, :cond_1c

    iput-object v13, v1, Lio/github/jmgotemp/Monitor;->lastFan1:Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-eqz v15, :cond_1c

    const/4 v3, 0x0

    iput v3, v1, Lio/github/jmgotemp/Monitor;->zeroFan1:I

    .line 763
    :cond_1c
    :goto_11
    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-nez v15, :cond_1d

    iget-object v15, v1, Lio/github/jmgotemp/Monitor;->lastFan2:Ljava/lang/Integer;

    if-eqz v15, :cond_1d

    iget-object v15, v1, Lio/github/jmgotemp/Monitor;->lastFan2:Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-le v15, v14, :cond_1d

    iget v14, v1, Lio/github/jmgotemp/Monitor;->zeroFan2:I

    add-int/2addr v14, v12

    iput v14, v1, Lio/github/jmgotemp/Monitor;->zeroFan2:I

    if-ge v14, v11, :cond_1d

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->lastFan2:Ljava/lang/Integer;

    goto :goto_12

    :cond_1d
    if-eqz v0, :cond_1e

    iput-object v0, v1, Lio/github/jmgotemp/Monitor;->lastFan2:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v14

    if-eqz v14, :cond_1e

    const/4 v3, 0x0

    iput v3, v1, Lio/github/jmgotemp/Monitor;->zeroFan2:I

    .line 764
    :cond_1e
    :goto_12
    if-eqz v13, :cond_1f

    invoke-virtual {v2, v10, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 765
    :cond_1f
    if-eqz v0, :cond_20

    invoke-virtual {v2, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_13

    .line 766
    :catch_1
    move-exception v0

    :cond_20
    :goto_13
    nop

    .line 770
    :cond_21
    :goto_14
    const/16 v0, 0x200

    invoke-direct {v1, v0}, Lio/github/jmgotemp/Monitor;->getInt(I)Ljava/lang/Integer;

    move-result-object v9

    .line 771
    const/16 v0, 0x64

    invoke-direct {v1, v0}, Lio/github/jmgotemp/Monitor;->getInt(I)Ljava/lang/Integer;

    move-result-object v10

    .line 772
    if-eqz v9, :cond_22

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ltz v0, :cond_22

    const-string v0, "brightness_pct"

    invoke-virtual {v2, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 773
    :cond_22
    const-string v13, "brightness_mode"

    if-eqz v10, :cond_23

    invoke-virtual {v2, v13, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 774
    :cond_23
    :try_start_2
    const-string v0, "bw_status"

    const-string v14, "sys.jmgo.black_white_status"

    invoke-static {v14}, Lio/github/jmgotemp/Monitor;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v2, v0, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_15

    :catch_2
    move-exception v0

    .line 775
    :goto_15
    const-string v0, "/sys/class/jmgo_dlp/brightness"

    invoke-static {v0}, Lio/github/jmgotemp/Monitor;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 776
    if-nez v0, :cond_24

    const/4 v0, 0x0

    goto :goto_16

    :cond_24
    const-string v14, "R(\\d+)G(\\d+)B(\\d+)"

    invoke-static {v14}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v14

    invoke-virtual {v14, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 777
    :goto_16
    const/4 v15, 0x2

    if-eqz v0, :cond_2b

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v17

    if-eqz v17, :cond_2b

    .line 778
    invoke-virtual {v0, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    invoke-virtual {v0, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    filled-new-array {v3, v15, v12}, [I

    move-result-object v12

    .line 779
    const-string v3, "value_max"

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 780
    new-instance v15, Lorg/json/JSONArray;

    invoke-direct {v15}, Lorg/json/JSONArray;-><init>()V

    .line 781
    const/4 v14, 0x0

    :goto_17
    if-ge v14, v11, :cond_27

    .line 782
    if-eqz v3, :cond_25

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-le v11, v14, :cond_25

    const/16 v11, 0x3ff

    invoke-virtual {v3, v14, v11}, Lorg/json/JSONArray;->optInt(II)I

    move-result v21

    goto :goto_18

    :cond_25
    const/16 v11, 0x3ff

    move/from16 v21, v11

    .line 783
    :goto_18
    aget v11, v12, v14

    int-to-float v11, v11

    const/high16 v17, 0x42c80000    # 100.0f

    mul-float v11, v11, v17

    move-object/from16 v22, v3

    if-nez v21, :cond_26

    const/16 v3, 0x3ff

    goto :goto_19

    :cond_26
    move/from16 v3, v21

    :goto_19
    int-to-float v3, v3

    div-float/2addr v11, v3

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v15, v3}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .line 781
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v3, v22

    const/4 v11, 0x3

    goto :goto_17

    .line 785
    :cond_27
    const-string v3, "laser_current_pct"

    invoke-virtual {v2, v3, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 787
    if-eqz v10, :cond_28

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-gez v3, :cond_2b

    .line 788
    :cond_28
    iget-object v3, v1, Lio/github/jmgotemp/Monitor;->modeCurrents:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_29
    :goto_1a
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2b

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, [I

    .line 789
    const/4 v3, 0x0

    aget v14, v12, v3

    const/4 v15, 0x1

    aget v18, v11, v15

    sub-int v14, v14, v18

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    const/4 v3, 0x2

    if-gt v14, v3, :cond_2a

    aget v14, v12, v15

    aget v15, v11, v3

    sub-int/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    if-gt v14, v3, :cond_2a

    aget v14, v12, v3

    const/4 v15, 0x3

    aget v19, v11, v15

    sub-int v14, v14, v19

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    if-gt v14, v3, :cond_29

    const/4 v3, 0x0

    aget v10, v11, v3

    invoke-virtual {v2, v13, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_1b

    :cond_2a
    const/4 v15, 0x3

    goto :goto_1a

    .line 793
    :cond_2b
    :goto_1b
    const-string v10, "brightness_exact"

    const-string v11, "brightness_menu"

    if-eqz v9, :cond_2c

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-ltz v12, :cond_2c

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-static {v9}, Lio/github/jmgotemp/Monitor;->menuLevel(I)I

    move-result v9

    invoke-virtual {v2, v11, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/4 v9, 0x1

    invoke-virtual {v2, v10, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 794
    :cond_2c
    const/16 v9, 0x213

    invoke-direct {v1, v9}, Lio/github/jmgotemp/Monitor;->getInt(I)Ljava/lang/Integer;

    move-result-object v9

    .line 795
    if-eqz v9, :cond_2d

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-lez v12, :cond_2d

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    int-to-double v14, v9

    const-wide/high16 v20, 0x4059000000000000L    # 100.0

    div-double v14, v14, v20

    const-string v9, "aperture"

    invoke-virtual {v2, v9, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 796
    :cond_2d
    const/4 v9, -0x1

    invoke-virtual {v2, v13, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    .line 797
    const/16 v13, 0xf

    if-eq v12, v13, :cond_2f

    const/16 v14, 0x10

    if-eq v12, v14, :cond_2f

    const/16 v14, 0x16

    if-eq v12, v14, :cond_2f

    const/16 v14, 0x17

    if-ne v12, v14, :cond_2e

    goto :goto_1c

    :cond_2e
    const/4 v12, 0x0

    goto :goto_1d

    :cond_2f
    :goto_1c
    const/4 v12, 0x1

    .line 798
    :goto_1d
    nop

    .line 799
    if-eqz v0, :cond_30

    if-nez v12, :cond_30

    .line 800
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->reset()Ljava/util/regex/Matcher;

    .line 801
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v12

    if-eqz v12, :cond_30

    const/4 v12, 0x1

    invoke-virtual {v0, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const-string v12, "interp_r"

    invoke-virtual {v7, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-static {v0, v7}, Lio/github/jmgotemp/Monitor;->levelFromCurrent(ILorg/json/JSONArray;)Ljava/lang/Integer;

    move-result-object v0

    move-object v7, v0

    goto :goto_1e

    .line 803
    :cond_30
    const/4 v7, 0x0

    :goto_1e
    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_31

    if-eqz v7, :cond_31

    invoke-virtual {v2, v11, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v3, 0x0

    invoke-virtual {v2, v10, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 804
    :cond_31
    const/4 v10, 0x7

    if-eqz v6, :cond_3e

    .line 806
    invoke-direct/range {p0 .. p0}, Lio/github/jmgotemp/Monitor;->loadFanPrefs()V

    .line 807
    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->fanLo:Ljava/lang/Integer;

    invoke-direct {v1, v0}, Lio/github/jmgotemp/Monitor;->nearestOpt(Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    iget-object v12, v1, Lio/github/jmgotemp/Monitor;->fanHi:Ljava/lang/Integer;

    invoke-direct {v1, v12}, Lio/github/jmgotemp/Monitor;->nearestOpt(Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v12

    .line 808
    iget-object v14, v1, Lio/github/jmgotemp/Monitor;->fanLo:Ljava/lang/Integer;

    invoke-static {v0, v14}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_32

    iget-object v14, v1, Lio/github/jmgotemp/Monitor;->fanHi:Ljava/lang/Integer;

    invoke-static {v12, v14}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_35

    .line 809
    :cond_32
    iput-object v0, v1, Lio/github/jmgotemp/Monitor;->fanLo:Ljava/lang/Integer;

    iput-object v12, v1, Lio/github/jmgotemp/Monitor;->fanHi:Ljava/lang/Integer;

    .line 810
    invoke-direct/range {p0 .. p0}, Lio/github/jmgotemp/Monitor;->prefs()Landroid/content/SharedPreferences;

    move-result-object v14

    invoke-interface {v14}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v14

    if-nez v0, :cond_33

    const/4 v0, 0x0

    goto :goto_1f

    :cond_33
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_1f
    const-string v15, "fan_lo"

    invoke-interface {v14, v15, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-nez v12, :cond_34

    const/4 v12, 0x0

    goto :goto_20

    :cond_34
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    :goto_20
    const-string v14, "fan_hi"

    invoke-interface {v0, v14, v12}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 812
    :cond_35
    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->fanLo:Ljava/lang/Integer;

    if-nez v0, :cond_36

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->fanHi:Ljava/lang/Integer;

    if-nez v0, :cond_36

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->fanApplied:Ljava/lang/Integer;

    if-eqz v0, :cond_37

    :cond_36
    const/4 v3, 0x0

    invoke-direct {v1, v2, v4, v3}, Lio/github/jmgotemp/Monitor;->applyFanTarget(Lorg/json/JSONObject;Ljava/lang/Integer;Z)Ljava/lang/Integer;

    move-result-object v4

    .line 813
    :cond_37
    invoke-static {v2}, Lio/github/jmgotemp/Monitor;->useHi(Lorg/json/JSONObject;)Z

    move-result v0

    .line 814
    if-eqz v0, :cond_38

    iget-object v12, v1, Lio/github/jmgotemp/Monitor;->fanHi:Ljava/lang/Integer;

    goto :goto_21

    :cond_38
    iget-object v12, v1, Lio/github/jmgotemp/Monitor;->fanLo:Ljava/lang/Integer;

    .line 815
    :goto_21
    if-nez v4, :cond_39

    move v4, v9

    goto :goto_22

    :cond_39
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :goto_22
    const-string v14, "now"

    invoke-virtual {v6, v14, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 816
    iget-object v4, v1, Lio/github/jmgotemp/Monitor;->fanLo:Ljava/lang/Integer;

    if-nez v4, :cond_3a

    const/4 v4, 0x0

    goto :goto_23

    :cond_3a
    iget-object v4, v1, Lio/github/jmgotemp/Monitor;->fanLo:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :goto_23
    const-string v14, "lo"

    invoke-virtual {v6, v14, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 817
    iget-object v4, v1, Lio/github/jmgotemp/Monitor;->fanHi:Ljava/lang/Integer;

    if-nez v4, :cond_3b

    const/4 v4, 0x0

    goto :goto_24

    :cond_3b
    iget-object v4, v1, Lio/github/jmgotemp/Monitor;->fanHi:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :goto_24
    const-string v15, "hi"

    invoke-virtual {v6, v15, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 818
    if-eqz v0, :cond_3c

    move-object v14, v15

    :cond_3c
    const-string v0, "use"

    invoke-virtual {v6, v0, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 819
    const-string v0, "boot"

    iget-boolean v4, v1, Lio/github/jmgotemp/Monitor;->fanBoot:Z

    invoke-virtual {v6, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 820
    const-string v0, "level"

    invoke-virtual {v6, v0, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 821
    if-eqz v12, :cond_3d

    const-string v0, "custom"

    invoke-virtual {v6, v0, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 822
    :cond_3d
    const-string v0, "fan_ctl"

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 825
    :cond_3e
    nop

    .line 826
    :try_start_3
    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "dynamic_black_enabled"

    invoke-static {v0, v4, v9}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_25

    :catchall_0
    move-exception v0

    .line 827
    :goto_25
    if-ltz v9, :cond_40

    const/4 v4, 0x1

    if-ne v9, v4, :cond_3f

    const/4 v0, 0x1

    goto :goto_26

    :cond_3f
    const/4 v0, 0x0

    :goto_26
    const-string v4, "al_enabled"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 828
    :cond_40
    if-eqz v7, :cond_42

    const/4 v4, 0x1

    if-eq v9, v4, :cond_41

    if-gez v9, :cond_42

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v2, v11, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-eq v0, v4, :cond_42

    :cond_41
    const-string v0, "brightness_actual"

    invoke-virtual {v2, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 831
    :cond_42
    const-string v0, "/sys/class/thermal/thermal_zone0/temp"

    invoke-static {v0}, Lio/github/jmgotemp/Monitor;->readInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    .line 832
    if-eqz v4, :cond_43

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/lit16 v0, v0, 0x3e8

    const-string v6, "temp"

    invoke-virtual {v2, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 833
    :cond_43
    const-string v0, "/sys/class/thermal/thermal_zone0/trip_point_0_temp"

    invoke-static {v0}, Lio/github/jmgotemp/Monitor;->readInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 834
    const/16 v6, 0x7b

    if-eqz v0, :cond_44

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v7

    div-int/lit16 v7, v7, 0x3e8

    goto :goto_27

    :cond_44
    move v7, v6

    :goto_27
    const-string v9, "trip_passive0"

    invoke-virtual {v2, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 835
    const-string v7, "ro.jmgo.platform"

    invoke-static {v7}, Lio/github/jmgotemp/Monitor;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 836
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_45

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "MediaTek "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v9, "chip"

    invoke-virtual {v2, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 837
    :cond_45
    const-string v7, "/sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq"

    invoke-static {v7}, Lio/github/jmgotemp/Monitor;->readInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    .line 838
    const-string v9, "/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq"

    invoke-static {v9}, Lio/github/jmgotemp/Monitor;->readInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    .line 839
    const-string v11, "/sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq"

    invoke-static {v11}, Lio/github/jmgotemp/Monitor;->readInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v11

    .line 840
    const-string v12, "/sys/class/thermal/cooling_device0/cur_state"

    invoke-static {v12}, Lio/github/jmgotemp/Monitor;->readInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    .line 841
    if-eqz v7, :cond_46

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v14

    div-int/lit16 v14, v14, 0x3e8

    const-string v15, "freq"

    invoke-virtual {v2, v15, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 842
    :cond_46
    if-eqz v9, :cond_47

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v14

    div-int/lit16 v14, v14, 0x3e8

    const-string v15, "freq_hw"

    invoke-virtual {v2, v15, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 843
    :cond_47
    if-eqz v11, :cond_48

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v14

    div-int/lit16 v14, v14, 0x3e8

    const-string v15, "freq_cap"

    invoke-virtual {v2, v15, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 844
    :cond_48
    const-string v14, "/sys/devices/system/cpu/cpu0/cpufreq/scaling_min_freq"

    invoke-static {v14}, Lio/github/jmgotemp/Monitor;->readInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v14

    .line 845
    if-eqz v14, :cond_49

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    div-int/lit16 v14, v14, 0x3e8

    const-string v15, "freq_min"

    invoke-virtual {v2, v15, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 846
    :cond_49
    if-eqz v7, :cond_4a

    if-eqz v9, :cond_4a

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v14

    if-lez v14, :cond_4a

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-float v7, v7

    const/high16 v14, 0x42c80000    # 100.0f

    mul-float/2addr v7, v14

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v7, v9

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const-string v9, "freq_pct"

    invoke-virtual {v2, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 850
    :cond_4a
    iget-object v7, v1, Lio/github/jmgotemp/Monitor;->coolType:Ljava/lang/String;

    if-nez v7, :cond_4c

    const-string v7, "/sys/class/thermal/cooling_device0/type"

    invoke-static {v7}, Lio/github/jmgotemp/Monitor;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_4b

    const-string v7, ""

    goto :goto_28

    :cond_4b
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    :goto_28
    iput-object v7, v1, Lio/github/jmgotemp/Monitor;->coolType:Ljava/lang/String;

    .line 851
    :cond_4c
    if-eqz v11, :cond_4e

    iget-object v7, v1, Lio/github/jmgotemp/Monitor;->capBase:Ljava/lang/Integer;

    if-eqz v7, :cond_4d

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iget-object v9, v1, Lio/github/jmgotemp/Monitor;->capBase:Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-le v7, v9, :cond_4e

    :cond_4d
    iput-object v11, v1, Lio/github/jmgotemp/Monitor;->capBase:Ljava/lang/Integer;

    .line 852
    :cond_4e
    if-eqz v0, :cond_4f

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/lit16 v6, v0, 0x3e8

    .line 853
    :cond_4f
    if-eqz v4, :cond_50

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/lit16 v0, v0, 0x3e8

    sub-int/2addr v6, v13

    if-lt v0, v6, :cond_50

    const/4 v0, 0x1

    goto :goto_29

    :cond_50
    const/4 v0, 0x0

    .line 854
    :goto_29
    if-eqz v0, :cond_53

    if-eqz v11, :cond_51

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->capBase:Ljava/lang/Integer;

    if-eqz v0, :cond_51

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v6, v1, Lio/github/jmgotemp/Monitor;->capBase:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-lt v0, v6, :cond_52

    :cond_51
    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->coolType:Ljava/lang/String;

    const-string v6, "cpu"

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_53

    if-eqz v12, :cond_53

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_53

    :cond_52
    const/4 v0, 0x1

    goto :goto_2a

    :cond_53
    const/4 v0, 0x0

    .line 855
    :goto_2a
    iget-boolean v6, v1, Lio/github/jmgotemp/Monitor;->thrState:Z

    if-eq v0, v6, :cond_55

    iget v6, v1, Lio/github/jmgotemp/Monitor;->thrStreak:I

    const/4 v7, 0x1

    add-int/2addr v6, v7

    iput v6, v1, Lio/github/jmgotemp/Monitor;->thrStreak:I

    const/4 v7, 0x2

    if-lt v6, v7, :cond_54

    iput-boolean v0, v1, Lio/github/jmgotemp/Monitor;->thrState:Z

    const/4 v3, 0x0

    goto :goto_2b

    :cond_54
    const/4 v3, 0x0

    goto :goto_2c

    :cond_55
    const/4 v3, 0x0

    :goto_2b
    iput v3, v1, Lio/github/jmgotemp/Monitor;->thrStreak:I

    .line 856
    :goto_2c
    iget-boolean v0, v1, Lio/github/jmgotemp/Monitor;->thrState:Z

    .line 857
    invoke-static {}, Lio/github/jmgotemp/Monitor;->now()J

    move-result-wide v6

    .line 858
    if-eqz v0, :cond_57

    iget-object v9, v1, Lio/github/jmgotemp/Monitor;->throttleSince:Ljava/lang/Long;

    if-nez v9, :cond_56

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    iput-object v9, v1, Lio/github/jmgotemp/Monitor;->throttleSince:Ljava/lang/Long;

    :cond_56
    iget-object v9, v1, Lio/github/jmgotemp/Monitor;->throttleFirst:Ljava/lang/Long;

    if-nez v9, :cond_58

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    iput-object v6, v1, Lio/github/jmgotemp/Monitor;->throttleFirst:Ljava/lang/Long;

    goto :goto_2d

    .line 859
    :cond_57
    const/4 v6, 0x0

    iput-object v6, v1, Lio/github/jmgotemp/Monitor;->throttleSince:Ljava/lang/Long;

    .line 860
    :cond_58
    :goto_2d
    const-string v6, "throttled"

    invoke-virtual {v2, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 861
    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->throttleSince:Ljava/lang/Long;

    if-eqz v0, :cond_59

    const-string v0, "throttle_since"

    iget-object v6, v1, Lio/github/jmgotemp/Monitor;->throttleSince:Ljava/lang/Long;

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 862
    :cond_59
    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->throttleFirst:Ljava/lang/Long;

    if-eqz v0, :cond_5a

    const-string v0, "throttle_first"

    iget-object v6, v1, Lio/github/jmgotemp/Monitor;->throttleFirst:Ljava/lang/Long;

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 863
    :cond_5a
    const-string v0, "cpu_usage"

    invoke-direct/range {p0 .. p0}, Lio/github/jmgotemp/Monitor;->cpuUsage()I

    move-result v6

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 866
    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->ctx:Landroid/content/Context;

    const-string v6, "activity"

    invoke-virtual {v0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 867
    new-instance v6, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v6}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 868
    invoke-virtual {v0, v6}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 869
    iget-wide v11, v6, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/16 v14, 0x400

    div-long/2addr v11, v14

    const-string v0, "mem_total"

    invoke-virtual {v2, v0, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v6, v6, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    div-long/2addr v6, v14

    const-string v0, "mem_avail"

    invoke-virtual {v2, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 870
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 871
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v6

    div-long/2addr v6, v14

    const-string v9, "storage_free_kb"

    invoke-virtual {v2, v9, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 872
    invoke-virtual {v0}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v6

    div-long/2addr v6, v14

    const-string v0, "storage_total_kb"

    invoke-virtual {v2, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 874
    :try_start_4
    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->ctx:Landroid/content/Context;

    const-string v6, "window"

    invoke-virtual {v0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 875
    invoke-virtual {v0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v0

    .line 876
    const-string v6, "output_width"

    invoke-virtual {v0}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v7

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v6, "output_height"

    invoke-virtual {v0}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v7

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 877
    const-string v6, "output_hz"

    invoke-virtual {v0}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v2, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2e

    .line 878
    :catchall_1
    move-exception v0

    :goto_2e
    nop

    .line 881
    const/4 v3, 0x0

    invoke-direct {v1, v13, v3}, Lio/github/jmgotemp/Monitor;->srcCall(IZ)Ljava/lang/Object;

    move-result-object v0

    .line 882
    instance-of v6, v0, Ljava/lang/Integer;

    if-eqz v6, :cond_5d

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_5d

    .line 883
    const/4 v6, 0x1

    invoke-direct {v1, v6, v6}, Lio/github/jmgotemp/Monitor;->srcCall(IZ)Ljava/lang/Object;

    move-result-object v0

    .line 884
    invoke-direct {v1, v10, v3}, Lio/github/jmgotemp/Monitor;->srcCall(IZ)Ljava/lang/Object;

    move-result-object v6

    .line 885
    const/16 v7, 0xe

    invoke-direct {v1, v7, v3}, Lio/github/jmgotemp/Monitor;->srcCall(IZ)Ljava/lang/Object;

    move-result-object v7

    .line 886
    if-eqz v0, :cond_5b

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v9, "input_rslt"

    invoke-virtual {v2, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 887
    :cond_5b
    instance-of v0, v6, Ljava/lang/Integer;

    if-eqz v0, :cond_5c

    move-object v0, v6

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_5c

    const-string v0, "input_fps"

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 888
    :cond_5c
    instance-of v0, v7, Ljava/lang/Integer;

    if-eqz v0, :cond_5d

    const-string v0, "input_vrr"

    invoke-virtual {v2, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 890
    :cond_5d
    if-eqz v16, :cond_5f

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->maxDmd:Ljava/lang/Double;

    if-eqz v0, :cond_5e

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->maxDmd:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    cmpl-double v0, v6, v9

    if-lez v0, :cond_5f

    :cond_5e
    move-object/from16 v10, v16

    iput-object v10, v1, Lio/github/jmgotemp/Monitor;->maxDmd:Ljava/lang/Double;

    .line 891
    :cond_5f
    if-eqz v8, :cond_61

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->maxLaser:Ljava/lang/Double;

    if-eqz v0, :cond_60

    invoke-virtual {v8}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->maxLaser:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    cmpl-double v0, v6, v9

    if-lez v0, :cond_61

    :cond_60
    iput-object v8, v1, Lio/github/jmgotemp/Monitor;->maxLaser:Ljava/lang/Double;

    .line 892
    :cond_61
    if-eqz v4, :cond_63

    iget-object v0, v1, Lio/github/jmgotemp/Monitor;->maxCpu:Ljava/lang/Integer;

    if-eqz v0, :cond_62

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/lit16 v0, v0, 0x3e8

    iget-object v6, v1, Lio/github/jmgotemp/Monitor;->maxCpu:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-le v0, v6, :cond_63

    :cond_62
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/lit16 v0, v0, 0x3e8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v1, Lio/github/jmgotemp/Monitor;->maxCpu:Ljava/lang/Integer;

    .line 893
    :cond_63
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 894
    iget-object v4, v1, Lio/github/jmgotemp/Monitor;->maxDmd:Ljava/lang/Double;

    if-eqz v4, :cond_64

    iget-object v4, v1, Lio/github/jmgotemp/Monitor;->maxDmd:Ljava/lang/Double;

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 895
    :cond_64
    iget-object v4, v1, Lio/github/jmgotemp/Monitor;->maxLaser:Ljava/lang/Double;

    if-eqz v4, :cond_65

    const-string v4, "laser"

    iget-object v5, v1, Lio/github/jmgotemp/Monitor;->maxLaser:Ljava/lang/Double;

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 896
    :cond_65
    iget-object v4, v1, Lio/github/jmgotemp/Monitor;->maxCpu:Ljava/lang/Integer;

    if-eqz v4, :cond_66

    const-string v4, "cpu"

    iget-object v5, v1, Lio/github/jmgotemp/Monitor;->maxCpu:Ljava/lang/Integer;

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 897
    :cond_66
    const-string v4, "session_max"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 898
    const-string v0, "session_start"

    iget-wide v4, v1, Lio/github/jmgotemp/Monitor;->sessionStart:J

    invoke-virtual {v2, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 899
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const-string v4, "extra_zones"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 900
    :try_start_5
    const-string v0, "app_version"

    iget-object v4, v1, Lio/github/jmgotemp/Monitor;->ctx:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    iget-object v5, v1, Lio/github/jmgotemp/Monitor;->ctx:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/4 v3, 0x0

    invoke-virtual {v4, v5, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_2f

    :catch_3
    move-exception v0

    .line 901
    :goto_2f
    return-object v2
.end method

.method private src()Landroid/os/IBinder;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 249
    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->src:Landroid/os/IBinder;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->src:Landroid/os/IBinder;

    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->src:Landroid/os/IBinder;

    return-object v0

    .line 250
    :cond_0
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 251
    const-class v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getService"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v1, "jmgomiddle-01"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 252
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 254
    :try_start_0
    const-string v3, "com.jmgo.middleware.service.IJmGOSystemService"

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 255
    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-interface {v0, v3, v1, v2, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 256
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    .line 257
    invoke-virtual {v2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    iput-object v0, p0, Lio/github/jmgotemp/Monitor;->src:Landroid/os/IBinder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 258
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 259
    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->src:Landroid/os/IBinder;

    return-object v0

    .line 258
    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    throw v0
.end method

.method private srcCall(IZ)Ljava/lang/Object;
    .locals 5

    .line 264
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 266
    const/4 v2, 0x0

    :try_start_0
    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->src()Landroid/os/IBinder;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 267
    if-nez v3, :cond_0

    .line 271
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 267
    return-object v2

    .line 268
    :cond_0
    :try_start_1
    const-string v4, "com.jmgo.middleware.tv.IJmGOTvInputSrcService"

    invoke-virtual {v0, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 269
    const/4 v4, 0x0

    invoke-interface {v3, p1, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 270
    if-eqz p2, :cond_1

    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 271
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 270
    return-object p1

    .line 271
    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p1

    :catch_0
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    return-object v2
.end method

.method private static useHi(Lorg/json/JSONObject;)Z
    .locals 3

    .line 397
    const-string v0, "brightness_mode"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 398
    const/16 v1, 0xf

    const/4 v2, 0x1

    if-eq v0, v1, :cond_3

    const/16 v1, 0x10

    if-eq v0, v1, :cond_3

    const/16 v1, 0x16

    if-eq v0, v1, :cond_3

    const/16 v1, 0x17

    if-ne v0, v1, :cond_0

    goto :goto_1

    .line 399
    :cond_0
    const-string v0, "brightness_menu"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x7

    if-lt p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :cond_2
    :goto_0
    return v2

    .line 398
    :cond_3
    :goto_1
    return v2
.end method


# virtual methods
.method public declared-synchronized acquire()V
    .locals 1

    monitor-enter p0

    .line 114
    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0, v0}, Lio/github/jmgotemp/Monitor;->acquire(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 114
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized acquire(Z)V
    .locals 4

    monitor-enter p0

    .line 119
    :try_start_0
    iget v0, p0, Lio/github/jmgotemp/Monitor;->users:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lio/github/jmgotemp/Monitor;->users:I

    .line 120
    if-eqz p1, :cond_0

    iget p1, p0, Lio/github/jmgotemp/Monitor;->fastUsers:I

    add-int/2addr p1, v1

    iput p1, p0, Lio/github/jmgotemp/Monitor;->fastUsers:I

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lio/github/jmgotemp/Monitor;->nextTachAt:J

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 121
    :cond_0
    iget-object p1, p0, Lio/github/jmgotemp/Monitor;->thread:Ljava/lang/Thread;

    if-nez p1, :cond_1

    .line 122
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lio/github/jmgotemp/Monitor$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lio/github/jmgotemp/Monitor$$ExternalSyntheticLambda0;-><init>(Lio/github/jmgotemp/Monitor;)V

    const-string v2, "jmgo-monitor"

    invoke-direct {p1, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object p1, p0, Lio/github/jmgotemp/Monitor;->thread:Ljava/lang/Thread;

    .line 123
    iget-object p1, p0, Lio/github/jmgotemp/Monitor;->thread:Ljava/lang/Thread;

    invoke-virtual {p1, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 124
    iget-object p1, p0, Lio/github/jmgotemp/Monitor;->thread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 126
    :cond_1
    monitor-exit p0

    return-void

    .line 118
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized addListener(Lio/github/jmgotemp/Monitor$Listener;)V
    .locals 1

    monitor-enter p0

    .line 111
    :try_start_0
    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 111
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized apiJson()Ljava/lang/String;
    .locals 8

    monitor-enter p0

    .line 201
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 202
    iget-object v1, p0, Lio/github/jmgotemp/Monitor;->latest:Lorg/json/JSONObject;

    .line 205
    const-string v2, "fan_ctl"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 206
    if-eqz v2, :cond_4

    .line 207
    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 208
    iget-object v2, p0, Lio/github/jmgotemp/Monitor;->fanLo:Ljava/lang/Integer;

    iget-object v4, p0, Lio/github/jmgotemp/Monitor;->fanHi:Ljava/lang/Integer;

    .line 209
    const-string v5, "lo"

    const/4 v6, 0x0

    if-nez v2, :cond_0

    move v7, v6

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    :goto_0
    invoke-virtual {v3, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 210
    const-string v5, "hi"

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :goto_1
    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 211
    const-string v5, "boot"

    iget-boolean v6, p0, Lio/github/jmgotemp/Monitor;->fanBoot:Z

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 212
    const-string v5, "hi"

    const-string v6, "use"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move-object v2, v4

    .line 213
    :cond_2
    if-eqz v2, :cond_3

    const-string v4, "custom"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    :cond_3
    const-string v2, "custom"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 214
    :goto_2
    new-instance v2, Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 215
    const-string v1, "fan_ctl"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object v1, v2

    .line 217
    :cond_4
    const-string v2, "latest"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 218
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 219
    iget-object v2, p0, Lio/github/jmgotemp/Monitor;->history:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_3

    .line 220
    :cond_5
    const-string v2, "history"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 221
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 200
    :catchall_0
    move-exception v0

    goto :goto_4

    .line 222
    :catch_0
    move-exception v0

    :try_start_1
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"latest\":{\"error\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"},\"history\":[]}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 200
    :goto_4
    monitor-exit p0

    throw v0
.end method

.method public fanBoot()Z
    .locals 1

    .line 393
    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->loadFanPrefs()V

    iget-boolean v0, p0, Lio/github/jmgotemp/Monitor;->fanBoot:Z

    return v0
.end method

.method public hasFanTarget()Z
    .locals 1

    .line 319
    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->loadFanPrefs()V

    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->fanLo:Ljava/lang/Integer;

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->fanHi:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public latest()Lorg/json/JSONObject;
    .locals 1

    .line 197
    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->latest:Lorg/json/JSONObject;

    return-object v0
.end method

.method public declared-synchronized release()V
    .locals 1

    monitor-enter p0

    .line 115
    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0, v0}, Lio/github/jmgotemp/Monitor;->release(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 115
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized release(Z)V
    .locals 2

    monitor-enter p0

    .line 129
    :try_start_0
    iget v0, p0, Lio/github/jmgotemp/Monitor;->users:I

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lio/github/jmgotemp/Monitor;->users:I

    .line 130
    if-eqz p1, :cond_0

    iget p1, p0, Lio/github/jmgotemp/Monitor;->fastUsers:I

    add-int/lit8 p1, p1, -0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lio/github/jmgotemp/Monitor;->fastUsers:I

    .line 131
    :cond_0
    iget p1, p0, Lio/github/jmgotemp/Monitor;->users:I

    if-nez p1, :cond_1

    iget-object p1, p0, Lio/github/jmgotemp/Monitor;->thread:Ljava/lang/Thread;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lio/github/jmgotemp/Monitor;->thread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    const/4 p1, 0x0

    iput-object p1, p0, Lio/github/jmgotemp/Monitor;->thread:Ljava/lang/Thread;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 132
    :cond_1
    monitor-exit p0

    return-void

    .line 128
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized removeListener(Lio/github/jmgotemp/Monitor$Listener;)V
    .locals 1

    monitor-enter p0

    .line 112
    :try_start_0
    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 112
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setFanBoot(Z)V
    .locals 2

    .line 388
    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->loadFanPrefs()V

    .line 389
    iput-boolean p1, p0, Lio/github/jmgotemp/Monitor;->fanBoot:Z

    .line 390
    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fan_boot"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "fan_bootid"

    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->bootId()I

    move-result v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 391
    return-void
.end method

.method public setFanTargets(II)Ljava/lang/String;
    .locals 4

    .line 374
    :try_start_0
    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->limits()Lorg/json/JSONObject;

    .line 375
    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->loadFanPrefs()V

    .line 376
    invoke-static {}, Lio/github/jmgotemp/Monitor;->model()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/jmgotemp/Monitor;->fanCtlModel(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget v0, p0, Lio/github/jmgotemp/Monitor;->fanAuto:I

    if-gtz v0, :cond_0

    goto :goto_3

    .line 377
    :cond_0
    invoke-direct {p0, p1}, Lio/github/jmgotemp/Monitor;->allowed(I)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {p0, p2}, Lio/github/jmgotemp/Monitor;->allowed(I)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    .line 378
    :cond_1
    const/4 v0, 0x0

    if-lez p1, :cond_2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v0

    :goto_0
    iput-object v1, p0, Lio/github/jmgotemp/Monitor;->fanLo:Ljava/lang/Integer;

    .line 379
    if-lez p2, :cond_3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_1

    :cond_3
    move-object v1, v0

    :goto_1
    iput-object v1, p0, Lio/github/jmgotemp/Monitor;->fanHi:Ljava/lang/Integer;

    .line 380
    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "fan_lo"

    const/4 v3, 0x0

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "fan_hi"

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "fan_bootid"

    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->bootId()I

    move-result v1

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 381
    iget-object p1, p0, Lio/github/jmgotemp/Monitor;->latest:Lorg/json/JSONObject;

    const/4 p2, 0x1

    invoke-direct {p0, p1, v0, p2}, Lio/github/jmgotemp/Monitor;->applyFanTarget(Lorg/json/JSONObject;Ljava/lang/Integer;Z)Ljava/lang/Integer;

    .line 382
    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 383
    :try_start_2
    const-string p1, "ok"
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object p1

    .line 382
    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1

    .line 377
    :cond_4
    :goto_2
    const-string p1, "bad_value"

    return-object p1

    .line 376
    :cond_5
    :goto_3
    const-string p1, "unsupported"
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    return-object p1

    .line 384
    :catch_0
    move-exception p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "error: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
