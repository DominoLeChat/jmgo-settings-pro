.class public final Lcom/jmgo/setting/recovery/SerialLightController;
.super Ljava/lang/Object;
.source "SerialLightController.java"


# static fields
.field private static final H:Landroid/os/Handler;

.field private static final MAX_PENDING:I = 0xa

.field private static final Q:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "JmgoSerialLight"

.field private static busy:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 14
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/SerialLightController;->H:Landroid/os/Handler;

    .line 15
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/SerialLightController;->Q:Ljava/util/ArrayDeque;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dispatch(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 21
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 22
    :cond_0
    const-string v1, "BRIGHTNESS_UP"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "BRIGHTNESS_DOWN"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 23
    const-string v1, "APERTURE_UP"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "APERTURE_DOWN"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 24
    :cond_1
    nop

    .line 25
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_2

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SerialLightController;->enqueue(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 26
    :cond_2
    sget-object v0, Lcom/jmgo/setting/recovery/SerialLightController;->H:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 27
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static dispatchRepeat(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 31
    if-eqz p1, :cond_3

    const-string v0, "BRIGHTNESS_UP"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "BRIGHTNESS_DOWN"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 32
    const-string v0, "APERTURE_UP"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "APERTURE_DOWN"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 33
    :cond_0
    nop

    .line 34
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 35
    sget-boolean v0, Lcom/jmgo/setting/recovery/SerialLightController;->busy:Z

    if-nez v0, :cond_2

    sget-object v0, Lcom/jmgo/setting/recovery/SerialLightController;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SerialLightController;->enqueue(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 36
    :cond_1
    sget-object v0, Lcom/jmgo/setting/recovery/SerialLightController;->H:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 37
    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0

    .line 32
    :cond_3
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method private static enqueue(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 45
    sget-object v0, Lcom/jmgo/setting/recovery/SerialLightController;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_0

    const-string p0, "JmgoSerialLight"

    const-string p1, "Queue full; pending adjustment not accepted"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 46
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/SerialLightController;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 47
    sget-boolean p1, Lcom/jmgo/setting/recovery/SerialLightController;->busy:Z

    if-nez p1, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SerialLightController;->next(Landroid/content/Context;)V

    .line 48
    :cond_1
    return-void
.end method

.method private static expected(Ljava/lang/String;I)I
    .locals 6

    .line 55
    const-string v0, "_UP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 56
    :goto_0
    const-string v3, "BRIGHTNESS_"

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 57
    if-ltz p1, :cond_4

    const/16 p0, 0x64

    if-le p1, p0, :cond_1

    goto :goto_3

    .line 58
    :cond_1
    const/16 v1, 0xa

    if-ne p1, p0, :cond_2

    move p1, v1

    goto :goto_1

    :cond_2
    div-int/lit8 p1, p1, 0xb

    add-int/2addr p1, v2

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 59
    :goto_1
    add-int/2addr p1, v0

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 60
    if-ne p1, v1, :cond_3

    goto :goto_2

    :cond_3
    sub-int/2addr p1, v2

    mul-int/lit8 p0, p1, 0xb

    :goto_2
    return p0

    .line 57
    :cond_4
    :goto_3
    return v1

    .line 62
    :cond_5
    const/16 p0, 0x212

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SerialLightController;->getArray(I)[I

    move-result-object p0

    .line 63
    if-nez p0, :cond_6

    return v1

    .line 64
    :cond_6
    const/4 v3, 0x0

    move v4, v3

    :goto_4
    array-length v5, p0

    if-ge v4, v5, :cond_8

    aget v5, p0, v4

    if-ne v5, p1, :cond_7

    .line 65
    array-length p1, p0

    sub-int/2addr p1, v2

    add-int/2addr v4, v0

    invoke-static {p1, v4}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 66
    aget p0, p0, p1

    return p0

    .line 64
    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 68
    :cond_8
    return v1
.end method

.method private static get(I)I
    .locals 3

    .line 40
    :try_start_0
    const-string v0, "com.jmgo.setting.recovery.OemDlpBinderClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    .line 41
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    return p0

    .line 42
    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Read failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "JmgoSerialLight"

    invoke-static {v1, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, -0x1

    return p0
.end method

.method private static getArray(I)[I
    .locals 4

    .line 50
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.jmgo.setting.recovery.OemDlpBinderClient"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getArray"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    .line 51
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 50
    return-object p0

    .line 52
    :catch_0
    move-exception p0

    return-object v0
.end method

.method static synthetic lambda$dispatch$0(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SerialLightController;->enqueue(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$dispatchRepeat$1(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 36
    sget-boolean v0, Lcom/jmgo/setting/recovery/SerialLightController;->busy:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/SerialLightController;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SerialLightController;->enqueue(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$next$3(Landroid/content/Context;Ljava/lang/String;IIIJZ)V
    .locals 9

    .line 99
    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-wide v5, p5

    move/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lcom/jmgo/setting/recovery/SerialLightController;->settled(Landroid/content/Context;Ljava/lang/String;IIIJIZ)V

    return-void
.end method

.method static synthetic lambda$settled$2(Landroid/content/Context;Ljava/lang/String;IIIJIZ)V
    .locals 9

    .line 75
    add-int/lit8 v7, p7, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-wide v5, p5

    move/from16 v8, p8

    invoke-static/range {v0 .. v8}, Lcom/jmgo/setting/recovery/SerialLightController;->settled(Landroid/content/Context;Ljava/lang/String;IIIJIZ)V

    return-void
.end method

.method private static next(Landroid/content/Context;)V
    .locals 12

    .line 84
    sget-object v0, Lcom/jmgo/setting/recovery/SerialLightController;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    .line 85
    if-nez v3, :cond_0

    const/4 p0, 0x0

    sput-boolean p0, Lcom/jmgo/setting/recovery/SerialLightController;->busy:Z

    return-void

    .line 86
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/SerialLightController;->busy:Z

    .line 87
    const-string v1, "APERTURE_"

    invoke-virtual {v3, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    .line 88
    if-eqz v10, :cond_1

    const/16 v1, 0x213

    goto :goto_0

    :cond_1
    const/16 v1, 0x200

    :goto_0
    move v4, v1

    .line 89
    invoke-static {v4}, Lcom/jmgo/setting/recovery/SerialLightController;->get(I)I

    move-result v5

    .line 90
    invoke-static {v3, v5}, Lcom/jmgo/setting/recovery/SerialLightController;->expected(Ljava/lang/String;I)I

    move-result v6

    .line 93
    :try_start_0
    const-string v1, "com.jmgo.setting.recovery.QuickActionExecutor"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 94
    if-eqz v10, :cond_2

    const-string v2, "stepAperture"

    goto :goto_1

    :cond_2
    const-string v2, "stepBrightness"

    :goto_1
    const-class v7, Landroid/content/Context;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v7, v8}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v1, v2, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 95
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 96
    const-string v2, "_UP"

    invoke-virtual {v3, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    const/4 v0, -0x1

    :goto_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 97
    goto :goto_3

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Native step failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmgoSerialLight"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 98
    :goto_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 99
    sget-object v0, Lcom/jmgo/setting/recovery/SerialLightController;->H:Landroid/os/Handler;

    new-instance v11, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;

    move-object v1, v11

    move-object v2, p0

    move v9, v10

    invoke-direct/range {v1 .. v9}, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/String;IIIJZ)V

    if-eqz v10, :cond_4

    const-wide/16 v1, 0x546

    goto :goto_4

    :cond_4
    const-wide/16 v1, 0x1c2

    :goto_4
    invoke-virtual {v0, v11, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 100
    return-void
.end method

.method private static settled(Landroid/content/Context;Ljava/lang/String;IIIJIZ)V
    .locals 12

    .line 72
    move/from16 v5, p4

    invoke-static {p2}, Lcom/jmgo/setting/recovery/SerialLightController;->get(I)I

    move-result v0

    .line 73
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sub-long v1, v1, p5

    .line 74
    if-ltz v5, :cond_0

    if-eq v0, v5, :cond_0

    const-wide/16 v3, 0x9c4

    cmp-long v3, v1, v3

    if-gez v3, :cond_0

    .line 75
    sget-object v10, Lcom/jmgo/setting/recovery/SerialLightController;->H:Landroid/os/Handler;

    new-instance v11, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda2;

    move-object v0, v11

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move-wide/from16 v6, p5

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;Ljava/lang/String;IIIJIZ)V

    const-wide/16 v0, 0xc8

    invoke-virtual {v10, v11, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 76
    return-void

    .line 78
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "step="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object v4, p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move v4, p3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " expected="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " settleMs="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " polls="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, p7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmgoSerialLight"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    if-ltz v5, :cond_1

    if-eq v0, v5, :cond_1

    const-string v0, "Step not confirmed; next native operation may be limited by firmware"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SerialLightController;->next(Landroid/content/Context;)V

    .line 82
    return-void
.end method
