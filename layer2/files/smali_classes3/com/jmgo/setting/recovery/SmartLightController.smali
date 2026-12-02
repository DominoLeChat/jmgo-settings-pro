.class public final Lcom/jmgo/setting/recovery/SmartLightController;
.super Ljava/lang/Object;
.source "SmartLightController.java"


# static fields
.field private static final APERTURE_CURRENT:I = 0x213

.field public static final DOWN:Ljava/lang/String; = "SMART_BRIGHTNESS_DOWN"

.field private static final H:Landroid/os/Handler;

.field private static final LIGHT_KEY:I = 0x200

.field private static final TAG:Ljava/lang/String; = "JmgoSmartLight"

.field public static final UP:Ljava/lang/String; = "SMART_BRIGHTNESS_UP"

.field private static busy:Z

.field private static currentContext:Landroid/content/Context;

.field private static nativeStepActive:Z

.field private static final queue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/SmartLightController;->H:Landroid/os/Handler;

    .line 21
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/SmartLightController;->queue:Ljava/util/ArrayDeque;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static declared-synchronized confirm(Landroid/content/Context;III)V
    .locals 6

    const-class v0, Lcom/jmgo/setting/recovery/SmartLightController;

    monitor-enter v0

    .line 192
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/SmartLightController;->state()[I

    move-result-object v1

    .line 193
    const/4 v2, 0x0

    aget v3, v1, v2

    const/4 v4, 0x1

    if-ne v3, p1, :cond_1

    aget v3, v1, v4

    if-ne v3, p2, :cond_1

    .line 194
    sput-boolean v2, Lcom/jmgo/setting/recovery/SmartLightController;->busy:Z

    .line 195
    const-string v1, "JmgoSmartLight"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "STEP CONFIRMED iris="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " brightness="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " attempts="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    sget-object p1, Lcom/jmgo/setting/recovery/SmartLightController;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 197
    sget-object p1, Lcom/jmgo/setting/recovery/SmartLightController;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 198
    sget-object p2, Lcom/jmgo/setting/recovery/SmartLightController;->H:Landroid/os/Handler;

    new-instance p3, Lcom/jmgo/setting/recovery/SmartLightController$$ExternalSyntheticLambda2;

    invoke-direct {p3, p0, p1}, Lcom/jmgo/setting/recovery/SmartLightController$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 200
    :cond_0
    monitor-exit v0

    return-void

    .line 202
    :cond_1
    const/16 v3, 0x8

    if-ge p3, v3, :cond_2

    .line 203
    :try_start_1
    sget-object v1, Lcom/jmgo/setting/recovery/SmartLightController;->H:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/recovery/SmartLightController$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1, p2, p3}, Lcom/jmgo/setting/recovery/SmartLightController$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;III)V

    const-wide/16 p0, 0xc8

    invoke-virtual {v1, v2, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 204
    monitor-exit v0

    return-void

    .line 206
    :cond_2
    :try_start_2
    sput-boolean v2, Lcom/jmgo/setting/recovery/SmartLightController;->busy:Z

    .line 207
    sget-object p3, Lcom/jmgo/setting/recovery/SmartLightController;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {p3}, Ljava/util/ArrayDeque;->clear()V

    .line 208
    const-string p3, "JmgoSmartLight"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "STEP NOT CONFIRMED: expected "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "/"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " actual "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    aget p2, v1, v2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    aget p2, v1, v4

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s669:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    aget p2, v1, v2

    aget p3, v1, v4

    invoke-static {p2, p3}, Lcom/jmgo/setting/recovery/SmartLightController;->label(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SmartLightController;->feedback(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 211
    monitor-exit v0

    return-void

    .line 191
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method public static dispatch(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    .line 66
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SmartLightController;->isSmartAction(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 67
    :cond_0
    const/4 v0, 0x1

    if-nez p0, :cond_1

    return v0

    .line 68
    :cond_1
    nop

    .line 69
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_3

    const-string v1, "SMART_BRIGHTNESS_UP"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    move p1, v0

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    :goto_0
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SmartLightController;->step(Landroid/content/Context;I)V

    goto :goto_1

    .line 70
    :cond_3
    sget-object v1, Lcom/jmgo/setting/recovery/SmartLightController;->H:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/recovery/SmartLightController$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1}, Lcom/jmgo/setting/recovery/SmartLightController$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 71
    :goto_1
    return v0
.end method

.method private static feedback(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "STEP_DIAGNOSTIC "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "JmgoSmartLight"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    invoke-static {}, Lcom/jmgo/setting/recovery/SmartLightController;->state()[I

    move-result-object p1

    .line 57
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->smartStep(Landroid/content/Context;)I

    move-result v0

    .line 58
    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    aget v0, p1, v1

    .line 59
    :cond_0
    const/4 v1, 0x0

    aget v2, p1, v1

    const/4 v3, 0x2

    if-lt v2, v3, :cond_1

    aget v2, p1, v1

    const/4 v3, 0x7

    if-gt v2, v3, :cond_1

    .line 60
    aget p1, p1, v1

    invoke-static {p0, v0, p1}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->show(Landroid/content/Context;II)V

    .line 61
    :cond_1
    return-void
.end method

.method public static isNativeStepActive()Z
    .locals 1

    .line 31
    sget-boolean v0, Lcom/jmgo/setting/recovery/SmartLightController;->nativeStepActive:Z

    return v0
.end method

.method public static isSmartAction(Ljava/lang/String;)Z
    .locals 1

    .line 24
    const-string v0, "SMART_BRIGHTNESS_UP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "SMART_BRIGHTNESS_DOWN"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static label(II)Ljava/lang/String;
    .locals 0

    .line 50
    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->status(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$confirm$2(Landroid/content/Context;I)V
    .locals 0

    .line 198
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SmartLightController;->step(Landroid/content/Context;I)V

    return-void
.end method

.method static synthetic lambda$confirm$3(Landroid/content/Context;III)V
    .locals 0

    .line 203
    add-int/lit8 p3, p3, 0x1

    invoke-static {p0, p1, p2, p3}, Lcom/jmgo/setting/recovery/SmartLightController;->confirm(Landroid/content/Context;III)V

    return-void
.end method

.method static synthetic lambda$dispatch$0(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 70
    const-string v0, "SMART_BRIGHTNESS_UP"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SmartLightController;->step(Landroid/content/Context;I)V

    return-void
.end method

.method static synthetic lambda$step$1(Landroid/content/Context;II)V
    .locals 1

    .line 189
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/jmgo/setting/recovery/SmartLightController;->confirm(Landroid/content/Context;III)V

    return-void
.end method

.method static level(I)I
    .locals 1

    .line 39
    const/16 v0, 0x64

    if-ne p0, v0, :cond_0

    const/16 p0, 0xa

    return p0

    .line 40
    :cond_0
    if-ltz p0, :cond_1

    const/16 v0, 0x58

    if-gt p0, v0, :cond_1

    rem-int/lit8 v0, p0, 0xb

    if-nez v0, :cond_1

    div-int/lit8 p0, p0, 0xb

    add-int/lit8 p0, p0, 0x1

    return p0

    .line 41
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static read(I)I
    .locals 3

    .line 33
    :try_start_0
    const-string v0, "com.jmgo.setting.recovery.OemDlpBinderClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    .line 34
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

    .line 33
    return p0

    .line 35
    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OEM read failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "JmgoSmartLight"

    invoke-static {v1, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, -0x1

    return p0
.end method

.method public static resolveActionLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 26
    const-string p0, "SMART_BRIGHTNESS_UP"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s3:Ljava/lang/String;

    return-object p0

    .line 27
    :cond_0
    const-string p0, "SMART_BRIGHTNESS_DOWN"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s4:Ljava/lang/String;

    return-object p0

    .line 28
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static show(Landroid/content/Context;II)V
    .locals 0

    .line 63
    invoke-static {p0, p2, p1}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->show(Landroid/content/Context;II)V

    .line 64
    return-void
.end method

.method private static state()[I
    .locals 3

    .line 44
    const/16 v0, 0x200

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SmartLightController;->read(I)I

    move-result v0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SmartLightController;->level(I)I

    move-result v0

    .line 45
    const/16 v1, 0x213

    invoke-static {v1}, Lcom/jmgo/setting/recovery/SmartLightController;->read(I)I

    move-result v1

    .line 46
    if-lez v1, :cond_0

    rem-int/lit8 v2, v1, 0x64

    if-nez v2, :cond_0

    div-int/lit8 v1, v1, 0x64

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    .line 47
    :goto_0
    filled-new-array {v1, v0}, [I

    move-result-object v0

    return-object v0
.end method

.method private static declared-synchronized step(Landroid/content/Context;I)V
    .locals 16

    move-object/from16 v1, p0

    move/from16 v0, p1

    const-class v2, Lcom/jmgo/setting/recovery/SmartLightController;

    monitor-enter v2

    .line 74
    :try_start_0
    const-string v3, "SMART_LIGHT_STEP"

    invoke-static {v3}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->allowHardwareAction(Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v3, :cond_0

    monitor-exit v2

    return-void

    .line 76
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/jmgo/setting/recovery/QuickFeedback;->suppressNativeBrightnessTopOverlay()V

    .line 77
    sget-boolean v3, Lcom/jmgo/setting/recovery/SmartLightController;->busy:Z

    if-eqz v3, :cond_2

    .line 78
    sget-object v1, Lcom/jmgo/setting/recovery/SmartLightController;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v1

    const/4 v3, 0x5

    if-ge v1, v3, :cond_1

    .line 79
    sget-object v1, Lcom/jmgo/setting/recovery/SmartLightController;->queue:Ljava/util/ArrayDeque;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 80
    const-string v0, "JmgoSmartLight"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Smart step queued while iris/light confirmation in progress, size="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lcom/jmgo/setting/recovery/SmartLightController;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 82
    :cond_1
    const-string v0, "JmgoSmartLight"

    const-string v1, "Smart queue full; action dropped"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 83
    :goto_0
    monitor-exit v2

    return-void

    .line 85
    :cond_2
    :try_start_2
    invoke-static {}, Lcom/jmgo/setting/recovery/SmartLightController;->state()[I

    move-result-object v3

    .line 88
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->smartStep(Landroid/content/Context;)I

    move-result v4

    .line 89
    const/4 v5, -0x1

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-gtz v4, :cond_8

    .line 90
    if-lez v0, :cond_3

    move v5, v6

    :cond_3
    add-int/2addr v4, v5

    .line 91
    const/4 v0, -0x7

    if-ge v4, v0, :cond_4

    .line 92
    aget v3, v3, v7

    invoke-static {v1, v3, v0}, Lcom/jmgo/setting/recovery/SmartLightController;->show(Landroid/content/Context;II)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 93
    monitor-exit v2

    return-void

    .line 95
    :cond_4
    if-lez v4, :cond_6

    .line 96
    :try_start_3
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->leaveSmartZero(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 97
    aget v0, v3, v7

    invoke-static {v1, v0, v6}, Lcom/jmgo/setting/recovery/SmartLightController;->show(Landroid/content/Context;II)V

    goto :goto_1

    .line 98
    :cond_5
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s670:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/SmartLightController;->feedback(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 99
    :goto_1
    monitor-exit v2

    return-void

    .line 101
    :cond_6
    :try_start_4
    invoke-static {v1, v4}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->select(Landroid/content/Context;I)Z

    move-result v0

    .line 102
    if-eqz v0, :cond_7

    aget v0, v3, v7

    invoke-static {v1, v0, v4}, Lcom/jmgo/setting/recovery/SmartLightController;->show(Landroid/content/Context;II)V

    goto :goto_2

    .line 103
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s671:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/SmartLightController;->feedback(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 104
    :goto_2
    monitor-exit v2

    return-void

    .line 106
    :cond_8
    :try_start_5
    aget v4, v3, v7

    if-ltz v4, :cond_1b

    aget v4, v3, v6

    if-gez v4, :cond_9

    goto/16 :goto_c

    .line 111
    :cond_9
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->rememberAutoIfActive(Landroid/content/Context;)V

    .line 112
    if-gez v0, :cond_b

    aget v4, v3, v7

    const/4 v8, 0x7

    if-ne v4, v8, :cond_b

    aget v4, v3, v6

    if-ne v4, v6, :cond_b

    .line 113
    invoke-static {v1, v7}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->select(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 114
    aget v0, v3, v7

    invoke-static {v1, v0, v7}, Lcom/jmgo/setting/recovery/SmartLightController;->show(Landroid/content/Context;II)V

    goto :goto_3

    .line 115
    :cond_a
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s672:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/SmartLightController;->feedback(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 116
    :goto_3
    monitor-exit v2

    return-void

    .line 118
    :cond_b
    :try_start_6
    aget v4, v3, v7

    aget v8, v3, v6

    invoke-static {v4, v8}, Lcom/jmgo/setting/recovery/SmartRoute;->indexOf(II)I

    move-result v4

    .line 119
    aget v8, v3, v7

    aget v9, v3, v6

    invoke-static {v8, v9, v0}, Lcom/jmgo/setting/recovery/SmartRoute;->nextFromAny(III)[I

    move-result-object v8

    .line 120
    if-nez v8, :cond_c

    .line 121
    const-string v0, "JmgoSmartLight"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cannot normalize unsupported OEM values iris="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget v5, v3, v7

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " brightness="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget v5, v3, v6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s673:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v4, v3, v7

    aget v3, v3, v6

    invoke-static {v4, v3}, Lcom/jmgo/setting/recovery/SmartLightController;->label(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/SmartLightController;->feedback(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 123
    monitor-exit v2

    return-void

    .line 125
    :cond_c
    :try_start_7
    aget v9, v8, v7

    aget v8, v8, v6

    .line 126
    aget v10, v3, v7

    if-ne v9, v10, :cond_d

    aget v10, v3, v6

    if-ne v8, v10, :cond_d

    .line 127
    aget v0, v3, v7

    aget v3, v3, v6

    invoke-static {v1, v0, v3}, Lcom/jmgo/setting/recovery/SmartLightController;->show(Landroid/content/Context;II)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 128
    monitor-exit v2

    return-void

    .line 130
    :cond_d
    :try_start_8
    aget v10, v3, v7

    sub-int v10, v9, v10

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    aget v11, v3, v6

    sub-int v11, v8, v11

    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v11

    add-int/2addr v10, v11

    if-eq v10, v6, :cond_e

    .line 131
    const-string v0, "JmgoSmartLight"

    const-string v3, "Non-atomic transition blocked"

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s674:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/SmartLightController;->feedback(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    monitor-exit v2

    return-void

    .line 134
    :cond_e
    :try_start_9
    aget v10, v3, v7

    if-eq v9, v10, :cond_f

    move v10, v6

    goto :goto_4

    :cond_f
    move v10, v7

    .line 135
    :goto_4
    if-gez v4, :cond_10

    .line 136
    const-string v11, "JmgoSmartLight"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "OFF_ROUTE_RECOVERY: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    aget v13, v3, v7

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    aget v13, v3, v6

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " -> "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " direction="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    :cond_10
    invoke-static {v9, v8}, Lcom/jmgo/setting/recovery/SmartRoute;->indexOf(II)I

    move-result v0

    .line 140
    aget v11, v3, v7

    aget v3, v3, v6

    .line 141
    if-eqz v10, :cond_11

    invoke-static {v9, v11}, Ljava/lang/Integer;->compare(II)I

    move-result v12

    goto :goto_5

    :cond_11
    invoke-static {v8, v3}, Ljava/lang/Integer;->compare(II)I

    move-result v12

    .line 142
    :goto_5
    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v13

    if-eq v13, v6, :cond_12

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s675:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/SmartLightController;->feedback(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    monitor-exit v2

    return-void

    .line 143
    :cond_12
    :try_start_a
    sput-boolean v6, Lcom/jmgo/setting/recovery/SmartLightController;->busy:Z

    .line 144
    sput-object v1, Lcom/jmgo/setting/recovery/SmartLightController;->currentContext:Landroid/content/Context;

    .line 146
    invoke-static {v1, v8, v9, v10}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->show(Landroid/content/Context;IIZ)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 148
    :try_start_b
    sput-boolean v6, Lcom/jmgo/setting/recovery/SmartLightController;->nativeStepActive:Z

    .line 149
    const/4 v13, 0x0

    if-eqz v10, :cond_18

    .line 152
    const-string v12, "com.jmgo.setting.recovery.OemDlpBinderClient"

    invoke-static {v12}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    .line 153
    const-string v14, "getArray"

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v15}, [Ljava/lang/Class;

    move-result-object v15

    invoke-virtual {v12, v14, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v14

    const/16 v15, 0x212

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v15}, [Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v14, v13, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [I

    .line 154
    nop

    .line 155
    if-eqz v14, :cond_16

    move v15, v5

    :goto_6
    array-length v13, v14

    if-ge v7, v13, :cond_15

    .line 156
    aget v13, v14, v7

    mul-int/lit8 v6, v11, 0x64

    if-ne v13, v6, :cond_13

    move v15, v7

    .line 157
    :cond_13
    aget v6, v14, v7

    mul-int/lit8 v13, v9, 0x64

    if-ne v6, v13, :cond_14

    move v5, v7

    .line 155
    :cond_14
    add-int/lit8 v7, v7, 0x1

    const/4 v6, 0x1

    const/4 v13, 0x0

    goto :goto_6

    :cond_15
    move v6, v5

    move v5, v15

    goto :goto_7

    :cond_16
    move v6, v5

    .line 159
    :goto_7
    if-ltz v5, :cond_17

    sub-int v7, v6, v5

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    const/4 v13, 0x1

    if-ne v7, v13, :cond_17

    .line 162
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v13, "set"

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v14, v15}, [Ljava/lang/Class;

    move-result-object v14

    invoke-virtual {v12, v13, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v12

    .line 163
    const/16 v13, 0x213

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    mul-int/lit8 v15, v9, 0x64

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v14, v15}, [Ljava/lang/Object;

    move-result-object v14

    const/4 v15, 0x0

    invoke-virtual {v12, v15, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 162
    invoke-virtual {v7, v12}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 164
    invoke-static {v13}, Lcom/jmgo/setting/recovery/SmartLightController;->read(I)I

    move-result v12

    .line 165
    const-string v13, "JmgoSmartLight"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "IRIS_DLP_SET old="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, " target="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, " result="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v14, " immediateReadback="

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v12, " nativeGearIndex="

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "->"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v13, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    goto :goto_8

    .line 160
    :cond_17
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Nonadjacent OEM iris gear "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 171
    :cond_18
    const-string v5, "com.jmgo.setting.recovery.QuickActionExecutor"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 172
    const-string v6, "stepBrightness"

    const-class v7, Landroid/content/Context;

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v7, v13}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 173
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 174
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v1, v6}, [Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v5, v7, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    :goto_8
    const-string v5, "JmgoSmartLight"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "STEP "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " -> "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " via native DLP "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v10, :cond_19

    const-string v4, "APERTURE"

    goto :goto_9

    :cond_19
    const-string v4, "BRIGHTNESS"

    :goto_9
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " old="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "/"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " target="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 185
    const/4 v3, 0x0

    :try_start_c
    sput-boolean v3, Lcom/jmgo/setting/recovery/SmartLightController;->nativeStepActive:Z

    .line 186
    nop

    .line 188
    if-eqz v10, :cond_1a

    const-wide/16 v3, 0x546

    goto :goto_a

    :cond_1a
    const-wide/16 v3, 0x226

    .line 189
    :goto_a
    sget-object v0, Lcom/jmgo/setting/recovery/SmartLightController;->H:Landroid/os/Handler;

    new-instance v5, Lcom/jmgo/setting/recovery/SmartLightController$$ExternalSyntheticLambda1;

    invoke-direct {v5, v1, v9, v8}, Lcom/jmgo/setting/recovery/SmartLightController$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;II)V

    invoke-virtual {v0, v5, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 190
    monitor-exit v2

    return-void

    .line 185
    :catchall_0
    move-exception v0

    goto :goto_b

    .line 178
    :catch_0
    move-exception v0

    .line 179
    const/4 v3, 0x0

    :try_start_d
    sput-boolean v3, Lcom/jmgo/setting/recovery/SmartLightController;->busy:Z

    .line 180
    sget-object v3, Lcom/jmgo/setting/recovery/SmartLightController;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->clear()V

    .line 181
    const-string v3, "JmgoSmartLight"

    const-string v4, "Native adjustment failed"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 182
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s676:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/SmartLightController;->feedback(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 185
    const/4 v1, 0x0

    :try_start_e
    sput-boolean v1, Lcom/jmgo/setting/recovery/SmartLightController;->nativeStepActive:Z
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    .line 183
    monitor-exit v2

    return-void

    .line 185
    :goto_b
    const/4 v1, 0x0

    :try_start_f
    sput-boolean v1, Lcom/jmgo/setting/recovery/SmartLightController;->nativeStepActive:Z

    .line 186
    throw v0

    .line 107
    :cond_1b
    :goto_c
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s677:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/SmartLightController;->feedback(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    monitor-exit v2

    return-void

    .line 73
    :catchall_1
    move-exception v0

    :try_start_10
    monitor-exit v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    throw v0
.end method
