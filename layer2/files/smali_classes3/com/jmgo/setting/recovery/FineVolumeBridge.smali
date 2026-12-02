.class public final Lcom/jmgo/setting/recovery/FineVolumeBridge;
.super Ljava/lang/Object;
.source "FineVolumeBridge.java"


# static fields
.field private static final HOLD_CAP_MS:J = 0x1f40L

.field private static final HOLD_CAP_STEPS:I = 0x6e

.field private static final HOLD_DELAY_MS:J = 0x15eL

.field private static final HOLD_REPEAT_MS:J = 0x49L

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final MODEL:Ljava/lang/String; = "KD11CN"

.field private static final OPT:Ljava/lang/String; = "enabled"

.field private static final PREF:Ljava/lang/String; = "jmgo_fine_volume_v1"

.field private static final TAG:Ljava/lang/String; = "JMGO_FINE_VOLUME"

.field private static active:Z

.field private static audio:Landroid/media/AudioManager;

.field private static consumedKey:I

.field private static deviceCallback:Landroid/media/AudioDeviceCallback;

.field private static dsp:Landroid/media/audiofx/DynamicsProcessing;

.field private static expectedNative:I

.field private static fine:I

.field private static heldCode:I

.field private static holdEpoch:I

.field private static holdRepeat:Ljava/lang/Runnable;

.field private static holdRepeatCount:I

.field private static holdStartedAt:J

.field private static lastKeyEventAt:J

.field private static overlayContext:Landroid/content/Context;

.field private static owner:Landroid/content/Context;

.field private static reconcileEpoch:I

.field private static reconcileFailures:I

.field private static serviceReady:Z

.field private static volumeBroadcastObserver:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 35
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->LOCK:Ljava/lang/Object;

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->MAIN:Landroid/os/Handler;

    .line 44
    const/4 v0, -0x1

    sput v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    .line 45
    sput v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->expectedNative:I

    .line 46
    sput v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->consumedKey:I

    .line 47
    const/4 v1, 0x0

    sput v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->reconcileEpoch:I

    .line 48
    sput v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->reconcileFailures:I

    .line 49
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/jmgo/setting/recovery/FineVolumeBridge;->lastKeyEventAt:J

    .line 51
    sput v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->heldCode:I

    .line 52
    sput v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdEpoch:I

    .line 53
    sput-wide v2, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdStartedAt:J

    .line 54
    sput v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdRepeatCount:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a11yConnected(Landroid/content/Context;)V
    .locals 7

    .line 339
    new-instance v0, Lcom/jmgo/setting/recovery/FineVolumeBridge$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/FineVolumeBridge$$ExternalSyntheticLambda0;-><init>()V

    .line 346
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 347
    :cond_0
    sget-object v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->MAIN:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 348
    :goto_0
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 349
    :try_start_0
    sput-object p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->overlayContext:Landroid/content/Context;

    .line 350
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->owner:Landroid/content/Context;

    .line 351
    const/4 v1, 0x1

    sput-boolean v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->serviceReady:Z

    .line 352
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->registerVolumeDiagnostic(Landroid/content/Context;)V

    .line 353
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->serviceAttached(Landroid/content/Context;)V

    .line 354
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->beforeFineCreate()V

    .line 355
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->probe(Landroid/content/Context;)Z

    move-result v1

    .line 356
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fineCreationFailed()V

    .line 357
    const-string v2, "JMGO_FINE_VOLUME"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "A11Y_CONNECTED dspCapable="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " pref="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 358
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "enabled"

    const/4 v6, 0x0

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 357
    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    if-eqz v1, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "enabled"

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->prepare(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 360
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "enabled"

    invoke-interface {p0, v1, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 361
    :cond_1
    monitor-exit v0

    .line 362
    return-void

    .line 361
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static a11yDestroyed(Landroid/content/Context;)V
    .locals 3

    .line 364
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 365
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->serviceDetached()V

    .line 366
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    .line 367
    const/4 v2, 0x0

    sput-object v2, Lcom/jmgo/setting/recovery/FineVolumeBridge;->overlayContext:Landroid/content/Context;

    .line 368
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->unregisterVolumeDiagnostic(Landroid/content/Context;)V

    .line 369
    sput-boolean v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->serviceReady:Z

    .line 370
    monitor-exit v0

    .line 371
    return-void

    .line 370
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method static synthetic access$000()V
    .locals 0

    .line 30
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->checkSafeOutput()V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/Object;
    .locals 1

    .line 30
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1000()J
    .locals 2

    .line 30
    sget-wide v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdStartedAt:J

    return-wide v0
.end method

.method static synthetic access$1100()I
    .locals 1

    .line 30
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdRepeatCount:I

    return v0
.end method

.method static synthetic access$1108()I
    .locals 2

    .line 30
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdRepeatCount:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdRepeatCount:I

    return v0
.end method

.method static synthetic access$1200()V
    .locals 0

    .line 30
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->cancelHold()V

    return-void
.end method

.method static synthetic access$1300()Landroid/media/AudioManager;
    .locals 1

    .line 30
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    return-object v0
.end method

.method static synthetic access$1400(Landroid/media/AudioManager;)Z
    .locals 0

    .line 30
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->speakerOnly(Landroid/media/AudioManager;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1500(Z)V
    .locals 0

    .line 30
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    return-void
.end method

.method static synthetic access$1602(J)J
    .locals 0

    .line 30
    sput-wide p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->lastKeyEventAt:J

    return-wide p0
.end method

.method static synthetic access$1700(I)Z
    .locals 0

    .line 30
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->apply(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1800()V
    .locals 0

    .line 30
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->armReconcile()V

    return-void
.end method

.method static synthetic access$1900()Ljava/lang/Runnable;
    .locals 1

    .line 30
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdRepeat:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$200()Z
    .locals 1

    .line 30
    sget-boolean v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->active:Z

    return v0
.end method

.method static synthetic access$2000()Landroid/os/Handler;
    .locals 1

    .line 30
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$300()I
    .locals 1

    .line 30
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->expectedNative:I

    return v0
.end method

.method static synthetic access$400()I
    .locals 1

    .line 30
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    return v0
.end method

.method static synthetic access$500()Landroid/media/audiofx/DynamicsProcessing;
    .locals 1

    .line 30
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    return-object v0
.end method

.method static synthetic access$600(II)V
    .locals 0

    .line 30
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->onNativeVolumeChange(II)V

    return-void
.end method

.method static synthetic access$700()I
    .locals 1

    .line 30
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->heldCode:I

    return v0
.end method

.method static synthetic access$800()I
    .locals 1

    .line 30
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->consumedKey:I

    return v0
.end method

.method static synthetic access$900()I
    .locals 1

    .line 30
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdEpoch:I

    return v0
.end method

.method private static apply(I)Z
    .locals 8

    .line 480
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 481
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    .line 482
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->nativeFor(I)I

    move-result v3

    .line 483
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->gainDb(I)F

    move-result v4

    .line 485
    const-string v5, "JMGO_FINE_VOLUME"

    if-le v3, v0, :cond_1

    .line 487
    :try_start_0
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    invoke-virtual {v0, v4}, Landroid/media/audiofx/DynamicsProcessing;->setInputGainAllChannelsTo(F)V

    .line 488
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    invoke-virtual {v0, v2, v3, v1}, Landroid/media/AudioManager;->setStreamVolume(III)V

    goto :goto_0

    .line 511
    :catchall_0
    move-exception p0

    goto/16 :goto_2

    .line 489
    :cond_1
    if-ge v3, v0, :cond_2

    .line 490
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    invoke-virtual {v0, v2, v3, v1}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 491
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    invoke-virtual {v0, v4}, Landroid/media/audiofx/DynamicsProcessing;->setInputGainAllChannelsTo(F)V

    goto :goto_0

    .line 493
    :cond_2
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    invoke-virtual {v0, v4}, Landroid/media/audiofx/DynamicsProcessing;->setInputGainAllChannelsTo(F)V

    .line 495
    :goto_0
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    .line 496
    sget-object v2, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    invoke-virtual {v2, v1}, Landroid/media/audiofx/DynamicsProcessing;->getInputGainByChannelIndex(I)F

    move-result v2

    .line 497
    sub-float v6, v2, v4

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v7, 0x3e4ccccd    # 0.2f

    cmpl-float v6, v6, v7

    if-lez v6, :cond_3

    .line 498
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "FINE_DSP_GAIN_READBACK_FAIL gain="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " vs="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    return v1

    .line 501
    :cond_3
    sput p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    .line 502
    sput v3, Lcom/jmgo/setting/recovery/FineVolumeBridge;->expectedNative:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 503
    const-string p0, " target="

    if-eq v0, v3, :cond_4

    .line 504
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "FINE_NATIVE_PENDING_RECONCILE native="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "FINE_STEP fine="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v6, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " native="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " gainDb="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 509
    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->overlayContext:Landroid/content/Context;

    if-eqz p0, :cond_5

    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->overlayContext:Landroid/content/Context;

    goto :goto_1

    :cond_5
    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->owner:Landroid/content/Context;

    :goto_1
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->show(Landroid/content/Context;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 510
    const/4 p0, 0x1

    return p0

    .line 512
    :goto_2
    const-string v0, "FINE_APPLY_ERROR"

    invoke-static {v5, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 513
    return v1

    .line 480
    :cond_6
    :goto_3
    return v1
.end method

.method private static armReconcile()V
    .locals 5

    .line 523
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->reconcileEpoch:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->reconcileEpoch:I

    .line 524
    const-wide/16 v2, 0x78

    const/4 v4, 0x0

    invoke-static {v0, v2, v3, v4}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->scheduleReconcile(IJZ)V

    .line 525
    const-wide/16 v2, 0x17c

    invoke-static {v0, v2, v3, v1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->scheduleReconcile(IJZ)V

    .line 526
    return-void
.end method

.method public static attachAudioPage(Landroid/view/View;)V
    .locals 10

    .line 561
    const-string v0, "JMGO_FINE_VOLUME"

    if-eqz p0, :cond_1

    instance-of v1, p0, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->supported()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 562
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 564
    :try_start_0
    const-string v2, "com.jmgo.setting.widget.ConfigItem"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 565
    const-string v3, "kotlin.jvm.functions.Function2"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 566
    const-string v4, "kotlin.Unit"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "INSTANCE"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 567
    const-class v6, Landroid/content/Context;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    .line 568
    const-string v7, "fine_volume_toggle"

    invoke-virtual {v6, v7}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 569
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v7

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v8

    new-instance v9, Lcom/jmgo/setting/recovery/FineVolumeBridge$$ExternalSyntheticLambda2;

    invoke-direct {v9, v1, v6, v4}, Lcom/jmgo/setting/recovery/FineVolumeBridge$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;Landroid/view/View;Ljava/lang/Object;)V

    invoke-static {v7, v8, v9}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v4

    .line 588
    const-string v7, "buildToggle"

    const-class v8, Ljava/lang/String;

    const-class v9, Ljava/lang/String;

    filled-new-array {v8, v9, v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v7, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const-string v7, "toggle"

    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s143:Ljava/lang/String;

    filled-new-array {v7, v8, v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 589
    invoke-virtual {v3, v6, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 590
    const-string v3, "com.jmgo.setting.utils.ViewExtKt"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "addConfigItem"

    const-class v7, Landroid/widget/LinearLayout;

    filled-new-array {v7, v2}, [Ljava/lang/Class;

    move-result-object v2

    .line 591
    invoke-virtual {v3, v4, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    filled-new-array {p0, v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 592
    invoke-virtual {v2, v5, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 593
    const-string p0, "com.jmgo.setting.widget.ConfigItemKt"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v2, "showPopString"

    const-class v3, Landroid/view/View;

    const-class v4, Ljava/lang/String;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    .line 594
    invoke-virtual {p0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s144:Ljava/lang/String;

    filled-new-array {v6, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 595
    invoke-virtual {p0, v5, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 596
    :try_start_1
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v2, "setChecked"

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 597
    invoke-static {v1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->isUserEnabled(Landroid/content/Context;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 598
    :catchall_0
    move-exception p0

    :try_start_2
    const-string v1, "TOGGLE_INITIAL_STATE_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    nop

    .line 599
    const-string p0, "FINE_NATIVE_TOGGLE_ADDED"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 600
    goto :goto_1

    :catchall_1
    move-exception p0

    const-string v1, "FINE_TOGGLE_ATTACH_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 601
    :goto_1
    return-void

    .line 561
    :cond_1
    :goto_2
    return-void
.end method

.method private static audio(Landroid/content/Context;)Landroid/media/AudioManager;
    .locals 1

    .line 71
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    return-object p0
.end method

.method private static beginHold(I)V
    .locals 4

    .line 380
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->cancelHold()V

    .line 381
    sput p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->heldCode:I

    .line 382
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdStartedAt:J

    .line 383
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdEpoch:I

    .line 384
    new-instance v1, Lcom/jmgo/setting/recovery/FineVolumeBridge$3;

    invoke-direct {v1, p0, v0}, Lcom/jmgo/setting/recovery/FineVolumeBridge$3;-><init>(II)V

    sput-object v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdRepeat:Ljava/lang/Runnable;

    .line 413
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdRepeat:Ljava/lang/Runnable;

    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 414
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HOLD_ARMED code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "JMGO_FINE_VOLUME"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    return-void
.end method

.method private static cancelHold()V
    .locals 2

    .line 373
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdEpoch:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdEpoch:I

    .line 374
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdRepeat:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdRepeat:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 375
    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdRepeat:Ljava/lang/Runnable;

    .line 376
    const/4 v0, -0x1

    sput v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->heldCode:I

    .line 377
    const/4 v0, 0x0

    sput v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->holdRepeatCount:I

    .line 378
    return-void
.end method

.method private static checkSafeOutput()V
    .locals 3

    .line 205
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 206
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->active:Z

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->speakerOnly(Landroid/media/AudioManager;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 207
    const-string v1, "JMGO_FINE_VOLUME"

    const-string v2, "FINE_DEVICE_ROUTE_CHANGED_STOP"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    const/4 v1, 0x1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    .line 210
    :cond_0
    monitor-exit v0

    .line 211
    return-void

    .line 210
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static isUserEnabled(Landroid/content/Context;)Z
    .locals 1

    .line 603
    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    :try_start_0
    sget-boolean v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->active:Z

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method static synthetic lambda$a11yConnected$0()V
    .locals 5

    .line 341
    const-string v0, "JMGO_FINE_VOLUME"

    :try_start_0
    const-string v1, "com.jmgo.userevent.JGUserEventMessager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getInstance"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    .line 342
    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 343
    const-string v1, "OEM_EVENT_REPORTER_MAIN_INITIALIZED"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 344
    goto :goto_0

    :catchall_0
    move-exception v1

    const-string v2, "OEM_EVENT_REPORTER_PREFLIGHT_FAILED"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 345
    :goto_0
    return-void
.end method

.method static synthetic lambda$attachAudioPage$2(Landroid/content/Context;Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 571
    const-string v0, "invoke"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 572
    if-eqz p5, :cond_0

    array-length p3, p5

    if-le p3, v1, :cond_0

    sget-object p3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aget-object p4, p5, v1

    .line 573
    invoke-virtual {p3, p4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    .line 574
    :goto_0
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->setUserEnabled(Landroid/content/Context;Z)Z

    move-result p3

    .line 575
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->isUserEnabled(Landroid/content/Context;)Z

    move-result p4

    .line 576
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p5

    const-string v0, "setChecked"

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p5, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p5

    .line 577
    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    filled-new-array {p4}, [Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p5, p1, p4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 578
    goto :goto_1

    :catchall_0
    move-exception p1

    const-string p4, "JMGO_FINE_VOLUME"

    const-string p5, "TOGGLE_READBACK_UI_FAILED"

    invoke-static {p4, p5, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 579
    :goto_1
    if-nez p3, :cond_1

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s145:Ljava/lang/String;

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 581
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 582
    :cond_1
    return-object p2

    .line 584
    :cond_2
    const-string p0, "hashCode"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {p3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 585
    :cond_3
    const-string p0, "equals"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    if-eqz p5, :cond_4

    array-length p0, p5

    if-lez p0, :cond_4

    aget-object p0, p5, v2

    if-ne p3, p0, :cond_4

    goto :goto_2

    :cond_4
    move v1, v2

    :goto_2
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 586
    :cond_5
    const-string p0, "JMGO fine volume switch"

    return-object p0
.end method

.method static synthetic lambda$scheduleReconcile$1(IZ)V
    .locals 7

    .line 530
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 531
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->active:Z

    if-eqz v1, :cond_7

    sget v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->reconcileEpoch:I

    if-eq p0, v1, :cond_0

    goto/16 :goto_2

    .line 532
    :cond_0
    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->speakerOnly(Landroid/media/AudioManager;)Z

    move-result p0

    const/4 v1, 0x1

    if-eqz p0, :cond_6

    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz p0, :cond_6

    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing;->hasControl()Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_1

    .line 536
    :cond_1
    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result p0

    .line 537
    sget v3, Lcom/jmgo/setting/recovery/FineVolumeBridge;->expectedNative:I

    const/4 v4, 0x0

    if-ne p0, v3, :cond_2

    .line 538
    sput v4, Lcom/jmgo/setting/recovery/FineVolumeBridge;->reconcileFailures:I

    .line 539
    monitor-exit v0

    return-void

    .line 541
    :cond_2
    const-string v3, "JMGO_FINE_VOLUME"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "OEM_PARALLEL_VOLUME_SETTLED native="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v5, " expected="

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget v5, Lcom/jmgo/setting/recovery/FineVolumeBridge;->expectedNative:I

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v5, " final="

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 543
    sget p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->apply(I)Z

    move-result p0

    if-nez p0, :cond_3

    .line 544
    invoke-static {v1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    monitor-exit v0

    return-void

    .line 546
    :cond_3
    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    invoke-virtual {p0, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result p0

    .line 547
    sget v2, Lcom/jmgo/setting/recovery/FineVolumeBridge;->expectedNative:I

    if-eq p0, v2, :cond_4

    .line 548
    sget p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->reconcileFailures:I

    add-int/2addr p0, v1

    sput p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->reconcileFailures:I

    goto :goto_0

    .line 550
    :cond_4
    sput v4, Lcom/jmgo/setting/recovery/FineVolumeBridge;->reconcileFailures:I

    .line 552
    :goto_0
    if-eqz p1, :cond_5

    sget p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->reconcileFailures:I

    if-lez p0, :cond_5

    .line 553
    const-string p0, "JMGO_FINE_VOLUME"

    const-string p1, "FINE_OEM_VOLUME_CONFLICT_FAIL_CLOSED"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    invoke-static {v1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    .line 556
    :cond_5
    monitor-exit v0

    .line 557
    return-void

    .line 533
    :cond_6
    :goto_1
    const-string p0, "JMGO_FINE_VOLUME"

    const-string p1, "FINE_RECONCILE_ROUTE_DSP_LOST"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    invoke-static {v1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    monitor-exit v0

    return-void

    .line 531
    :cond_7
    :goto_2
    monitor-exit v0

    return-void

    .line 556
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static onClick(Landroid/content/Context;Landroid/view/View;)V
    .locals 3

    .line 632
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 633
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->active:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 634
    invoke-static {v2}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    .line 635
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s146:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->show(Landroid/view/View;Ljava/lang/String;)V

    .line 636
    monitor-exit v0

    return-void

    .line 638
    :cond_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->serviceReady:Z

    if-nez v1, :cond_1

    .line 639
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s147:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->show(Landroid/view/View;Ljava/lang/String;)V

    .line 640
    monitor-exit v0

    return-void

    .line 642
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->prepare(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 643
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s148:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->show(Landroid/view/View;Ljava/lang/String;)V

    .line 644
    monitor-exit v0

    return-void

    .line 646
    :cond_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "enabled"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    if-nez p0, :cond_3

    .line 647
    invoke-static {v2}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    .line 648
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s149:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->show(Landroid/view/View;Ljava/lang/String;)V

    .line 649
    monitor-exit v0

    return-void

    .line 651
    :cond_3
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s150:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->show(Landroid/view/View;Ljava/lang/String;)V

    .line 652
    monitor-exit v0

    .line 653
    return-void

    .line 652
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static onKeyEvent(Landroid/content/Context;Landroid/view/KeyEvent;)Z
    .locals 8

    .line 417
    const/4 p0, 0x0

    if-nez p1, :cond_0

    return p0

    .line 418
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 419
    const/16 v1, 0x18

    const/4 v2, -0x1

    if-eq v0, v1, :cond_3

    const/16 v3, 0x19

    if-eq v0, v3, :cond_3

    .line 420
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_2

    .line 421
    sget-object p1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->LOCK:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->heldCode:I

    if-eq v0, v2, :cond_1

    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->cancelHold()V

    :cond_1
    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 423
    :cond_2
    :goto_0
    return p0

    .line 425
    :cond_3
    sget-object v3, Lcom/jmgo/setting/recovery/FineVolumeBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    .line 426
    :try_start_1
    const-string v4, "JMGO_FINE_VOLUME"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "VOLUME_KEY_OBSERVED code="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " action="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 427
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " repeat="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " fineActive="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-boolean v6, Lcom/jmgo/setting/recovery/FineVolumeBridge;->active:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 426
    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    sget-boolean v4, Lcom/jmgo/setting/recovery/FineVolumeBridge;->active:Z

    if-nez v4, :cond_4

    monitor-exit v3

    return p0

    .line 430
    :cond_4
    sget-object v4, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    invoke-static {v4}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->speakerOnly(Landroid/media/AudioManager;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_e

    sget-object v4, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz v4, :cond_e

    sget-object v4, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    invoke-virtual {v4}, Landroid/media/audiofx/DynamicsProcessing;->hasControl()Z

    move-result v4

    if-eqz v4, :cond_e

    sget-object v4, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    invoke-virtual {v4}, Landroid/media/audiofx/DynamicsProcessing;->getEnabled()Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_2

    .line 435
    :cond_5
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v4

    if-ne v4, v5, :cond_7

    .line 436
    sget p1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->consumedKey:I

    if-ne p1, v0, :cond_6

    .line 437
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    sput-wide p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->lastKeyEventAt:J

    .line 438
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->cancelHold()V

    .line 439
    sput v2, Lcom/jmgo/setting/recovery/FineVolumeBridge;->consumedKey:I

    monitor-exit v3

    return v5

    .line 441
    :cond_6
    monitor-exit v3

    return p0

    .line 443
    :cond_7
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_8

    monitor-exit v3

    return p0

    .line 444
    :cond_8
    sget p1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->consumedKey:I

    if-ne p1, v0, :cond_9

    sget p1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->heldCode:I

    if-ne p1, v0, :cond_9

    .line 447
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    sput-wide p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->lastKeyEventAt:J

    .line 448
    monitor-exit v3

    return v5

    .line 450
    :cond_9
    sget p1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->heldCode:I

    if-eq p1, v2, :cond_a

    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->cancelHold()V

    .line 451
    :cond_a
    sput v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->consumedKey:I

    .line 452
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sput-wide v6, Lcom/jmgo/setting/recovery/FineVolumeBridge;->lastKeyEventAt:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 454
    :try_start_2
    sget-object p1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    const/4 v2, 0x3

    invoke-virtual {p1, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result p1

    .line 459
    sget v2, Lcom/jmgo/setting/recovery/FineVolumeBridge;->expectedNative:I

    if-eq p1, v2, :cond_b

    .line 460
    const-string v2, "JMGO_FINE_VOLUME"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "OEM_PARALLEL_VOLUME native="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, " expected="

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget v4, Lcom/jmgo/setting/recovery/FineVolumeBridge;->expectedNative:I

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, " virtual="

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget v4, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    :cond_b
    if-ne v0, v1, :cond_c

    .line 463
    sget p1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    invoke-static {p1}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->plus(I)I

    move-result p1

    goto :goto_1

    :cond_c
    sget p1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    invoke-static {p1}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->minus(I)I

    move-result p1

    .line 464
    :goto_1
    invoke-static {p1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->apply(I)Z

    move-result p1

    if-nez p1, :cond_d

    .line 465
    const-string p1, "JMGO_FINE_VOLUME"

    const-string v0, "FINE_APPLY_FAILED_STOP"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    invoke-static {v5}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 467
    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    return v5

    .line 469
    :cond_d
    :try_start_4
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->armReconcile()V

    .line 470
    invoke-static {v0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->beginHold(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 471
    :try_start_5
    monitor-exit v3

    return v5

    .line 472
    :catchall_1
    move-exception p1

    .line 473
    const-string v0, "JMGO_FINE_VOLUME"

    const-string v1, "FINE_KEY_FAILED_STOP"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 474
    invoke-static {v5}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    .line 475
    monitor-exit v3

    return p0

    .line 431
    :cond_e
    :goto_2
    const-string p1, "JMGO_FINE_VOLUME"

    const-string v0, "FINE_ROUTE_OR_DSP_LOST_FALLBACK"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    invoke-static {v5}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    .line 433
    monitor-exit v3

    return p0

    .line 477
    :catchall_2
    move-exception p0

    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p0
.end method

.method private static onNativeVolumeChange(II)V
    .locals 9

    .line 293
    sget-boolean v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->active:Z

    if-nez v0, :cond_0

    return-void

    .line 294
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->speakerOnly(Landroid/media/AudioManager;)Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "JMGO_FINE_VOLUME"

    if-eqz v0, :cond_8

    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz v0, :cond_8

    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    invoke-virtual {v0}, Landroid/media/audiofx/DynamicsProcessing;->hasControl()Z

    move-result v0

    if-eqz v0, :cond_8

    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    invoke-virtual {v0}, Landroid/media/audiofx/DynamicsProcessing;->getEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_1

    .line 298
    :cond_1
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->expectedNative:I

    if-ne p1, v0, :cond_2

    return-void

    .line 299
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sget-wide v5, Lcom/jmgo/setting/recovery/FineVolumeBridge;->lastKeyEventAt:J

    sub-long/2addr v3, v5

    .line 300
    sget-wide v5, Lcom/jmgo/setting/recovery/FineVolumeBridge;->lastKeyEventAt:J

    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    const-string v5, " new="

    if-eqz v0, :cond_3

    cmp-long v0, v3, v7

    if-ltz v0, :cond_3

    const-wide/16 v6, 0x352

    cmp-long v0, v3, v6

    if-gez v0, :cond_3

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FEEDBACK_OEM_AFTER_KEY old="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " expected="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget p1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->expectedNative:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " keyAgeMs="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    return-void

    .line 307
    :cond_3
    sub-int v0, p1, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v3, 0x4

    if-eq v0, v3, :cond_4

    .line 308
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FEEDBACK_EXTERNAL_JUMP_STOP old="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    invoke-static {v1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    return-void

    .line 312
    :cond_4
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    .line 313
    sget v3, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    if-le p1, p0, :cond_5

    invoke-static {v3}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->plus(I)I

    move-result v3

    goto :goto_0

    :cond_5
    invoke-static {v3}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->minus(I)I

    move-result v3

    .line 314
    :goto_0
    if-ne v3, v0, :cond_6

    .line 315
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "FEEDBACK_AT_BOUNDARY native="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    return-void

    .line 318
    :cond_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "FEEDBACK_STEP_BEGIN old="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " observed="

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " virtual="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " next="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    invoke-static {v3}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->apply(I)Z

    move-result p0

    if-nez p0, :cond_7

    .line 321
    const-string p0, "FEEDBACK_APPLY_FAILED_STOP"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    invoke-static {v1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    return-void

    .line 324
    :cond_7
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->armReconcile()V

    .line 325
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "FEEDBACK_STEP_DONE virtual="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget p1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " native="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    .line 326
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " gainDb="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    .line 327
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/media/audiofx/DynamicsProcessing;->getInputGainByChannelIndex(I)F

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 325
    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    return-void

    .line 295
    :cond_8
    :goto_1
    const-string p0, "FEEDBACK_UNSAFE_ROUTE_OR_DSP_STOP"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    invoke-static {v1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    return-void
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 68
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_fine_volume_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static prepare(Landroid/content/Context;)Z
    .locals 9

    .line 132
    const-string v0, "JMGO_FINE_VOLUME"

    sget-boolean v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->active:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    .line 133
    :cond_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->serviceReady:Z

    const/4 v3, 0x0

    if-nez v1, :cond_1

    return v3

    .line 134
    :cond_1
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->beforeFineCreate()V

    .line 135
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->probe(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fineCreationFailed()V

    return v3

    .line 136
    :cond_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio(Landroid/content/Context;)Landroid/media/AudioManager;

    move-result-object v1

    .line 137
    nop

    .line 139
    const/4 v4, 0x0

    :try_start_0
    new-instance v5, Landroid/media/audiofx/DynamicsProcessing;

    invoke-direct {v5, v3}, Landroid/media/audiofx/DynamicsProcessing;-><init>(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 140
    :try_start_1
    invoke-virtual {v5}, Landroid/media/audiofx/DynamicsProcessing;->getEnabled()Z

    move-result v4

    if-nez v4, :cond_9

    invoke-virtual {v5}, Landroid/media/audiofx/DynamicsProcessing;->hasControl()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-virtual {v5}, Landroid/media/audiofx/DynamicsProcessing;->getChannelCount()I

    move-result v4

    const/4 v6, 0x2

    if-eq v4, v6, :cond_3

    goto/16 :goto_3

    .line 146
    :cond_3
    const/4 v4, 0x3

    invoke-virtual {v1, v4}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v4

    .line 147
    if-ltz v4, :cond_8

    const/16 v6, 0x64

    if-le v4, v6, :cond_4

    goto/16 :goto_2

    .line 150
    :cond_4
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/media/audiofx/DynamicsProcessing;->setInputGainAllChannelsTo(F)V

    .line 151
    invoke-virtual {v5, v2}, Landroid/media/audiofx/DynamicsProcessing;->setEnabled(Z)I

    .line 152
    invoke-virtual {v5}, Landroid/media/audiofx/DynamicsProcessing;->getEnabled()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-virtual {v5}, Landroid/media/audiofx/DynamicsProcessing;->hasControl()Z

    move-result v6

    if-nez v6, :cond_5

    goto/16 :goto_1

    .line 155
    :cond_5
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    sput-object v6, Lcom/jmgo/setting/recovery/FineVolumeBridge;->owner:Landroid/content/Context;

    .line 156
    sput-object v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    .line 157
    sput-object v5, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    .line 158
    invoke-static {v4}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->fromNative(I)I

    move-result v1

    sput v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    .line 159
    sput v4, Lcom/jmgo/setting/recovery/FineVolumeBridge;->expectedNative:I

    .line 160
    const/4 v1, -0x1

    sput v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->consumedKey:I

    .line 161
    sget v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->reconcileEpoch:I

    add-int/2addr v1, v2

    sput v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->reconcileEpoch:I

    .line 162
    sput v3, Lcom/jmgo/setting/recovery/FineVolumeBridge;->reconcileFailures:I

    .line 163
    sput-boolean v2, Lcom/jmgo/setting/recovery/FineVolumeBridge;->active:Z

    .line 164
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->watchOutputChanges()V

    .line 165
    invoke-static {p0, v5}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fineCreated(Landroid/content/Context;Landroid/media/audiofx/DynamicsProcessing;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 167
    :try_start_2
    invoke-virtual {v5}, Landroid/media/audiofx/DynamicsProcessing;->getConfig()Landroid/media/audiofx/DynamicsProcessing$Config;

    move-result-object p0

    .line 168
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "DSP_EQ_CONFIG pre="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Config;->isPreEqInUse()Z

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " bands="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 169
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Config;->getPreEqBandCount()I

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " post="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 170
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Config;->isPostEqInUse()Z

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " postBands="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 171
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Config;->getPostEqBandCount()I

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 168
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Config;->isPreEqInUse()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 173
    invoke-virtual {v5, v3}, Landroid/media/audiofx/DynamicsProcessing;->getPreEqByChannelIndex(I)Landroid/media/audiofx/DynamicsProcessing$Eq;

    move-result-object v1

    .line 174
    move v6, v3

    :goto_0
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Config;->getPreEqBandCount()I

    move-result v7

    if-ge v6, v7, :cond_6

    .line 175
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "DSP_EQ_BAND "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " cutoff="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 176
    invoke-virtual {v1, v6}, Landroid/media/audiofx/DynamicsProcessing$Eq;->getBand(I)Landroid/media/audiofx/DynamicsProcessing$EqBand;

    move-result-object v8

    invoke-virtual {v8}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->getCutoffFrequency()F

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " gain="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 177
    invoke-virtual {v1, v6}, Landroid/media/audiofx/DynamicsProcessing$Eq;->getBand(I)Landroid/media/audiofx/DynamicsProcessing$EqBand;

    move-result-object v8

    invoke-virtual {v8}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->getGain()F

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 175
    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 174
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 179
    :catchall_0
    move-exception p0

    :try_start_3
    const-string v1, "DSP_EQ_PROBE_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_6
    nop

    .line 180
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FINE_ACTIVE native="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " fine="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    return v2

    .line 153
    :cond_7
    :goto_1
    invoke-virtual {v5}, Landroid/media/audiofx/DynamicsProcessing;->release()V

    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fineCreationFailed()V

    return v3

    .line 148
    :cond_8
    :goto_2
    invoke-virtual {v5}, Landroid/media/audiofx/DynamicsProcessing;->release()V

    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fineCreationFailed()V

    return v3

    .line 141
    :cond_9
    :goto_3
    const-string p0, "DSP_CONTROL_UNAVAILABLE"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    invoke-virtual {v5}, Landroid/media/audiofx/DynamicsProcessing;->release()V

    .line 143
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fineCreationFailed()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 144
    return v3

    .line 182
    :catchall_1
    move-exception p0

    move-object v4, v5

    goto :goto_4

    :catchall_2
    move-exception p0

    .line 183
    :goto_4
    const-string v1, "FINE_ENABLE_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 184
    if-eqz v4, :cond_a

    .line 185
    :try_start_4
    invoke-virtual {v4, v3}, Landroid/media/audiofx/DynamicsProcessing;->setEnabled(Z)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception p0

    .line 186
    :goto_5
    :try_start_5
    invoke-virtual {v4}, Landroid/media/audiofx/DynamicsProcessing;->release()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception p0

    .line 188
    :cond_a
    :goto_6
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fineCreationFailed()V

    .line 189
    return v3
.end method

.method private static probe(Landroid/content/Context;)Z
    .locals 7

    .line 102
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->supported()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 103
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio(Landroid/content/Context;)Landroid/media/AudioManager;

    move-result-object p0

    .line 104
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->speakerOnly(Landroid/media/AudioManager;)Z

    move-result p0

    const-string v0, "JMGO_FINE_VOLUME"

    if-nez p0, :cond_1

    .line 105
    const-string p0, "PROBE_UNSUPPORTED_AUDIO_ROUTE"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    return v1

    .line 108
    :cond_1
    nop

    .line 110
    const/4 p0, 0x0

    :try_start_0
    new-instance v2, Landroid/media/audiofx/DynamicsProcessing;

    invoke-direct {v2, v1}, Landroid/media/audiofx/DynamicsProcessing;-><init>(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 111
    :try_start_1
    invoke-virtual {v2}, Landroid/media/audiofx/DynamicsProcessing;->getEnabled()Z

    move-result p0

    if-nez p0, :cond_4

    invoke-virtual {v2}, Landroid/media/audiofx/DynamicsProcessing;->hasControl()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {v2}, Landroid/media/audiofx/DynamicsProcessing;->getChannelCount()I

    move-result p0

    const/4 v3, 0x2

    if-eq p0, v3, :cond_2

    goto :goto_2

    .line 116
    :cond_2
    invoke-virtual {v2, v1}, Landroid/media/audiofx/DynamicsProcessing;->getInputGainByChannelIndex(I)F

    move-result p0

    .line 117
    const/high16 v3, -0x40000000    # -2.0f

    invoke-virtual {v2, v3}, Landroid/media/audiofx/DynamicsProcessing;->setInputGainAllChannelsTo(F)V

    .line 118
    invoke-virtual {v2, v1}, Landroid/media/audiofx/DynamicsProcessing;->getInputGainByChannelIndex(I)F

    move-result v3

    .line 119
    invoke-virtual {v2, p0}, Landroid/media/audiofx/DynamicsProcessing;->setInputGainAllChannelsTo(F)V

    .line 120
    const/high16 p0, 0x40000000    # 2.0f

    add-float/2addr p0, v3

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const v4, 0x3dcccccd    # 0.1f

    cmpg-float p0, p0, v4

    if-gez p0, :cond_3

    const/4 p0, 0x1

    goto :goto_0

    :cond_3
    move p0, v1

    .line 121
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "APP_UID_DSP_PROBE result="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " gain="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " uid="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 122
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 121
    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 123
    nop

    .line 128
    :try_start_2
    invoke-virtual {v2}, Landroid/media/audiofx/DynamicsProcessing;->release()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 123
    :goto_1
    return p0

    .line 112
    :cond_4
    :goto_2
    :try_start_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PROBE_NO_EXCLUSIVE_CONTROL enabled="

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v2}, Landroid/media/audiofx/DynamicsProcessing;->getEnabled()Z

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, " control="

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 113
    invoke-virtual {v2}, Landroid/media/audiofx/DynamicsProcessing;->hasControl()Z

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, " channels="

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v2}, Landroid/media/audiofx/DynamicsProcessing;->getChannelCount()I

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 112
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 114
    nop

    .line 128
    :try_start_4
    invoke-virtual {v2}, Landroid/media/audiofx/DynamicsProcessing;->release()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p0

    .line 114
    :goto_3
    return v1

    .line 124
    :catchall_2
    move-exception p0

    goto :goto_4

    :catchall_3
    move-exception v2

    move-object v6, v2

    move-object v2, p0

    move-object p0, v6

    .line 125
    :goto_4
    :try_start_5
    const-string v3, "APP_UID_DSP_PROBE_FAILED"

    invoke-static {v0, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 126
    nop

    .line 128
    if-eqz v2, :cond_5

    :try_start_6
    invoke-virtual {v2}, Landroid/media/audiofx/DynamicsProcessing;->release()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception p0

    .line 126
    :cond_5
    :goto_5
    return v1

    .line 128
    :catchall_5
    move-exception p0

    if-eqz v2, :cond_6

    :try_start_7
    invoke-virtual {v2}, Landroid/media/audiofx/DynamicsProcessing;->release()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    goto :goto_6

    :catchall_6
    move-exception v0

    .line 129
    :cond_6
    :goto_6
    throw p0
.end method

.method private static registerVolumeDiagnostic(Landroid/content/Context;)V
    .locals 4

    .line 257
    const-string v0, "JMGO_FINE_VOLUME"

    sget-object v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->volumeBroadcastObserver:Landroid/content/BroadcastReceiver;

    if-eqz v1, :cond_0

    return-void

    .line 258
    :cond_0
    new-instance v1, Lcom/jmgo/setting/recovery/FineVolumeBridge$2;

    invoke-direct {v1}, Lcom/jmgo/setting/recovery/FineVolumeBridge$2;-><init>()V

    .line 276
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.media.VOLUME_CHANGED_ACTION"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 278
    sput-object v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->volumeBroadcastObserver:Landroid/content/BroadcastReceiver;

    .line 279
    const-string p0, "VOLUME_BROADCAST_DIAGNOSTIC_READY"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 282
    goto :goto_0

    .line 280
    :catchall_0
    move-exception p0

    .line 281
    const-string v1, "VOLUME_BROADCAST_DIAGNOSTIC_UNAVAILABLE"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 283
    :goto_0
    return-void
.end method

.method public static resetToDefault(Landroid/content/Context;)Z
    .locals 3

    .line 251
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 252
    const/4 v1, 0x1

    :try_start_0
    invoke-static {v1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    .line 253
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "enabled"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 254
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static scheduleReconcile(IJZ)V
    .locals 2

    .line 529
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/FineVolumeBridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p3}, Lcom/jmgo/setting/recovery/FineVolumeBridge$$ExternalSyntheticLambda1;-><init>(IZ)V

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 558
    return-void
.end method

.method public static setUserEnabled(Landroid/content/Context;Z)Z
    .locals 4

    .line 606
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 607
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->active:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p1, v1, :cond_1

    .line 608
    if-nez p1, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "enabled"

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 609
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "enabled"

    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 610
    :cond_0
    monitor-exit v0

    return v3

    .line 612
    :cond_1
    if-nez p1, :cond_2

    .line 613
    invoke-static {v3}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    .line 614
    monitor-exit v0

    return v3

    .line 616
    :cond_2
    sget-boolean p1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->serviceReady:Z

    if-eqz p1, :cond_5

    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->prepare(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    .line 617
    :cond_3
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "enabled"

    invoke-interface {p0, p1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    if-nez p0, :cond_4

    .line 618
    invoke-static {v3}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->stop(Z)V

    monitor-exit v0

    return v2

    .line 620
    :cond_4
    monitor-exit v0

    return v3

    .line 616
    :cond_5
    :goto_0
    monitor-exit v0

    return v2

    .line 621
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static show(Landroid/view/View;Ljava/lang/String;)V
    .locals 3

    .line 627
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setMTitleString"

    const-class v2, Ljava/lang/CharSequence;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 628
    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 629
    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "JMGO_FINE_VOLUME"

    const-string v0, "FINE_ROW_STATUS_FAILED"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 630
    :goto_0
    return-void
.end method

.method private static speakerOnly(Landroid/media/AudioManager;)Z
    .locals 7

    .line 74
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 77
    :cond_0
    invoke-virtual {p0}, Landroid/media/AudioManager;->isBluetoothA2dpOn()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {p0}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {p0}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_3

    .line 79
    :cond_1
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object p0

    .line 80
    nop

    .line 81
    array-length v2, p0

    move v3, v0

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_5

    aget-object v5, p0, v3

    .line 82
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v5

    .line 83
    if-ne v5, v1, :cond_2

    .line 84
    const/4 v4, 0x1

    goto :goto_1

    .line 85
    :cond_2
    const/16 v6, 0x9

    if-eq v5, v6, :cond_4

    const/16 v6, 0xa

    if-eq v5, v6, :cond_4

    const/16 v6, 0x1d

    if-eq v5, v6, :cond_4

    const/16 v6, 0x8

    if-eq v5, v6, :cond_4

    const/4 v6, 0x7

    if-eq v5, v6, :cond_4

    const/4 v6, 0x4

    if-eq v5, v6, :cond_4

    const/4 v6, 0x3

    if-eq v5, v6, :cond_4

    const/16 v6, 0xb

    if-eq v5, v6, :cond_4

    const/16 v6, 0x16

    if-ne v5, v6, :cond_3

    goto :goto_2

    .line 81
    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 94
    :cond_4
    :goto_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EXTERNAL_OUTPUT_PRESENT type="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "JMGO_FINE_VOLUME"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    return v0

    .line 98
    :cond_5
    return v4

    .line 78
    :cond_6
    :goto_3
    return v0
.end method

.method private static stop(Z)V
    .locals 5

    .line 218
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->cancelHold()V

    .line 219
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->hide()V

    .line 220
    sget-boolean v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->active:Z

    const-string v1, "JMGO_FINE_VOLUME"

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    if-eqz v0, :cond_1

    .line 222
    :try_start_0
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    invoke-static {v0}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->failSafeNative(I)I

    move-result v0

    .line 223
    sget-object v3, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v3

    .line 224
    if-le v3, v0, :cond_0

    .line 225
    sget-object v3, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    invoke-virtual {v3, v4, v0, v2}, Landroid/media/AudioManager;->setStreamVolume(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 226
    :cond_0
    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v3, "SAFE_LOWER_FAILED"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 228
    :cond_1
    :goto_0
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz v0, :cond_2

    .line 229
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fineReleasing(Landroid/media/audiofx/DynamicsProcessing;)V

    .line 230
    :try_start_1
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    invoke-virtual {v0, v2}, Landroid/media/audiofx/DynamicsProcessing;->setEnabled(Z)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    const-string v3, "DISABLE_DSP"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 231
    :goto_1
    :try_start_2
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    invoke-virtual {v0}, Landroid/media/audiofx/DynamicsProcessing;->release()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    const-string v3, "RELEASE_DSP"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 233
    :cond_2
    :goto_2
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    if-eqz v0, :cond_3

    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->deviceCallback:Landroid/media/AudioDeviceCallback;

    if-eqz v0, :cond_3

    .line 234
    :try_start_3
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    sget-object v3, Lcom/jmgo/setting/recovery/FineVolumeBridge;->deviceCallback:Landroid/media/AudioDeviceCallback;

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->unregisterAudioDeviceCallback(Landroid/media/AudioDeviceCallback;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    .line 235
    :cond_3
    :goto_3
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->deviceCallback:Landroid/media/AudioDeviceCallback;

    sput-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->dsp:Landroid/media/audiofx/DynamicsProcessing;

    sput-boolean v2, Lcom/jmgo/setting/recovery/FineVolumeBridge;->active:Z

    .line 236
    sget v3, Lcom/jmgo/setting/recovery/FineVolumeBridge;->reconcileEpoch:I

    add-int/lit8 v3, v3, 0x1

    sput v3, Lcom/jmgo/setting/recovery/FineVolumeBridge;->reconcileEpoch:I

    .line 237
    const/4 v3, -0x1

    sput v3, Lcom/jmgo/setting/recovery/FineVolumeBridge;->consumedKey:I

    sput v3, Lcom/jmgo/setting/recovery/FineVolumeBridge;->fine:I

    sput v3, Lcom/jmgo/setting/recovery/FineVolumeBridge;->expectedNative:I

    sput-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    .line 238
    if-eqz p0, :cond_4

    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->owner:Landroid/content/Context;

    if-eqz v0, :cond_4

    .line 239
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->owner:Landroid/content/Context;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "enabled"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 240
    :cond_4
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fineReleased()V

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FINE_DISABLED clearPref="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    return-void
.end method

.method private static supported()Z
    .locals 2

    .line 65
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    const-string v0, "KD11CN"

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static toggleShortcut(Landroid/content/Context;)Z
    .locals 1

    .line 624
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->isUserEnabled(Landroid/content/Context;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->setUserEnabled(Landroid/content/Context;Z)Z

    move-result p0

    return p0
.end method

.method private static unregisterVolumeDiagnostic(Landroid/content/Context;)V
    .locals 1

    .line 330
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->volumeBroadcastObserver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_0

    return-void

    .line 331
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->volumeBroadcastObserver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 332
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 333
    const/4 p0, 0x0

    sput-object p0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->volumeBroadcastObserver:Landroid/content/BroadcastReceiver;

    .line 334
    return-void
.end method

.method private static watchOutputChanges()V
    .locals 3

    .line 193
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->deviceCallback:Landroid/media/AudioDeviceCallback;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 194
    :cond_0
    new-instance v0, Lcom/jmgo/setting/recovery/FineVolumeBridge$1;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/FineVolumeBridge$1;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->deviceCallback:Landroid/media/AudioDeviceCallback;

    .line 202
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeBridge;->audio:Landroid/media/AudioManager;

    sget-object v1, Lcom/jmgo/setting/recovery/FineVolumeBridge;->deviceCallback:Landroid/media/AudioDeviceCallback;

    sget-object v2, Lcom/jmgo/setting/recovery/FineVolumeBridge;->MAIN:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V

    .line 203
    return-void

    .line 193
    :cond_1
    :goto_0
    return-void
.end method
