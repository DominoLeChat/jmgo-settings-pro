.class final Lcom/jmgo/setting/recovery/GmhNativePointer;
.super Ljava/lang/Object;
.source "GmhNativePointer.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field private static final AVAILABLE:Z

.field private static final LOAD_ERROR:Ljava/lang/String;


# instance fields
.field private confidence:F

.field private gain:F

.field private gravity:F

.field private gravityY:F

.field private lastNanos:J

.field private mode:I

.field private packets:I

.field private rate:F

.field private relativeDx:D

.field private relativeDy:D

.field private sensitivity:D

.field private state:J

.field private stationarySuppressed:I

.field private x:D

.field private y:D


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 12
    nop

    .line 13
    :try_start_0
    const-string v0, "jmgo_gmh"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 14
    const-string v0, ""

    const/4 v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 15
    :goto_0
    sput-boolean v1, Lcom/jmgo/setting/recovery/GmhNativePointer;->AVAILABLE:Z

    sput-object v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->LOAD_ERROR:Ljava/lang/String;

    .line 16
    return-void
.end method

.method constructor <init>(Lcom/jmgo/setting/recovery/GyroCalibration;)V
    .locals 4

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->state:J

    .line 24
    iput-wide v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->lastNanos:J

    .line 25
    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    iput-wide v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->x:D

    iput-wide v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->y:D

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    iput-wide v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->sensitivity:D

    .line 26
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->relativeDx:D

    iput-wide v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->relativeDy:D

    .line 27
    const v2, 0x3edc28f6    # 0.43f

    iput v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->gain:F

    const/4 v2, 0x0

    iput v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->rate:F

    iput v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->gravity:F

    iput v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->confidence:F

    iput v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->gravityY:F

    .line 28
    const/4 v2, 0x1

    iput v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->mode:I

    const/4 v2, 0x0

    iput v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->packets:I

    iput v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->stationarySuppressed:I

    .line 31
    sget-boolean v2, Lcom/jmgo/setting/recovery/GmhNativePointer;->AVAILABLE:Z

    if-eqz v2, :cond_2

    .line 32
    if-eqz p1, :cond_1

    .line 33
    iget-object v2, p1, Lcom/jmgo/setting/recovery/GyroCalibration;->bias:[F

    iget-object v3, p1, Lcom/jmgo/setting/recovery/GyroCalibration;->right:[F

    iget-object p1, p1, Lcom/jmgo/setting/recovery/GyroCalibration;->up:[F

    invoke-static {v2, v3, p1}, Lcom/jmgo/setting/recovery/GmhNativePointer;->nCreate([F[F[F)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->state:J

    .line 34
    iget-wide v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->state:J

    cmp-long p1, v2, v0

    if-eqz p1, :cond_0

    .line 35
    return-void

    .line 34
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "nativeCreate returned null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 32
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "saved v2 axes required"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 31
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Native C++ module unavailable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/jmgo/setting/recovery/GmhNativePointer;->LOAD_ERROR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static adaptiveGain(D)D
    .locals 8

    .line 39
    const-wide/high16 v0, 0x4028000000000000L    # 12.0

    sub-double/2addr p0, v0

    const-wide v0, 0x4051800000000000L    # 70.0

    div-double v2, p0, v0

    const-wide/16 v4, 0x0

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v2 .. v7}, Lcom/jmgo/setting/recovery/GmhNativePointer;->clamp(DDD)D

    move-result-wide p0

    .line 40
    const-wide v0, 0x3ff851eb851eb852L    # 1.52

    mul-double/2addr p0, v0

    const-wide v0, 0x3fdb851eb851eb85L    # 0.43

    add-double/2addr p0, v0

    return-wide p0
.end method

.method static clamp(DDD)D
    .locals 0

    .line 36
    invoke-static {p4, p5, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    invoke-static {p2, p3, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    return-wide p0
.end method

.method static isAvailable()Z
    .locals 1

    .line 17
    sget-boolean v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->AVAILABLE:Z

    return v0
.end method

.method static loadError()Ljava/lang/String;
    .locals 1

    .line 18
    sget-object v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->LOAD_ERROR:Ljava/lang/String;

    return-object v0
.end method

.method static native nCreate([F[F[F)J
.end method

.method static native nDestroy(J)V
.end method

.method static native nUpdate(JIIIIIIFI)[F
.end method


# virtual methods
.method adjust(Z)V
    .locals 10

    .line 69
    iget-wide v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->sensitivity:D

    if-eqz p1, :cond_0

    const-wide v2, 0x3ff199999999999aL    # 1.1

    goto :goto_0

    :cond_0
    const-wide v2, 0x3fed1745d1745d17L    # 0.9090909090909091

    :goto_0
    mul-double v4, v0, v2

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    const-wide v8, 0x3ffccccccccccccdL    # 1.8

    invoke-static/range {v4 .. v9}, Lcom/jmgo/setting/recovery/GmhNativePointer;->clamp(DDD)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->sensitivity:D

    return-void
.end method

.method public close()V
    .locals 4

    .line 78
    iget-wide v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->state:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->state:J

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/GmhNativePointer;->nDestroy(J)V

    iput-wide v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->state:J

    :cond_0
    return-void
.end method

.method confidence()F
    .locals 1

    .line 74
    iget v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->confidence:F

    return v0
.end method

.method gain()F
    .locals 4

    .line 72
    iget v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->gain:F

    float-to-double v0, v0

    iget-wide v2, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->sensitivity:D

    mul-double/2addr v0, v2

    double-to-float v0, v0

    return v0
.end method

.method gravity()F
    .locals 1

    .line 73
    iget v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->gravity:F

    return v0
.end method

.method gravityY()F
    .locals 1

    .line 75
    iget v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->gravityY:F

    return v0
.end method

.method nextSpace()V
    .locals 1

    .line 67
    iget v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->mode:I

    add-int/lit8 v0, v0, 0x1

    rem-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->mode:I

    return-void
.end method

.method packets()I
    .locals 1

    .line 76
    iget v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->packets:I

    return v0
.end method

.method rate()F
    .locals 1

    .line 71
    iget v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->rate:F

    return v0
.end method

.method recenter()V
    .locals 2

    .line 66
    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->y:D

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->x:D

    return-void
.end method

.method relativeDx()D
    .locals 2

    .line 63
    iget-wide v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->relativeDx:D

    return-wide v0
.end method

.method relativeDy()D
    .locals 2

    .line 64
    iget-wide v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->relativeDy:D

    return-wide v0
.end method

.method setPosition(DD)V
    .locals 6

    .line 65
    const-wide/16 v2, 0x0

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    move-wide v0, p1

    invoke-static/range {v0 .. v5}, Lcom/jmgo/setting/recovery/GmhNativePointer;->clamp(DDD)D

    move-result-wide p1

    iput-wide p1, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->x:D

    move-wide v0, p3

    invoke-static/range {v0 .. v5}, Lcom/jmgo/setting/recovery/GmhNativePointer;->clamp(DDD)D

    move-result-wide p1

    iput-wide p1, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->y:D

    return-void
.end method

.method setSensitivity(D)V
    .locals 6

    .line 68
    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    const-wide v4, 0x3ffccccccccccccdL    # 1.8

    move-wide v0, p1

    invoke-static/range {v0 .. v5}, Lcom/jmgo/setting/recovery/GmhNativePointer;->clamp(DDD)D

    move-result-wide p1

    iput-wide p1, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->sensitivity:D

    return-void
.end method

.method space()Ljava/lang/String;
    .locals 2

    .line 70
    iget v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->mode:I

    if-nez v0, :cond_0

    const-string v0, "LOCAL"

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const-string v0, "PLAYER"

    goto :goto_0

    :cond_1
    const-string v0, "WORLD"

    :goto_0
    return-object v0
.end method

.method stationarySuppressed()I
    .locals 1

    .line 77
    iget v0, p0, Lcom/jmgo/setting/recovery/GmhNativePointer;->stationarySuppressed:I

    return v0
.end method

.method step(IIIIIIJ)[D
    .locals 19

    .line 43
    move-object/from16 v0, p0

    move-wide/from16 v1, p7

    const-wide/16 v3, 0x0

    iput-wide v3, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->relativeDy:D

    iput-wide v3, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->relativeDx:D

    .line 44
    iget-wide v3, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->state:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    const/4 v4, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-nez v3, :cond_0

    iget-wide v1, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->x:D

    iget-wide v5, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->y:D

    new-array v3, v4, [D

    aput-wide v1, v3, v7

    aput-wide v5, v3, v8

    return-object v3

    .line 45
    :cond_0
    iget v3, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->packets:I

    add-int/2addr v3, v8

    iput v3, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->packets:I

    .line 46
    iget-wide v9, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->lastNanos:J

    cmp-long v3, v9, v5

    if-nez v3, :cond_1

    iput-wide v1, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->lastNanos:J

    iget-wide v1, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->x:D

    iget-wide v5, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->y:D

    new-array v3, v4, [D

    aput-wide v1, v3, v7

    aput-wide v5, v3, v8

    return-object v3

    .line 47
    :cond_1
    iget-wide v9, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->lastNanos:J

    sub-long v9, v1, v9

    iput-wide v1, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->lastNanos:J

    .line 48
    cmp-long v1, v9, v5

    if-lez v1, :cond_6

    const-wide/32 v1, 0x8583b00

    cmp-long v1, v9, v1

    if-lez v1, :cond_2

    goto/16 :goto_1

    .line 49
    :cond_2
    long-to-double v1, v9

    const-wide v5, 0x41cdcd6500000000L    # 1.0E9

    div-double v9, v1, v5

    const-wide v11, 0x3f80624dd2f1a9fcL    # 0.008

    const-wide v13, 0x3fa70a3d70a3d70aL    # 0.045

    invoke-static/range {v9 .. v14}, Lcom/jmgo/setting/recovery/GmhNativePointer;->clamp(DDD)D

    move-result-wide v1

    double-to-float v1, v1

    .line 50
    iget-wide v9, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->state:J

    iget v2, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->mode:I

    move/from16 v11, p1

    move/from16 v12, p2

    move/from16 v13, p3

    move/from16 v14, p4

    move/from16 v15, p5

    move/from16 v16, p6

    move/from16 v17, v1

    move/from16 v18, v2

    invoke-static/range {v9 .. v18}, Lcom/jmgo/setting/recovery/GmhNativePointer;->nUpdate(JIIIIIIFI)[F

    move-result-object v2

    .line 51
    if-eqz v2, :cond_5

    array-length v3, v2

    const/4 v5, 0x6

    if-ge v3, v5, :cond_3

    goto/16 :goto_0

    .line 52
    :cond_3
    aget v3, v2, v4

    iput v3, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->gravity:F

    const/4 v3, 0x3

    aget v3, v2, v3

    iput v3, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->confidence:F

    const/4 v3, 0x5

    aget v3, v2, v3

    iput v3, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->gravityY:F

    .line 53
    aget v3, v2, v7

    float-to-double v5, v3

    aget v3, v2, v8

    float-to-double v9, v3

    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    double-to-float v3, v5

    iput v3, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->rate:F

    .line 54
    iget v3, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->rate:F

    float-to-double v5, v3

    invoke-static {v5, v6}, Lcom/jmgo/setting/recovery/GmhNativePointer;->adaptiveGain(D)D

    move-result-wide v5

    double-to-float v3, v5

    iput v3, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->gain:F

    .line 55
    iget v3, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->rate:F

    const v5, 0x3f333333    # 0.7f

    cmpg-float v3, v3, v5

    if-gez v3, :cond_4

    iget v1, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->stationarySuppressed:I

    add-int/2addr v1, v8

    iput v1, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->stationarySuppressed:I

    iget-wide v1, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->x:D

    iget-wide v5, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->y:D

    new-array v3, v4, [D

    aput-wide v1, v3, v7

    aput-wide v5, v3, v8

    return-object v3

    .line 57
    :cond_4
    aget v3, v2, v7

    mul-float/2addr v3, v1

    float-to-double v5, v3

    const-wide/high16 v9, 0x4053000000000000L    # 76.0

    div-double/2addr v5, v9

    iget v3, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->gain:F

    float-to-double v9, v3

    mul-double/2addr v5, v9

    iget-wide v9, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->sensitivity:D

    mul-double/2addr v5, v9

    const-wide v9, -0x404f5c28f5c28f5cL    # -0.065

    const-wide v11, 0x3fb0a3d70a3d70a4L    # 0.065

    move-wide/from16 p1, v5

    move-wide/from16 p3, v9

    move-wide/from16 p5, v11

    invoke-static/range {p1 .. p6}, Lcom/jmgo/setting/recovery/GmhNativePointer;->clamp(DDD)D

    move-result-wide v5

    .line 58
    aget v2, v2, v8

    mul-float/2addr v2, v1

    float-to-double v1, v2

    const-wide/high16 v9, 0x404b000000000000L    # 54.0

    div-double/2addr v1, v9

    iget v3, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->gain:F

    float-to-double v9, v3

    mul-double/2addr v1, v9

    iget-wide v9, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->sensitivity:D

    mul-double/2addr v1, v9

    const-wide v9, -0x404f5c28f5c28f5cL    # -0.065

    move-wide/from16 p1, v1

    move-wide/from16 p3, v9

    invoke-static/range {p1 .. p6}, Lcom/jmgo/setting/recovery/GmhNativePointer;->clamp(DDD)D

    move-result-wide v1

    .line 59
    iput-wide v5, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->relativeDx:D

    iput-wide v1, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->relativeDy:D

    .line 60
    iget-wide v9, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->x:D

    add-double/2addr v5, v9

    const-wide/16 v9, 0x0

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    move-wide/from16 p1, v5

    move-wide/from16 p3, v9

    move-wide/from16 p5, v11

    invoke-static/range {p1 .. p6}, Lcom/jmgo/setting/recovery/GmhNativePointer;->clamp(DDD)D

    move-result-wide v5

    iput-wide v5, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->x:D

    iget-wide v5, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->y:D

    add-double/2addr v1, v5

    const-wide/16 v5, 0x0

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    move-wide/from16 p1, v1

    move-wide/from16 p3, v5

    move-wide/from16 p5, v9

    invoke-static/range {p1 .. p6}, Lcom/jmgo/setting/recovery/GmhNativePointer;->clamp(DDD)D

    move-result-wide v1

    iput-wide v1, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->y:D

    .line 61
    iget-wide v1, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->x:D

    iget-wide v5, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->y:D

    new-array v3, v4, [D

    aput-wide v1, v3, v7

    aput-wide v5, v3, v8

    return-object v3

    .line 51
    :cond_5
    :goto_0
    iget-wide v1, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->x:D

    iget-wide v5, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->y:D

    new-array v3, v4, [D

    aput-wide v1, v3, v7

    aput-wide v5, v3, v8

    return-object v3

    .line 48
    :cond_6
    :goto_1
    iget-wide v1, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->x:D

    iget-wide v5, v0, Lcom/jmgo/setting/recovery/GmhNativePointer;->y:D

    new-array v3, v4, [D

    aput-wide v1, v3, v7

    aput-wide v5, v3, v8

    return-object v3
.end method
