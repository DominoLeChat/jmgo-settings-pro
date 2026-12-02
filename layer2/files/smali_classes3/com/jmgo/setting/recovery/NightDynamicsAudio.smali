.class public final Lcom/jmgo/setting/recovery/NightDynamicsAudio;
.super Ljava/lang/Object;
.source "NightDynamicsAudio.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;
    }
.end annotation


# static fields
.field private static final EQ_CUTOFF:[F

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final PREF_NIGHT:Ljava/lang/String; = "jmgo_night_drc_v1"

.field private static final PREF_SPEECH:Ljava/lang/String; = "jmgo_speech_clarity_v1"

.field private static final PREF_VOICE_EQ:Ljava/lang/String; = "jmgo_speech_presence_v2"

.field private static final TAG:Ljava/lang/String; = "JMGO_COMFORT_DSP"

.field private static final VOICE_ATTENUATION:[F

.field private static audio:Landroid/media/AudioManager;

.field private static deviceCallback:Landroid/media/AudioDeviceCallback;

.field private static eqActive:Z

.field private static eqOriginal:[Landroid/media/audiofx/DynamicsProcessing$Eq;

.field private static eqOwner:Landroid/media/audiofx/DynamicsProcessing;

.field private static fine:Landroid/media/audiofx/DynamicsProcessing;

.field private static nightActive:Z

.field private static original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

.field private static owner:Landroid/content/Context;

.field private static serviceReady:Z

.field private static speechActive:Z

.field private static standalone:Landroid/media/audiofx/DynamicsProcessing;

.field private static voiceEqActive:Z

.field private static voiceEqBefore:[Landroid/media/audiofx/DynamicsProcessing$Eq;

.field private static voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 24
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    .line 25
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->MAIN:Landroid/os/Handler;

    .line 44
    const/4 v0, 0x6

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    sput-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->VOICE_ATTENUATION:[F

    .line 45
    new-array v0, v0, [F

    fill-array-data v0, :array_1

    sput-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->EQ_CUTOFF:[F

    return-void

    :array_0
    .array-data 4
        -0x3f200000    # -7.0f
        -0x3f600000    # -5.0f
        -0x40000000    # -2.0f
        0x0
        -0x40000000    # -2.0f
        -0x3fc00000    # -3.0f
    .end array-data

    :array_1
    .array-data 4
        0x42700000    # 60.0f
        0x43660000    # 230.0f
        0x44638000    # 910.0f
        0x45610000    # 3600.0f
        0x465ac000    # 14000.0f
        0x469c4000    # 20000.0f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 20
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->routeChanged()V

    return-void
.end method

.method private static actual(Landroid/content/Context;Z)Z
    .locals 2

    .line 119
    sget-boolean v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->serviceReady:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speakerOnly(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_4

    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    if-nez p0, :cond_0

    goto :goto_1

    .line 120
    :cond_0
    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    iget-object p0, p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->effect:Landroid/media/audiofx/DynamicsProcessing;

    .line 121
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    if-eq p0, v0, :cond_1

    return v1

    .line 122
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing;->hasControl()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing;->getEnabled()Z

    move-result p0

    if-eqz p0, :cond_3

    if-eqz p1, :cond_2

    sget-boolean p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speechActive:Z

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_2
    sget-boolean p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->nightActive:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_3

    :goto_0
    const/4 v1, 0x1

    :cond_3
    return v1

    .line 124
    :catchall_0
    move-exception p0

    return v1

    .line 119
    :cond_4
    :goto_1
    return v1
.end method

.method public static beforeFineCreate()V
    .locals 2

    .line 642
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->releaseStandalone()V

    monitor-exit v0

    .line 643
    return-void

    .line 642
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static change(Landroid/content/Context;ZZ)Z
    .locals 8

    .line 688
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 689
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->serviceReady:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_d

    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speakerOnly(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_6

    .line 690
    :cond_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->nightActive:Z

    sget-boolean v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speechActive:Z

    .line 691
    if-eqz p1, :cond_1

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v4

    goto :goto_0

    :cond_1
    move v4, p2

    .line 692
    :goto_0
    const/4 v5, 0x1

    if-eqz p1, :cond_2

    move v6, p2

    goto :goto_1

    :cond_2
    invoke-static {p0, v5}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v6

    .line 693
    :goto_1
    if-nez v4, :cond_6

    if-nez v6, :cond_6

    .line 694
    sget-object v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz v4, :cond_3

    sget-object v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    goto :goto_2

    :cond_3
    sget-object v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    .line 695
    :goto_2
    if-eqz v4, :cond_4

    sget-object v6, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    if-eqz v6, :cond_4

    invoke-static {v4, v2, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->program(Landroid/media/audiofx/DynamicsProcessing;ZZ)Z

    move-result v4

    if-nez v4, :cond_4

    .line 696
    monitor-exit v0

    return v2

    .line 697
    :cond_4
    sget-object v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz v4, :cond_5

    sget-boolean v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqActive:Z

    if-nez v4, :cond_5

    sget-boolean v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqActive:Z

    if-nez v4, :cond_5

    .line 698
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->releaseStandalone()V

    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->stopWatcher()V

    const/4 v4, 0x0

    sput-object v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->audio:Landroid/media/AudioManager;

    .line 700
    :cond_5
    goto :goto_4

    .line 701
    :cond_6
    sget-object v7, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz v7, :cond_7

    sget-object v7, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    goto :goto_3

    :cond_7
    sget-object v7, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    .line 702
    :goto_3
    if-eqz v7, :cond_8

    .line 703
    invoke-static {v7, v4, v6}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->program(Landroid/media/audiofx/DynamicsProcessing;ZZ)Z

    move-result v4

    if-nez v4, :cond_9

    monitor-exit v0

    return v2

    .line 704
    :cond_8
    invoke-static {v4, v6}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->startStandalone(ZZ)Z

    move-result v4

    if-nez v4, :cond_9

    monitor-exit v0

    return v2

    .line 706
    :cond_9
    :goto_4
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->prefs(Landroid/content/Context;Z)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v4, "enabled"

    invoke-interface {p0, v4, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    if-nez p0, :cond_c

    .line 707
    const-string p0, "JMGO_COMFORT_DSP"

    const-string p1, "COMFORT_PREFERENCE_COMMIT_FAILED"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 708
    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz p0, :cond_a

    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    goto :goto_5

    :cond_a
    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    .line 709
    :goto_5
    if-eqz p0, :cond_b

    invoke-static {p0, v1, v3}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->program(Landroid/media/audiofx/DynamicsProcessing;ZZ)Z

    .line 710
    :cond_b
    monitor-exit v0

    return v2

    .line 712
    :cond_c
    const-string p0, "JMGO_COMFORT_DSP"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "COMFORT_TOGGLE_SUCCESS speech="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " requested="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " night="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-boolean p2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->nightActive:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " speechActive="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-boolean p2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speechActive:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 715
    monitor-exit v0

    return v5

    .line 689
    :cond_d
    :goto_6
    monitor-exit v0

    return v2

    .line 716
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static configured(Landroid/media/audiofx/DynamicsProcessing;Z)Z
    .locals 3

    .line 99
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    :try_start_0
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing;->hasControl()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing;->getChannelCount()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    goto :goto_2

    .line 100
    :cond_0
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing;->getConfig()Landroid/media/audiofx/DynamicsProcessing$Config;

    move-result-object p0

    .line 101
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Config;->isMbcInUse()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Config;->isLimiterInUse()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 102
    :cond_1
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Config;->getMbcBandCount()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    const/4 v1, 0x1

    if-eqz p1, :cond_2

    const/4 p1, 0x4

    goto :goto_0

    :cond_2
    move p1, v1

    :goto_0
    if-lt p0, p1, :cond_3

    const/16 p1, 0xc

    if-gt p0, p1, :cond_3

    move v0, v1

    :cond_3
    return v0

    .line 101
    :cond_4
    :goto_1
    return v0

    .line 104
    :catchall_0
    move-exception p0

    const-string p1, "JMGO_COMFORT_DSP"

    const-string v1, "DSP_CONFIG_UNAVAILABLE"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0

    .line 99
    :cond_5
    :goto_2
    return v0
.end method

.method public static enabled(Landroid/content/Context;)Z
    .locals 2

    .line 127
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->actual(Landroid/content/Context;Z)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static ensureWatcher()V
    .locals 3

    .line 426
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->audio:Landroid/media/AudioManager;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->deviceCallback:Landroid/media/AudioDeviceCallback;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 427
    :cond_0
    new-instance v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio$1;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio$1;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->deviceCallback:Landroid/media/AudioDeviceCallback;

    .line 431
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->audio:Landroid/media/AudioManager;

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->deviceCallback:Landroid/media/AudioDeviceCallback;

    sget-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->MAIN:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V

    .line 432
    return-void

    .line 426
    :cond_1
    :goto_0
    return-void
.end method

.method private static eqCapable(Landroid/media/audiofx/DynamicsProcessing;)Z
    .locals 3

    .line 488
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 490
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing;->getConfig()Landroid/media/audiofx/DynamicsProcessing$Config;

    move-result-object v1

    .line 491
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing;->hasControl()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing;->getChannelCount()I

    move-result p0

    const/4 v2, 0x2

    if-ne p0, v2, :cond_1

    if-eqz v1, :cond_1

    .line 492
    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing$Config;->isPreEqInUse()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing$Config;->getPreEqBandCount()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x6

    if-ne p0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 491
    :goto_0
    return v0

    .line 493
    :catchall_0
    move-exception p0

    const-string v1, "JMGO_COMFORT_DSP"

    const-string v2, "SHARED_EQ_CAPABILITY_FAILED"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method public static eqEnabled()Z
    .locals 4

    .line 133
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 134
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqActive:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOriginal:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    if-eqz v1, :cond_3

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    if-nez v1, :cond_0

    goto :goto_0

    .line 135
    :cond_0
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    sget-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-eq v1, v3, :cond_1

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    sget-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    if-eq v1, v3, :cond_1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return v2

    .line 136
    :cond_1
    :try_start_1
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing;->getEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing;->hasControl()Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_2

    const/4 v2, 0x1

    :cond_2
    :try_start_2
    monitor-exit v0

    return v2

    .line 137
    :catchall_0
    move-exception v1

    monitor-exit v0

    return v2

    .line 134
    :cond_3
    :goto_0
    monitor-exit v0

    return v2

    .line 138
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method private static eqSame(Landroid/media/audiofx/DynamicsProcessing$Eq;Landroid/media/audiofx/DynamicsProcessing$Eq;)Z
    .locals 6

    .line 497
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Eq;->isEnabled()Z

    move-result v0

    invoke-virtual {p1}, Landroid/media/audiofx/DynamicsProcessing$Eq;->isEnabled()Z

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_4

    .line 498
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Eq;->getBandCount()I

    move-result v0

    invoke-virtual {p1}, Landroid/media/audiofx/DynamicsProcessing$Eq;->getBandCount()I

    move-result v1

    if-eq v0, v1, :cond_0

    goto :goto_2

    .line 499
    :cond_0
    move v0, v2

    :goto_0
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Eq;->getBandCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 500
    invoke-virtual {p0, v0}, Landroid/media/audiofx/DynamicsProcessing$Eq;->getBand(I)Landroid/media/audiofx/DynamicsProcessing$EqBand;

    move-result-object v1

    invoke-virtual {p1, v0}, Landroid/media/audiofx/DynamicsProcessing$Eq;->getBand(I)Landroid/media/audiofx/DynamicsProcessing$EqBand;

    move-result-object v3

    .line 501
    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->isEnabled()Z

    move-result v4

    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->isEnabled()Z

    move-result v5

    if-ne v4, v5, :cond_2

    .line 502
    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->getGain()F

    move-result v4

    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->getGain()F

    move-result v5

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3e19999a    # 0.15f

    cmpl-float v4, v4, v5

    if-gtz v4, :cond_2

    .line 503
    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->getCutoffFrequency()F

    move-result v1

    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->getCutoffFrequency()F

    move-result v3

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v3, 0x40000000    # 2.0f

    cmpl-float v1, v1, v3

    if-lez v1, :cond_1

    goto :goto_1

    .line 499
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 504
    :cond_2
    :goto_1
    return v2

    .line 506
    :cond_3
    const/4 p0, 0x1

    return p0

    .line 498
    :cond_4
    :goto_2
    return v2
.end method

.method private static eqWanted(Landroid/content/Context;)Z
    .locals 4

    .line 141
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->requested(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 142
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->savedBands(Landroid/content/Context;)[I

    move-result-object p0

    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget v3, p0, v2

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 143
    :cond_2
    return v0

    .line 141
    :cond_3
    :goto_1
    return v0
.end method

.method private static equalVoiceEq(Landroid/media/audiofx/DynamicsProcessing$Eq;Landroid/media/audiofx/DynamicsProcessing$Eq;)Z
    .locals 6

    .line 175
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Eq;->isEnabled()Z

    move-result v0

    invoke-virtual {p1}, Landroid/media/audiofx/DynamicsProcessing$Eq;->isEnabled()Z

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_4

    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Eq;->getBandCount()I

    move-result v0

    invoke-virtual {p1}, Landroid/media/audiofx/DynamicsProcessing$Eq;->getBandCount()I

    move-result v1

    if-eq v0, v1, :cond_0

    goto :goto_2

    .line 176
    :cond_0
    move v0, v2

    :goto_0
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Eq;->getBandCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 177
    invoke-virtual {p0, v0}, Landroid/media/audiofx/DynamicsProcessing$Eq;->getBand(I)Landroid/media/audiofx/DynamicsProcessing$EqBand;

    move-result-object v1

    invoke-virtual {p1, v0}, Landroid/media/audiofx/DynamicsProcessing$Eq;->getBand(I)Landroid/media/audiofx/DynamicsProcessing$EqBand;

    move-result-object v3

    .line 178
    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->isEnabled()Z

    move-result v4

    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->isEnabled()Z

    move-result v5

    if-ne v4, v5, :cond_2

    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->getGain()F

    move-result v4

    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->getGain()F

    move-result v5

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3e4ccccd    # 0.2f

    cmpl-float v4, v4, v5

    if-gtz v4, :cond_2

    .line 179
    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->getCutoffFrequency()F

    move-result v1

    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->getCutoffFrequency()F

    move-result v3

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v3, 0x40000000    # 2.0f

    cmpl-float v1, v1, v3

    if-lez v1, :cond_1

    goto :goto_1

    .line 176
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 179
    :cond_2
    :goto_1
    return v2

    .line 181
    :cond_3
    const/4 p0, 0x1

    return p0

    .line 175
    :cond_4
    :goto_2
    return v2
.end method

.method private static equivalent(Landroid/media/audiofx/DynamicsProcessing$Limiter;Landroid/media/audiofx/DynamicsProcessing$Limiter;)Z
    .locals 2

    .line 289
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Limiter;->isEnabled()Z

    move-result v0

    invoke-virtual {p1}, Landroid/media/audiofx/DynamicsProcessing$Limiter;->isEnabled()Z

    move-result v1

    if-ne v0, v1, :cond_0

    .line 290
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Limiter;->getThreshold()F

    move-result v0

    invoke-virtual {p1}, Landroid/media/audiofx/DynamicsProcessing$Limiter;->getThreshold()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3e800000    # 0.25f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 291
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Limiter;->getRatio()F

    move-result p0

    invoke-virtual {p1}, Landroid/media/audiofx/DynamicsProcessing$Limiter;->getRatio()F

    move-result p1

    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const p1, 0x3e4ccccd    # 0.2f

    cmpg-float p0, p0, p1

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 289
    :goto_0
    return p0
.end method

.method private static equivalent(Landroid/media/audiofx/DynamicsProcessing$Mbc;Landroid/media/audiofx/DynamicsProcessing$Mbc;)Z
    .locals 6

    .line 275
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Mbc;->isEnabled()Z

    move-result v0

    invoke-virtual {p1}, Landroid/media/audiofx/DynamicsProcessing$Mbc;->isEnabled()Z

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 276
    :cond_0
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Mbc;->getBandCount()I

    move-result v0

    invoke-virtual {p1}, Landroid/media/audiofx/DynamicsProcessing$Mbc;->getBandCount()I

    move-result v1

    if-eq v0, v1, :cond_1

    return v2

    .line 277
    :cond_1
    move v0, v2

    :goto_0
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing$Mbc;->getBandCount()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 278
    invoke-virtual {p0, v0}, Landroid/media/audiofx/DynamicsProcessing$Mbc;->getBand(I)Landroid/media/audiofx/DynamicsProcessing$MbcBand;

    move-result-object v1

    invoke-virtual {p1, v0}, Landroid/media/audiofx/DynamicsProcessing$Mbc;->getBand(I)Landroid/media/audiofx/DynamicsProcessing$MbcBand;

    move-result-object v3

    .line 279
    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->isEnabled()Z

    move-result v4

    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->isEnabled()Z

    move-result v5

    if-ne v4, v5, :cond_3

    .line 280
    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->getRatio()F

    move-result v4

    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->getRatio()F

    move-result v5

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3e19999a    # 0.15f

    cmpl-float v4, v4, v5

    if-gtz v4, :cond_3

    .line 281
    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->getThreshold()F

    move-result v4

    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->getThreshold()F

    move-result v5

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3e99999a    # 0.3f

    cmpl-float v4, v4, v5

    if-gtz v4, :cond_3

    .line 282
    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->getPostGain()F

    move-result v1

    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->getPostGain()F

    move-result v3

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v3, 0x3e4ccccd    # 0.2f

    cmpl-float v1, v1, v3

    if-lez v1, :cond_2

    goto :goto_1

    .line 277
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 283
    :cond_3
    :goto_1
    return v2

    .line 285
    :cond_4
    const/4 p0, 0x1

    return p0
.end method

.method public static fineCreated(Landroid/content/Context;Landroid/media/audiofx/DynamicsProcessing;)V
    .locals 3

    .line 645
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 646
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    sput-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    .line 647
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->releaseStandalone()V

    .line 648
    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result p0

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v1

    .line 649
    if-nez p0, :cond_0

    if-eqz v1, :cond_1

    :cond_0
    invoke-static {p1, p0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->program(Landroid/media/audiofx/DynamicsProcessing;ZZ)Z

    move-result p0

    if-nez p0, :cond_1

    .line 650
    const-string p0, "JMGO_COMFORT_DSP"

    const-string v1, "COMFORT_RECOVERY_UNAVAILABLE"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 651
    :cond_1
    invoke-static {p1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->restoreEqPreferenceOn(Landroid/media/audiofx/DynamicsProcessing;)V

    .line 652
    invoke-static {p1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->restoreVoicePreferenceOn(Landroid/media/audiofx/DynamicsProcessing;)V

    .line 653
    monitor-exit v0

    .line 654
    return-void

    .line 653
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static fineCreationFailed()V
    .locals 4

    .line 656
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 657
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-nez v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    .line 658
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v1

    const/4 v3, 0x1

    if-nez v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v1, v3}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqWanted(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    .line 659
    invoke-static {v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceWanted(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 660
    :cond_0
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v1

    sget-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v2

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->startStandalone(ZZ)Z

    .line 661
    :cond_1
    monitor-exit v0

    .line 662
    return-void

    .line 661
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static fineReleased()V
    .locals 4

    .line 679
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 680
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->serviceReady:Z

    if-eqz v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-nez v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    .line 681
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v1

    const/4 v3, 0x1

    if-nez v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v1, v3}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqWanted(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    .line 682
    invoke-static {v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceWanted(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 683
    :cond_0
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v1

    sget-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v2

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->startStandalone(ZZ)Z

    .line 684
    :cond_1
    monitor-exit v0

    .line 685
    return-void

    .line 684
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static fineReleasing(Landroid/media/audiofx/DynamicsProcessing;)V
    .locals 3

    .line 664
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 665
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-ne v1, p0, :cond_3

    .line 666
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    if-ne v1, p0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->restoreEq(Landroid/media/audiofx/DynamicsProcessing;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 667
    const-string v1, "JMGO_COMFORT_DSP"

    const-string v2, "EQ_FINE_RELEASE_RESTORE_UNVERIFIED"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 668
    :cond_0
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    if-ne v1, p0, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceRestore(Landroid/media/audiofx/DynamicsProcessing;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 669
    const-string v1, "JMGO_COMFORT_DSP"

    const-string v2, "VOICE_FINE_RELEASE_RESTORE_UNVERIFIED"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 670
    :cond_1
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    iget-object v1, v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->effect:Landroid/media/audiofx/DynamicsProcessing;

    if-ne v1, p0, :cond_2

    .line 671
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->restoreStages(Landroid/media/audiofx/DynamicsProcessing;Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;)Z

    .line 672
    sput-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    const/4 p0, 0x0

    sput-boolean p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->nightActive:Z

    sput-boolean p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speechActive:Z

    .line 674
    :cond_2
    sput-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    .line 676
    :cond_3
    monitor-exit v0

    .line 677
    return-void

    .line 676
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static prefs(Landroid/content/Context;Z)Landroid/content/SharedPreferences;
    .locals 1

    .line 66
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 67
    if-eqz p1, :cond_0

    const-string p1, "jmgo_speech_clarity_v1"

    goto :goto_0

    :cond_0
    const-string p1, "jmgo_night_drc_v1"

    .line 66
    :goto_0
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static presenceEnabled(Landroid/content/Context;)Z
    .locals 3

    .line 167
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 168
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqActive:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speakerOnly(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    if-nez p0, :cond_0

    goto :goto_0

    .line 169
    :cond_0
    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-eq p0, v1, :cond_1

    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    if-eq p0, v1, :cond_1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return v2

    .line 170
    :cond_1
    :try_start_1
    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing;->getEnabled()Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing;->hasControl()Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_2

    const/4 v2, 0x1

    :cond_2
    :try_start_2
    monitor-exit v0

    return v2

    .line 171
    :catchall_0
    move-exception p0

    monitor-exit v0

    return v2

    .line 168
    :cond_3
    :goto_0
    monitor-exit v0

    return v2

    .line 172
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public static presenceSupported(Landroid/content/Context;)Z
    .locals 2

    .line 159
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 160
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->serviceReady:Z

    if-eqz v1, :cond_3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speakerOnly(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 161
    :cond_0
    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz p0, :cond_1

    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceCapable(Landroid/media/audiofx/DynamicsProcessing;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 162
    :cond_1
    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz p0, :cond_2

    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceCapable(Landroid/media/audiofx/DynamicsProcessing;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 163
    :cond_2
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 160
    :cond_3
    :goto_0
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 164
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static program(Landroid/media/audiofx/DynamicsProcessing;ZZ)Z
    .locals 19

    .line 317
    move-object/from16 v1, p0

    move/from16 v0, p1

    move/from16 v2, p2

    const-string v3, "JMGO_COMFORT_DSP"

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->configured(Landroid/media/audiofx/DynamicsProcessing;Z)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_0

    return v5

    .line 318
    :cond_0
    nop

    .line 320
    const/4 v4, 0x0

    :try_start_0
    sget-object v6, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    if-nez v6, :cond_1

    new-instance v6, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    invoke-direct {v6, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;-><init>(Landroid/media/audiofx/DynamicsProcessing;)V

    sput-object v6, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    .line 321
    :cond_1
    sget-object v6, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    iget-object v6, v6, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->effect:Landroid/media/audiofx/DynamicsProcessing;

    if-eq v6, v1, :cond_2

    return v5

    .line 322
    :cond_2
    new-instance v6, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    invoke-direct {v6, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;-><init>(Landroid/media/audiofx/DynamicsProcessing;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 323
    const/4 v7, 0x1

    if-nez v0, :cond_4

    if-nez v2, :cond_4

    .line 324
    :try_start_1
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->restoreStages(Landroid/media/audiofx/DynamicsProcessing;Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;)Z

    move-result v0

    if-nez v0, :cond_3

    return v5

    .line 325
    :cond_3
    sput-object v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    sput-boolean v5, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->nightActive:Z

    sput-boolean v5, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speechActive:Z

    .line 326
    const-string v0, "COMFORT_ORIGINAL_RESTORED"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    return v7

    .line 329
    :cond_4
    invoke-virtual/range {p0 .. p0}, Landroid/media/audiofx/DynamicsProcessing;->getConfig()Landroid/media/audiofx/DynamicsProcessing$Config;

    move-result-object v4

    invoke-virtual {v4}, Landroid/media/audiofx/DynamicsProcessing$Config;->getMbcBandCount()I

    move-result v4

    .line 330
    move v8, v5

    :goto_0
    const/4 v9, 0x2

    if-ge v8, v9, :cond_17

    .line 331
    new-instance v9, Landroid/media/audiofx/DynamicsProcessing$Mbc;

    sget-object v10, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    iget-object v10, v10, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->mbc:[Landroid/media/audiofx/DynamicsProcessing$Mbc;

    aget-object v10, v10, v8

    invoke-direct {v9, v10}, Landroid/media/audiofx/DynamicsProcessing$Mbc;-><init>(Landroid/media/audiofx/DynamicsProcessing$Mbc;)V

    .line 333
    invoke-virtual {v9, v7}, Landroid/media/audiofx/DynamicsProcessing$Mbc;->setEnabled(Z)V

    .line 334
    move v10, v5

    :goto_1
    const/4 v11, 0x0

    if-ge v10, v4, :cond_14

    .line 335
    new-instance v12, Landroid/media/audiofx/DynamicsProcessing$MbcBand;

    .line 336
    invoke-virtual {v9, v10}, Landroid/media/audiofx/DynamicsProcessing$Mbc;->getBand(I)Landroid/media/audiofx/DynamicsProcessing$MbcBand;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;-><init>(Landroid/media/audiofx/DynamicsProcessing$MbcBand;)V

    .line 337
    invoke-virtual {v12}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->getCutoffFrequency()F

    move-result v13

    .line 338
    invoke-static {v13}, Ljava/lang/Float;->isFinite(F)Z

    move-result v14

    if-eqz v14, :cond_13

    cmpg-float v11, v13, v11

    if-lez v11, :cond_13

    .line 341
    const/high16 v11, 0x41400000    # 12.0f

    if-eqz v2, :cond_12

    .line 342
    const/high16 v14, 0x437a0000    # 250.0f

    cmpg-float v15, v13, v14

    const/high16 v16, -0x3e480000    # -23.0f

    if-gtz v15, :cond_7

    .line 343
    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    const/high16 v16, -0x3e380000    # -25.0f

    .line 344
    :goto_2
    if-eqz v0, :cond_6

    const v13, 0x40466666    # 3.1f

    goto :goto_4

    :cond_6
    const v13, 0x40133333    # 2.3f

    goto :goto_4

    .line 345
    :cond_7
    const v15, 0x44098000    # 550.0f

    cmpg-float v15, v13, v15

    const/high16 v17, 0x3fe00000    # 1.75f

    const/high16 v18, -0x3e500000    # -22.0f

    if-gtz v15, :cond_a

    .line 346
    if-eqz v0, :cond_8

    move/from16 v16, v18

    .line 347
    :cond_8
    if-eqz v0, :cond_9

    const v13, 0x40266666    # 2.6f

    goto :goto_4

    :cond_9
    move/from16 v13, v17

    goto :goto_4

    .line 348
    :cond_a
    const/high16 v15, 0x457a0000    # 4000.0f

    cmpg-float v13, v13, v15

    if-gtz v13, :cond_d

    .line 349
    if-eqz v0, :cond_b

    const/high16 v13, -0x3e680000    # -19.0f

    goto :goto_3

    :cond_b
    const/high16 v13, -0x3e800000    # -16.0f

    :goto_3
    move/from16 v16, v13

    .line 350
    if-eqz v0, :cond_c

    move/from16 v13, v17

    goto :goto_4

    :cond_c
    const v13, 0x3f8f5c29    # 1.12f

    goto :goto_4

    .line 352
    :cond_d
    if-eqz v0, :cond_e

    move/from16 v16, v18

    .line 353
    :cond_e
    if-eqz v0, :cond_f

    const v13, 0x4039999a    # 2.9f

    goto :goto_4

    :cond_f
    const v13, 0x3feccccd    # 1.85f

    .line 355
    :goto_4
    if-eqz v0, :cond_10

    goto :goto_5

    :cond_10
    const/high16 v11, 0x41800000    # 16.0f

    .line 356
    :goto_5
    if-eqz v0, :cond_11

    goto :goto_6

    :cond_11
    const/high16 v14, 0x438c0000    # 280.0f

    :goto_6
    move/from16 v15, v16

    goto :goto_7

    .line 358
    :cond_12
    nop

    .line 359
    const/high16 v16, -0x3e600000    # -20.0f

    const/high16 v13, 0x40200000    # 2.5f

    const/high16 v14, 0x43820000    # 260.0f

    move/from16 v15, v16

    .line 361
    :goto_7
    invoke-virtual {v12, v7}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->setEnabled(Z)V

    .line 362
    invoke-virtual {v12, v15}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->setThreshold(F)V

    .line 363
    invoke-virtual {v12, v13}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->setRatio(F)V

    .line 364
    const/high16 v13, 0x40c00000    # 6.0f

    invoke-virtual {v12, v13}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->setKneeWidth(F)V

    .line 365
    invoke-virtual {v12, v11}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->setAttackTime(F)V

    .line 366
    invoke-virtual {v12, v14}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->setReleaseTime(F)V

    .line 367
    const/high16 v11, -0x3d4c0000    # -90.0f

    invoke-virtual {v12, v11}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->setNoiseGateThreshold(F)V

    .line 368
    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {v12, v11}, Landroid/media/audiofx/DynamicsProcessing$MbcBand;->setExpanderRatio(F)V

    .line 371
    invoke-virtual {v9, v10, v12}, Landroid/media/audiofx/DynamicsProcessing$Mbc;->setBand(ILandroid/media/audiofx/DynamicsProcessing$MbcBand;)V

    .line 334
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_1

    .line 339
    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "INVALID_BAND_FREQ"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 373
    :cond_14
    new-instance v10, Landroid/media/audiofx/DynamicsProcessing$Limiter;

    sget-object v12, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    iget-object v12, v12, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->limiters:[Landroid/media/audiofx/DynamicsProcessing$Limiter;

    aget-object v12, v12, v8

    invoke-direct {v10, v12}, Landroid/media/audiofx/DynamicsProcessing$Limiter;-><init>(Landroid/media/audiofx/DynamicsProcessing$Limiter;)V

    .line 375
    if-eqz v0, :cond_15

    .line 376
    invoke-virtual {v10, v7}, Landroid/media/audiofx/DynamicsProcessing$Limiter;->setEnabled(Z)V

    .line 377
    invoke-virtual {v10, v5}, Landroid/media/audiofx/DynamicsProcessing$Limiter;->setLinkGroup(I)V

    .line 378
    const/high16 v12, -0x3fc00000    # -3.0f

    invoke-virtual {v10, v12}, Landroid/media/audiofx/DynamicsProcessing$Limiter;->setThreshold(F)V

    .line 379
    const/high16 v12, 0x41700000    # 15.0f

    invoke-virtual {v10, v12}, Landroid/media/audiofx/DynamicsProcessing$Limiter;->setRatio(F)V

    .line 380
    const/high16 v12, 0x40000000    # 2.0f

    invoke-virtual {v10, v12}, Landroid/media/audiofx/DynamicsProcessing$Limiter;->setAttackTime(F)V

    .line 381
    const/high16 v12, 0x430c0000    # 140.0f

    invoke-virtual {v10, v12}, Landroid/media/audiofx/DynamicsProcessing$Limiter;->setReleaseTime(F)V

    .line 382
    invoke-virtual {v10, v11}, Landroid/media/audiofx/DynamicsProcessing$Limiter;->setPostGain(F)V

    .line 384
    :cond_15
    invoke-virtual {v1, v8, v9}, Landroid/media/audiofx/DynamicsProcessing;->setMbcByChannelIndex(ILandroid/media/audiofx/DynamicsProcessing$Mbc;)V

    .line 385
    invoke-virtual {v1, v8, v10}, Landroid/media/audiofx/DynamicsProcessing;->setLimiterByChannelIndex(ILandroid/media/audiofx/DynamicsProcessing$Limiter;)V

    .line 386
    invoke-virtual {v1, v8}, Landroid/media/audiofx/DynamicsProcessing;->getMbcByChannelIndex(I)Landroid/media/audiofx/DynamicsProcessing$Mbc;

    move-result-object v11

    invoke-static {v11, v9}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->equivalent(Landroid/media/audiofx/DynamicsProcessing$Mbc;Landroid/media/audiofx/DynamicsProcessing$Mbc;)Z

    move-result v9

    if-eqz v9, :cond_16

    .line 387
    invoke-virtual {v1, v8}, Landroid/media/audiofx/DynamicsProcessing;->getLimiterByChannelIndex(I)Landroid/media/audiofx/DynamicsProcessing$Limiter;

    move-result-object v9

    invoke-static {v9, v10}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->equivalent(Landroid/media/audiofx/DynamicsProcessing$Limiter;Landroid/media/audiofx/DynamicsProcessing$Limiter;)Z

    move-result v9

    if-eqz v9, :cond_16

    .line 330
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    .line 388
    :cond_16
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "COMFORT_READBACK"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 390
    :cond_17
    sput-boolean v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->nightActive:Z

    sput-boolean v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speechActive:Z

    .line 391
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "COMFORT_APPLIED night="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " speech="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " bands="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " voiceMethod=multiband_dynamic_not_Eq"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 393
    return v7

    .line 394
    :catchall_0
    move-exception v0

    move-object v4, v6

    goto :goto_8

    :catchall_1
    move-exception v0

    .line 395
    :goto_8
    const-string v2, "COMFORT_APPLY_FAILED"

    invoke-static {v3, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 396
    if-eqz v4, :cond_18

    invoke-static {v1, v4}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->restoreStages(Landroid/media/audiofx/DynamicsProcessing;Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 397
    const-string v0, "COMFORT_FAILURE_ROLLBACK_FAILED"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    :cond_18
    return v5
.end method

.method private static programEq(Landroid/media/audiofx/DynamicsProcessing;[I)Z
    .locals 14

    .line 523
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqCapable(Landroid/media/audiofx/DynamicsProcessing;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    if-eqz p1, :cond_e

    array-length v0, p1

    const/4 v2, 0x5

    if-eq v0, v2, :cond_0

    goto/16 :goto_a

    .line 524
    :cond_0
    array-length v0, p1

    move v2, v1

    :goto_0
    const/4 v3, 0x6

    if-ge v2, v0, :cond_3

    aget v4, p1, v2

    const/4 v5, -0x6

    if-lt v4, v5, :cond_2

    if-le v4, v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v1

    .line 525
    :cond_3
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    const-string v2, "JMGO_COMFORT_DSP"

    if-eqz v0, :cond_4

    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    if-eq v0, p0, :cond_4

    .line 526
    const-string p0, "SHARED_EQ_OWNER_MISMATCH"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 528
    :cond_4
    nop

    .line 529
    sget-boolean v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqActive:Z

    .line 531
    const/4 v4, 0x0

    const/4 v5, 0x2

    :try_start_0
    new-array v6, v5, [Landroid/media/audiofx/DynamicsProcessing$Eq;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 532
    move v7, v1

    :goto_2
    if-ge v7, v5, :cond_5

    .line 533
    :try_start_1
    new-instance v8, Landroid/media/audiofx/DynamicsProcessing$Eq;

    invoke-virtual {p0, v7}, Landroid/media/audiofx/DynamicsProcessing;->getPreEqByChannelIndex(I)Landroid/media/audiofx/DynamicsProcessing$Eq;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/media/audiofx/DynamicsProcessing$Eq;-><init>(Landroid/media/audiofx/DynamicsProcessing$Eq;)V

    aput-object v8, v6, v7

    .line 532
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 534
    :cond_5
    sget-object v7, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOriginal:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    if-nez v7, :cond_7

    .line 535
    new-array v7, v5, [Landroid/media/audiofx/DynamicsProcessing$Eq;

    sput-object v7, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOriginal:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    .line 536
    move v7, v1

    :goto_3
    if-ge v7, v5, :cond_6

    .line 537
    sget-object v8, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOriginal:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    new-instance v9, Landroid/media/audiofx/DynamicsProcessing$Eq;

    aget-object v10, v6, v7

    invoke-direct {v9, v10}, Landroid/media/audiofx/DynamicsProcessing$Eq;-><init>(Landroid/media/audiofx/DynamicsProcessing$Eq;)V

    aput-object v9, v8, v7

    .line 536
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 538
    :cond_6
    sput-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    .line 540
    :cond_7
    nop

    .line 541
    array-length v7, p1

    move v8, v1

    move v9, v8

    :goto_4
    if-ge v8, v7, :cond_8

    aget v10, p1, v8

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 542
    :cond_8
    move v7, v1

    :goto_5
    const/4 v8, 0x1

    if-ge v7, v5, :cond_b

    .line 543
    new-instance v10, Landroid/media/audiofx/DynamicsProcessing$Eq;

    sget-object v11, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOriginal:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    aget-object v11, v11, v7

    invoke-direct {v10, v11}, Landroid/media/audiofx/DynamicsProcessing$Eq;-><init>(Landroid/media/audiofx/DynamicsProcessing$Eq;)V

    .line 544
    invoke-virtual {v10, v8}, Landroid/media/audiofx/DynamicsProcessing$Eq;->setEnabled(Z)V

    .line 545
    move v11, v1

    :goto_6
    if-ge v11, v3, :cond_9

    .line 546
    new-instance v12, Landroid/media/audiofx/DynamicsProcessing$EqBand;

    invoke-virtual {v10, v11}, Landroid/media/audiofx/DynamicsProcessing$Eq;->getBand(I)Landroid/media/audiofx/DynamicsProcessing$EqBand;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/media/audiofx/DynamicsProcessing$EqBand;-><init>(Landroid/media/audiofx/DynamicsProcessing$EqBand;)V

    .line 547
    invoke-virtual {v12, v8}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->setEnabled(Z)V

    .line 548
    sget-object v13, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->EQ_CUTOFF:[F

    aget v13, v13, v11

    invoke-virtual {v12, v13}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->setCutoffFrequency(F)V

    .line 549
    const/4 v13, 0x4

    invoke-static {v11, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    aget v13, p1, v13

    sub-int/2addr v13, v9

    int-to-float v13, v13

    invoke-virtual {v12, v13}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->setGain(F)V

    .line 550
    invoke-virtual {v10, v11, v12}, Landroid/media/audiofx/DynamicsProcessing$Eq;->setBand(ILandroid/media/audiofx/DynamicsProcessing$EqBand;)V

    .line 545
    add-int/lit8 v11, v11, 0x1

    goto :goto_6

    .line 552
    :cond_9
    invoke-virtual {p0, v7, v10}, Landroid/media/audiofx/DynamicsProcessing;->setPreEqByChannelIndex(ILandroid/media/audiofx/DynamicsProcessing$Eq;)V

    .line 553
    invoke-virtual {p0, v7}, Landroid/media/audiofx/DynamicsProcessing;->getPreEqByChannelIndex(I)Landroid/media/audiofx/DynamicsProcessing$Eq;

    move-result-object v8

    .line 554
    invoke-static {v8, v10}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqSame(Landroid/media/audiofx/DynamicsProcessing$Eq;Landroid/media/audiofx/DynamicsProcessing$Eq;)Z

    move-result v8

    if-eqz v8, :cond_a

    .line 542
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    .line 555
    :cond_a
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SHARED_EQ_READBACK_"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 557
    :cond_b
    sput-boolean v8, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqActive:Z

    .line 558
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SHARED_EQ_APPLIED oneDSP=true gains="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 559
    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " max="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " dynamicStage=PreEq channels=2"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 558
    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 561
    return v8

    .line 562
    :catchall_0
    move-exception p1

    goto :goto_7

    :catchall_1
    move-exception p1

    move-object v6, v4

    .line 563
    :goto_7
    const-string v3, "SHARED_EQ_APPLY_FAILED"

    invoke-static {v2, v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 564
    if-eqz v6, :cond_c

    .line 565
    move p1, v1

    :goto_8
    array-length v3, v6

    if-ge p1, v3, :cond_c

    .line 566
    :try_start_2
    aget-object v3, v6, p1

    invoke-virtual {p0, p1, v3}, Landroid/media/audiofx/DynamicsProcessing;->setPreEqByChannelIndex(ILandroid/media/audiofx/DynamicsProcessing$Eq;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 567
    goto :goto_9

    :catchall_2
    move-exception v3

    const-string v5, "SHARED_EQ_ROLLBACK_FAILED"

    invoke-static {v2, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 565
    :goto_9
    add-int/lit8 p1, p1, 0x1

    goto :goto_8

    .line 570
    :cond_c
    if-nez v0, :cond_d

    sput-object v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOriginal:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    sput-object v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    sput-boolean v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqActive:Z

    .line 571
    :cond_d
    return v1

    .line 523
    :cond_e
    :goto_a
    return v1
.end method

.method private static releaseStandalone()V
    .locals 6

    .line 403
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    if-nez v0, :cond_0

    return-void

    .line 404
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    .line 405
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    const-string v2, "JMGO_COMFORT_DSP"

    if-ne v1, v0, :cond_1

    invoke-static {v0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->restoreEq(Landroid/media/audiofx/DynamicsProcessing;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 406
    const-string v1, "EQ_RELEASE_RESTORE_UNVERIFIED"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    :cond_1
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    if-ne v1, v0, :cond_2

    invoke-static {v0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceRestore(Landroid/media/audiofx/DynamicsProcessing;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 408
    const-string v1, "VOICE_RELEASE_RESTORE_UNVERIFIED"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    :cond_2
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v1, :cond_3

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    iget-object v1, v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->effect:Landroid/media/audiofx/DynamicsProcessing;

    if-ne v1, v0, :cond_3

    .line 410
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->restoreStages(Landroid/media/audiofx/DynamicsProcessing;Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;)Z

    .line 411
    sput-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    sput-boolean v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->nightActive:Z

    sput-boolean v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speechActive:Z

    .line 413
    :cond_3
    :try_start_0
    invoke-virtual {v0, v4}, Landroid/media/audiofx/DynamicsProcessing;->setEnabled(Z)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    const-string v5, "OFF_FAILED"

    invoke-static {v2, v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 414
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Landroid/media/audiofx/DynamicsProcessing;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    const-string v5, "RELEASE_FAILED"

    invoke-static {v2, v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 415
    :goto_1
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    if-ne v1, v0, :cond_4

    sput-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    sput-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOriginal:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    sput-boolean v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqActive:Z

    .line 416
    :cond_4
    sput-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    .line 417
    return-void
.end method

.method private static restoreEq(Landroid/media/audiofx/DynamicsProcessing;)Z
    .locals 5

    .line 510
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOriginal:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    if-eq v0, p0, :cond_0

    goto :goto_2

    .line 511
    :cond_0
    nop

    .line 512
    const/4 v0, 0x0

    move v2, v0

    :goto_0
    sget-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOriginal:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    array-length v3, v3

    if-ge v2, v3, :cond_2

    .line 514
    :try_start_0
    sget-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOriginal:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    aget-object v3, v3, v2

    invoke-virtual {p0, v2, v3}, Landroid/media/audiofx/DynamicsProcessing;->setPreEqByChannelIndex(ILandroid/media/audiofx/DynamicsProcessing$Eq;)V

    .line 515
    invoke-virtual {p0, v2}, Landroid/media/audiofx/DynamicsProcessing;->getPreEqByChannelIndex(I)Landroid/media/audiofx/DynamicsProcessing$Eq;

    move-result-object v3

    sget-object v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOriginal:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    aget-object v4, v4, v2

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqSame(Landroid/media/audiofx/DynamicsProcessing$Eq;Landroid/media/audiofx/DynamicsProcessing$Eq;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 517
    goto :goto_1

    .line 516
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EQ_RESTORE_READBACK_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 517
    :catchall_0
    move-exception v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SHARED_EQ_RESTORE_FAILED ch="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "JMGO_COMFORT_DSP"

    invoke-static {v4, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v1, v0

    .line 512
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 519
    :cond_2
    if-eqz v1, :cond_3

    const/4 p0, 0x0

    sput-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOriginal:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    sput-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    sput-boolean v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqActive:Z

    .line 520
    :cond_3
    return v1

    .line 510
    :cond_4
    :goto_2
    return v1
.end method

.method private static restoreEqPreferenceOn(Landroid/media/audiofx/DynamicsProcessing;)V
    .locals 1

    .line 597
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    if-eqz v0, :cond_2

    if-eqz p0, :cond_2

    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqWanted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 598
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->savedBands(Landroid/content/Context;)[I

    move-result-object v0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->programEq(Landroid/media/audiofx/DynamicsProcessing;[I)Z

    move-result p0

    if-nez p0, :cond_1

    .line 599
    const-string p0, "JMGO_COMFORT_DSP"

    const-string v0, "SHARED_EQ_RESTORE_PREF_FAILED"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    :cond_1
    return-void

    .line 597
    :cond_2
    :goto_0
    return-void
.end method

.method private static restoreStages(Landroid/media/audiofx/DynamicsProcessing;Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;)Z
    .locals 5

    .line 294
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    iget-object v1, p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->effect:Landroid/media/audiofx/DynamicsProcessing;

    if-eq v1, p0, :cond_0

    goto :goto_2

    .line 295
    :cond_0
    nop

    .line 296
    const/4 v1, 0x1

    move v2, v0

    :goto_0
    iget-object v3, p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->mbc:[Landroid/media/audiofx/DynamicsProcessing$Mbc;

    array-length v3, v3

    if-ge v2, v3, :cond_2

    .line 298
    :try_start_0
    iget-object v3, p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->mbc:[Landroid/media/audiofx/DynamicsProcessing$Mbc;

    aget-object v3, v3, v2

    invoke-virtual {p0, v2, v3}, Landroid/media/audiofx/DynamicsProcessing;->setMbcByChannelIndex(ILandroid/media/audiofx/DynamicsProcessing$Mbc;)V

    .line 299
    iget-object v3, p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->limiters:[Landroid/media/audiofx/DynamicsProcessing$Limiter;

    aget-object v3, v3, v2

    invoke-virtual {p0, v2, v3}, Landroid/media/audiofx/DynamicsProcessing;->setLimiterByChannelIndex(ILandroid/media/audiofx/DynamicsProcessing$Limiter;)V

    .line 300
    invoke-virtual {p0, v2}, Landroid/media/audiofx/DynamicsProcessing;->getMbcByChannelIndex(I)Landroid/media/audiofx/DynamicsProcessing$Mbc;

    move-result-object v3

    iget-object v4, p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->mbc:[Landroid/media/audiofx/DynamicsProcessing$Mbc;

    aget-object v4, v4, v2

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->equivalent(Landroid/media/audiofx/DynamicsProcessing$Mbc;Landroid/media/audiofx/DynamicsProcessing$Mbc;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 301
    invoke-virtual {p0, v2}, Landroid/media/audiofx/DynamicsProcessing;->getLimiterByChannelIndex(I)Landroid/media/audiofx/DynamicsProcessing$Limiter;

    move-result-object v3

    iget-object v4, p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->limiters:[Landroid/media/audiofx/DynamicsProcessing$Limiter;

    aget-object v4, v4, v2

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->equivalent(Landroid/media/audiofx/DynamicsProcessing$Limiter;Landroid/media/audiofx/DynamicsProcessing$Limiter;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 303
    goto :goto_1

    .line 302
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v3, "RESTORE_READBACK"

    invoke-direct {v1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 303
    :catchall_0
    move-exception v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RESTORE_FAILED channel="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "JMGO_COMFORT_DSP"

    invoke-static {v4, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v1, v0

    .line 296
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 305
    :cond_2
    return v1

    .line 294
    :cond_3
    :goto_2
    return v0
.end method

.method private static restoreVoicePreferenceOn(Landroid/media/audiofx/DynamicsProcessing;)V
    .locals 1

    .line 269
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceWanted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceProgram(Landroid/media/audiofx/DynamicsProcessing;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 270
    const-string p0, "JMGO_COMFORT_DSP"

    const-string v0, "VOICE_PREF_RESTORE_FAILED"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    :cond_0
    return-void
.end method

.method private static routeChanged()V
    .locals 4

    .line 434
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 435
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->serviceReady:Z

    if-eqz v1, :cond_4

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    if-nez v1, :cond_0

    goto :goto_1

    .line 436
    :cond_0
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speakerOnly(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 437
    const-string v1, "JMGO_COMFORT_DSP"

    const-string v2, "ROUTE_UNSUPPORTED_STOP"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->releaseStandalone()V

    .line 439
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->stopWatcher()V

    goto :goto_0

    .line 440
    :cond_1
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-nez v1, :cond_3

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    if-nez v1, :cond_3

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    .line 441
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v1

    const/4 v3, 0x1

    if-nez v1, :cond_2

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v1, v3}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v1

    if-nez v1, :cond_2

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqWanted(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    .line 442
    invoke-static {v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceWanted(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 443
    :cond_2
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v1

    sget-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v2

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->startStandalone(ZZ)Z

    .line 445
    :cond_3
    :goto_0
    monitor-exit v0

    .line 446
    return-void

    .line 435
    :cond_4
    :goto_1
    monitor-exit v0

    return-void

    .line 445
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static serviceAttached(Landroid/content/Context;)V
    .locals 2

    .line 603
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 604
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    const/4 v1, 0x1

    sput-boolean v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->serviceReady:Z

    .line 607
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 610
    :try_start_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->serviceAttached(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 611
    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v0, "JMGO_COMFORT_DSP"

    const-string v1, "NATIVE_AVC_ATTACH_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 614
    :goto_0
    return-void

    .line 607
    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public static serviceDetached()V
    .locals 5

    .line 617
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 618
    if-eqz v1, :cond_0

    .line 619
    :try_start_1
    invoke-static {v1}, Lcom/jmgo/setting/recovery/DurableAiAudio;->onServiceDetached(Landroid/content/Context;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 620
    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "JMGO_COMFORT_DSP"

    const-string v2, "AIVS_SERVICE_DETACH_RESTORE_FAILED"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 622
    :cond_0
    :goto_0
    :try_start_2
    invoke-static {}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->serviceDetached()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 623
    goto :goto_1

    :catchall_1
    move-exception v0

    const-string v1, "JMGO_COMFORT_DSP"

    const-string v2, "NATIVE_AVC_DETACH_FAILED"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 624
    :goto_1
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 625
    const/4 v0, 0x0

    :try_start_3
    sput-boolean v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->serviceReady:Z

    .line 626
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->releaseStandalone()V

    .line 627
    sget-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz v2, :cond_1

    sget-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    sget-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-ne v2, v3, :cond_1

    sget-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    invoke-static {v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->restoreEq(Landroid/media/audiofx/DynamicsProcessing;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 628
    const-string v2, "JMGO_COMFORT_DSP"

    const-string v3, "EQ_SERVICE_DETACH_RESTORE_UNVERIFIED"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 629
    :cond_1
    sget-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz v2, :cond_2

    sget-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    sget-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-ne v2, v3, :cond_2

    sget-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    invoke-static {v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceRestore(Landroid/media/audiofx/DynamicsProcessing;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 630
    const-string v2, "JMGO_COMFORT_DSP"

    const-string v3, "VOICE_SERVICE_DETACH_RESTORE_UNVERIFIED"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 631
    :cond_2
    sget-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    sget-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    if-eqz v2, :cond_3

    sget-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    iget-object v2, v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->effect:Landroid/media/audiofx/DynamicsProcessing;

    sget-object v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-ne v2, v4, :cond_3

    .line 632
    sget-object v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    sget-object v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    invoke-static {v2, v4}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->restoreStages(Landroid/media/audiofx/DynamicsProcessing;Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;)Z

    .line 633
    sput-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    .line 635
    :cond_3
    sput-boolean v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->nightActive:Z

    sput-boolean v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speechActive:Z

    .line 636
    sput-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    sput-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOriginal:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    sput-boolean v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqActive:Z

    .line 637
    sput-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    sput-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqBefore:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    sput-boolean v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqActive:Z

    .line 638
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->stopWatcher()V

    sput-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->audio:Landroid/media/AudioManager;

    sput-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    sput-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    .line 639
    monitor-exit v1

    .line 640
    return-void

    .line 639
    :catchall_2
    move-exception v0

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw v0

    .line 617
    :catchall_3
    move-exception v1

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    throw v1
.end method

.method public static setEnabled(Landroid/content/Context;Z)Z
    .locals 1

    .line 719
    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->change(Landroid/content/Context;ZZ)Z

    move-result p0

    return p0
.end method

.method public static setEqEnabled(Landroid/content/Context;Z[I)Z
    .locals 5

    .line 576
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 577
    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p1, :cond_2

    .line 578
    :try_start_0
    sget-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz p1, :cond_0

    sget-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqOwner:Landroid/media/audiofx/DynamicsProcessing;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->restoreEq(Landroid/media/audiofx/DynamicsProcessing;)Z

    move-result p1

    if-nez p1, :cond_0

    monitor-exit v0

    return v3

    .line 579
    :cond_0
    sget-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz p1, :cond_1

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result p0

    if-nez p0, :cond_1

    sget-boolean p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqActive:Z

    if-nez p0, :cond_1

    .line 580
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->releaseStandalone()V

    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->stopWatcher()V

    sput-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->audio:Landroid/media/AudioManager;

    .line 582
    :cond_1
    monitor-exit v0

    return v2

    .line 584
    :cond_2
    sget-boolean p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->serviceReady:Z

    if-eqz p1, :cond_8

    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speakerOnly(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_1

    .line 585
    :cond_3
    sget-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz p1, :cond_4

    sget-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    goto :goto_0

    :cond_4
    sget-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    .line 586
    :goto_0
    if-nez p1, :cond_6

    .line 587
    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result p1

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v4

    invoke-static {p1, v4}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->startStandalone(ZZ)Z

    move-result p1

    if-nez p1, :cond_5

    monitor-exit v0

    return v3

    .line 588
    :cond_5
    sget-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    .line 590
    :cond_6
    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->programEq(Landroid/media/audiofx/DynamicsProcessing;[I)Z

    move-result p1

    .line 591
    if-nez p1, :cond_7

    sget-object p2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz p2, :cond_7

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result p2

    if-nez p2, :cond_7

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result p0

    if-nez p0, :cond_7

    sget-boolean p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqActive:Z

    if-nez p0, :cond_7

    .line 592
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->releaseStandalone()V

    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->stopWatcher()V

    sput-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->audio:Landroid/media/AudioManager;

    .line 593
    :cond_7
    monitor-exit v0

    return p1

    .line 584
    :cond_8
    :goto_1
    monitor-exit v0

    return v3

    .line 594
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static setPresenceEnabled(Landroid/content/Context;Z)Z
    .locals 4

    .line 242
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 243
    const/4 v1, 0x0

    if-nez p0, :cond_0

    :try_start_0
    monitor-exit v0

    return v1

    .line 266
    :catchall_0
    move-exception p0

    goto/16 :goto_2

    .line 244
    :cond_0
    if-nez p1, :cond_3

    .line 245
    sget-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz p1, :cond_1

    sget-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceRestore(Landroid/media/audiofx/DynamicsProcessing;)Z

    move-result p1

    if-nez p1, :cond_1

    monitor-exit v0

    return v1

    .line 246
    :cond_1
    const-string p1, "jmgo_speech_presence_v2"

    invoke-virtual {p0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 247
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "enabled"

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    .line 248
    sget-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz p1, :cond_2

    sget-boolean p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqActive:Z

    if-nez p1, :cond_2

    sget-boolean p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->nightActive:Z

    if-nez p1, :cond_2

    sget-boolean p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speechActive:Z

    if-nez p1, :cond_2

    .line 249
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->releaseStandalone()V

    .line 250
    :cond_2
    monitor-exit v0

    return p0

    .line 252
    :cond_3
    sget-boolean p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->serviceReady:Z

    if-eqz p1, :cond_a

    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speakerOnly(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_1

    .line 253
    :cond_4
    sget-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz p1, :cond_5

    sget-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    goto :goto_0

    :cond_5
    sget-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    .line 254
    :goto_0
    const/4 v2, 0x1

    if-nez p1, :cond_7

    .line 255
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result p1

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->wanted(Landroid/content/Context;Z)Z

    move-result v3

    invoke-static {p1, v3}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->startStandalone(ZZ)Z

    move-result p1

    if-nez p1, :cond_6

    monitor-exit v0

    return v1

    .line 256
    :cond_6
    sget-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    .line 258
    :cond_7
    invoke-static {p1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceProgram(Landroid/media/audiofx/DynamicsProcessing;)Z

    move-result v3

    if-nez v3, :cond_8

    monitor-exit v0

    return v1

    .line 259
    :cond_8
    const-string v3, "jmgo_speech_presence_v2"

    invoke-virtual {p0, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 260
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v3, "enabled"

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    .line 261
    if-nez p0, :cond_9

    .line 262
    invoke-static {p1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceRestore(Landroid/media/audiofx/DynamicsProcessing;)Z

    .line 263
    monitor-exit v0

    return v1

    .line 265
    :cond_9
    monitor-exit v0

    return v2

    .line 252
    :cond_a
    :goto_1
    monitor-exit v0

    return v1

    .line 266
    :goto_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static setSpeechEnabled(Landroid/content/Context;Z)Z
    .locals 1

    .line 722
    const/4 v0, 0x1

    invoke-static {p0, v0, p1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->change(Landroid/content/Context;ZZ)Z

    move-result p0

    return p0
.end method

.method private static speakerOnly(Landroid/content/Context;)Z
    .locals 7

    .line 74
    const/4 v0, 0x0

    if-eqz p0, :cond_7

    const-string v1, "KD11CN"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 76
    :cond_0
    :try_start_0
    const-string v1, "audio"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 77
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/media/AudioManager;->isBluetoothA2dpOn()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {p0}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result v1

    if-nez v1, :cond_6

    .line 78
    invoke-virtual {p0}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_3

    .line 79
    :cond_1
    nop

    .line 80
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object p0

    array-length v2, p0

    move v3, v0

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_5

    aget-object v5, p0, v3

    .line 81
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    if-ne v5, v1, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    .line 83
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

    const/16 v6, 0xb

    if-eq v5, v6, :cond_4

    const/16 v6, 0x16

    if-eq v5, v6, :cond_4

    const/16 v6, 0xc

    if-eq v5, v6, :cond_4

    const/4 v6, 0x3

    if-eq v5, v6, :cond_4

    const/4 v6, 0x4

    if-ne v5, v6, :cond_3

    goto :goto_2

    .line 80
    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 91
    :cond_4
    :goto_2
    return v0

    .line 93
    :cond_5
    return v4

    .line 78
    :cond_6
    :goto_3
    return v0

    .line 94
    :catchall_0
    move-exception p0

    const-string v1, "JMGO_COMFORT_DSP"

    const-string v2, "ROUTE_QUERY_FAILED"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0

    .line 74
    :cond_7
    :goto_4
    return v0
.end method

.method public static speechEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 130
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_0
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->actual(Landroid/content/Context;Z)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static speechSupported(Landroid/content/Context;)Z
    .locals 2

    .line 110
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 111
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->serviceReady:Z

    if-eqz v1, :cond_3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speakerOnly(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 112
    :cond_0
    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    const/4 v1, 0x1

    if-eqz p0, :cond_1

    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->configured(Landroid/media/audiofx/DynamicsProcessing;Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 113
    :cond_1
    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz p0, :cond_2

    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->configured(Landroid/media/audiofx/DynamicsProcessing;Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 115
    :cond_2
    monitor-exit v0

    return v1

    .line 111
    :cond_3
    :goto_0
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 116
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static startStandalone(ZZ)Z
    .locals 5

    .line 449
    const-string v0, "JMGO_COMFORT_DSP"

    sget-boolean v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->serviceReady:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    if-eqz v1, :cond_a

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->fine:Landroid/media/audiofx/DynamicsProcessing;

    if-nez v1, :cond_a

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speakerOnly(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 451
    :cond_0
    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz v1, :cond_1

    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    invoke-static {v0, p0, p1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->program(Landroid/media/audiofx/DynamicsProcessing;ZZ)Z

    move-result p0

    return p0

    .line 452
    :cond_1
    nop

    .line 454
    const/4 v1, 0x0

    :try_start_0
    new-instance v3, Landroid/media/audiofx/DynamicsProcessing;

    invoke-direct {v3, v2}, Landroid/media/audiofx/DynamicsProcessing;-><init>(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 455
    :try_start_1
    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing;->getEnabled()Z

    move-result v4

    if-nez v4, :cond_7

    invoke-static {v3, p1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->configured(Landroid/media/audiofx/DynamicsProcessing;Z)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    .line 459
    :cond_2
    invoke-static {v3, p0, p1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->program(Landroid/media/audiofx/DynamicsProcessing;ZZ)Z

    move-result p0

    if-nez p0, :cond_3

    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing;->release()V

    sput-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    return v2

    .line 460
    :cond_3
    const/4 p0, 0x1

    invoke-virtual {v3, p0}, Landroid/media/audiofx/DynamicsProcessing;->setEnabled(Z)I

    .line 461
    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing;->getEnabled()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing;->hasControl()Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    .line 466
    :cond_4
    sput-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->standalone:Landroid/media/audiofx/DynamicsProcessing;

    .line 467
    invoke-static {v3}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->restoreEqPreferenceOn(Landroid/media/audiofx/DynamicsProcessing;)V

    .line 468
    invoke-static {v3}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->restoreVoicePreferenceOn(Landroid/media/audiofx/DynamicsProcessing;)V

    .line 469
    sget-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->owner:Landroid/content/Context;

    const-string v4, "audio"

    invoke-virtual {p1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    sput-object p1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->audio:Landroid/media/AudioManager;

    .line 470
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->ensureWatcher()V

    .line 471
    const-string p1, "COMFORT_STANDALONE_STARTED"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 472
    return p0

    .line 462
    :cond_5
    :goto_0
    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    if-eqz p0, :cond_6

    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    invoke-static {v3, p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->restoreStages(Landroid/media/audiofx/DynamicsProcessing;Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;)Z

    .line 463
    :cond_6
    sput-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    sput-boolean v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->nightActive:Z

    sput-boolean v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speechActive:Z

    .line 464
    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing;->release()V

    return v2

    .line 456
    :cond_7
    :goto_1
    const-string p0, "GLOBAL_DSP_NOT_AVAILABLE"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return v2

    .line 473
    :catchall_0
    move-exception p0

    goto :goto_2

    :catchall_1
    move-exception p0

    move-object v3, v1

    .line 474
    :goto_2
    const-string p1, "STANDALONE_FAILED"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 475
    if-eqz v3, :cond_9

    .line 476
    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    if-eqz p0, :cond_8

    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    iget-object p0, p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->effect:Landroid/media/audiofx/DynamicsProcessing;

    if-ne p0, v3, :cond_8

    .line 477
    sget-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    invoke-static {v3, p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->restoreStages(Landroid/media/audiofx/DynamicsProcessing;Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;)Z

    .line 478
    :cond_8
    sput-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->original:Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;

    sput-boolean v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->nightActive:Z

    sput-boolean v2, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speechActive:Z

    .line 479
    :try_start_2
    invoke-virtual {v3, v2}, Landroid/media/audiofx/DynamicsProcessing;->setEnabled(Z)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p0

    .line 480
    :goto_3
    :try_start_3
    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing;->release()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p0

    .line 482
    :cond_9
    :goto_4
    return v2

    .line 450
    :cond_a
    :goto_5
    return v2
.end method

.method private static stopWatcher()V
    .locals 3

    .line 420
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->audio:Landroid/media/AudioManager;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->deviceCallback:Landroid/media/AudioDeviceCallback;

    if-eqz v0, :cond_0

    .line 421
    :try_start_0
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->audio:Landroid/media/AudioManager;

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->deviceCallback:Landroid/media/AudioDeviceCallback;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->unregisterAudioDeviceCallback(Landroid/media/AudioDeviceCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 422
    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "JMGO_COMFORT_DSP"

    const-string v2, "WATCHER_STOP_FAILED"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 423
    :cond_0
    :goto_0
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->deviceCallback:Landroid/media/AudioDeviceCallback;

    .line 424
    return-void
.end method

.method public static supported(Landroid/content/Context;)Z
    .locals 2

    .line 107
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->serviceReady:Z

    if-eqz v1, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speakerOnly(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static voiceCapable(Landroid/media/audiofx/DynamicsProcessing;)Z
    .locals 3

    .line 151
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 153
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing;->getConfig()Landroid/media/audiofx/DynamicsProcessing$Config;

    move-result-object v1

    .line 154
    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing;->hasControl()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Landroid/media/audiofx/DynamicsProcessing;->getChannelCount()I

    move-result p0

    const/4 v2, 0x2

    if-ne p0, v2, :cond_1

    if-eqz v1, :cond_1

    .line 155
    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing$Config;->isPostEqInUse()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v1}, Landroid/media/audiofx/DynamicsProcessing$Config;->getPostEqBandCount()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x6

    if-ne p0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 154
    :goto_0
    return v0

    .line 156
    :catchall_0
    move-exception p0

    const-string v1, "JMGO_COMFORT_DSP"

    const-string v2, "VOICE_POSTEQ_CAPABILITY_FAIL"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private static voiceProgram(Landroid/media/audiofx/DynamicsProcessing;)Z
    .locals 12

    .line 197
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceCapable(Landroid/media/audiofx/DynamicsProcessing;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 198
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    if-eq v0, p0, :cond_1

    return v1

    .line 199
    :cond_1
    const/4 v0, 0x2

    new-array v2, v0, [Landroid/media/audiofx/DynamicsProcessing$Eq;

    .line 200
    sget-boolean v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqActive:Z

    .line 202
    move v4, v1

    :goto_0
    const-string v5, "JMGO_COMFORT_DSP"

    if-ge v4, v0, :cond_2

    .line 203
    :try_start_0
    new-instance v6, Landroid/media/audiofx/DynamicsProcessing$Eq;

    invoke-virtual {p0, v4}, Landroid/media/audiofx/DynamicsProcessing;->getPostEqByChannelIndex(I)Landroid/media/audiofx/DynamicsProcessing$Eq;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/media/audiofx/DynamicsProcessing$Eq;-><init>(Landroid/media/audiofx/DynamicsProcessing$Eq;)V

    aput-object v6, v2, v4

    .line 202
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 204
    :cond_2
    sget-object v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqBefore:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    const/4 v6, 0x1

    if-nez v4, :cond_3

    .line 205
    new-array v4, v0, [Landroid/media/audiofx/DynamicsProcessing$Eq;

    new-instance v7, Landroid/media/audiofx/DynamicsProcessing$Eq;

    aget-object v8, v2, v1

    invoke-direct {v7, v8}, Landroid/media/audiofx/DynamicsProcessing$Eq;-><init>(Landroid/media/audiofx/DynamicsProcessing$Eq;)V

    aput-object v7, v4, v1

    new-instance v7, Landroid/media/audiofx/DynamicsProcessing$Eq;

    aget-object v8, v2, v6

    invoke-direct {v7, v8}, Landroid/media/audiofx/DynamicsProcessing$Eq;-><init>(Landroid/media/audiofx/DynamicsProcessing$Eq;)V

    aput-object v7, v4, v6

    sput-object v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqBefore:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    .line 207
    sput-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    .line 209
    :cond_3
    move v4, v1

    :goto_1
    if-ge v4, v0, :cond_6

    .line 210
    new-instance v7, Landroid/media/audiofx/DynamicsProcessing$Eq;

    sget-object v8, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqBefore:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    aget-object v8, v8, v4

    invoke-direct {v7, v8}, Landroid/media/audiofx/DynamicsProcessing$Eq;-><init>(Landroid/media/audiofx/DynamicsProcessing$Eq;)V

    .line 211
    invoke-virtual {v7, v6}, Landroid/media/audiofx/DynamicsProcessing$Eq;->setEnabled(Z)V

    .line 212
    move v8, v1

    :goto_2
    const/4 v9, 0x6

    if-ge v8, v9, :cond_4

    .line 213
    new-instance v9, Landroid/media/audiofx/DynamicsProcessing$EqBand;

    .line 214
    invoke-virtual {v7, v8}, Landroid/media/audiofx/DynamicsProcessing$Eq;->getBand(I)Landroid/media/audiofx/DynamicsProcessing$EqBand;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/media/audiofx/DynamicsProcessing$EqBand;-><init>(Landroid/media/audiofx/DynamicsProcessing$EqBand;)V

    .line 215
    invoke-virtual {v9, v6}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->setEnabled(Z)V

    .line 217
    nop

    .line 218
    invoke-virtual {v9}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->getGain()F

    move-result v10

    sget-object v11, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->VOICE_ATTENUATION:[F

    aget v11, v11, v8

    add-float/2addr v10, v11

    const/high16 v11, 0x41700000    # 15.0f

    invoke-static {v11, v10}, Ljava/lang/Math;->min(FF)F

    move-result v10

    .line 217
    const/high16 v11, -0x3e900000    # -15.0f

    invoke-static {v11, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-virtual {v9, v10}, Landroid/media/audiofx/DynamicsProcessing$EqBand;->setGain(F)V

    .line 219
    invoke-virtual {v7, v8, v9}, Landroid/media/audiofx/DynamicsProcessing$Eq;->setBand(ILandroid/media/audiofx/DynamicsProcessing$EqBand;)V

    .line 212
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 221
    :cond_4
    invoke-virtual {p0, v4, v7}, Landroid/media/audiofx/DynamicsProcessing;->setPostEqByChannelIndex(ILandroid/media/audiofx/DynamicsProcessing$Eq;)V

    .line 222
    invoke-virtual {p0, v4}, Landroid/media/audiofx/DynamicsProcessing;->getPostEqByChannelIndex(I)Landroid/media/audiofx/DynamicsProcessing$Eq;

    move-result-object v8

    invoke-static {v8, v7}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->equalVoiceEq(Landroid/media/audiofx/DynamicsProcessing$Eq;Landroid/media/audiofx/DynamicsProcessing$Eq;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 209
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 223
    :cond_5
    new-instance v4, Ljava/lang/IllegalStateException;

    const-string v6, "VOICE_POSTEQ_READBACK"

    invoke-direct {v4, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 225
    :cond_6
    sput-boolean v6, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqActive:Z

    .line 226
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "VOICE_PRESENCE_POSTEQ_APPLIED sharedDsp=true notSourceSeparation=true reductions="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v7, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->VOICE_ATTENUATION:[F

    .line 228
    invoke-static {v7}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 226
    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 229
    return v6

    .line 230
    :catchall_0
    move-exception v4

    .line 231
    const-string v6, "VOICE_POSTEQ_APPLY_FAILED"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 232
    move v4, v1

    :goto_3
    if-ge v4, v0, :cond_8

    .line 233
    aget-object v6, v2, v4

    if-nez v6, :cond_7

    goto :goto_4

    .line 234
    :cond_7
    :try_start_1
    aget-object v6, v2, v4

    invoke-virtual {p0, v4, v6}, Landroid/media/audiofx/DynamicsProcessing;->setPostEqByChannelIndex(ILandroid/media/audiofx/DynamicsProcessing$Eq;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 235
    goto :goto_4

    :catchall_1
    move-exception v6

    const-string v7, "VOICE_ROLLBACK_FAILED"

    invoke-static {v5, v7, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 232
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 237
    :cond_8
    if-nez v3, :cond_9

    const/4 p0, 0x0

    sput-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    sput-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqBefore:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    sput-boolean v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqActive:Z

    .line 238
    :cond_9
    return v1
.end method

.method private static voiceRestore(Landroid/media/audiofx/DynamicsProcessing;)Z
    .locals 5

    .line 184
    const/4 v0, 0x1

    if-eqz p0, :cond_4

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    if-ne v1, p0, :cond_4

    sget-object v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqBefore:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    if-nez v1, :cond_0

    goto :goto_2

    .line 185
    :cond_0
    nop

    .line 186
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_2

    .line 188
    :try_start_0
    sget-object v3, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqBefore:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    aget-object v3, v3, v2

    invoke-virtual {p0, v2, v3}, Landroid/media/audiofx/DynamicsProcessing;->setPostEqByChannelIndex(ILandroid/media/audiofx/DynamicsProcessing$Eq;)V

    .line 189
    invoke-virtual {p0, v2}, Landroid/media/audiofx/DynamicsProcessing;->getPostEqByChannelIndex(I)Landroid/media/audiofx/DynamicsProcessing$Eq;

    move-result-object v3

    sget-object v4, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqBefore:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    aget-object v4, v4, v2

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->equalVoiceEq(Landroid/media/audiofx/DynamicsProcessing$Eq;Landroid/media/audiofx/DynamicsProcessing$Eq;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 191
    goto :goto_1

    .line 190
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v3, "VOICE_RESTORE_READBACK"

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 191
    :catchall_0
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "VOICE_RESTORE_FAILED channel="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "JMGO_COMFORT_DSP"

    invoke-static {v4, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v0, v1

    .line 186
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 193
    :cond_2
    if-eqz v0, :cond_3

    const/4 p0, 0x0

    sput-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqOwner:Landroid/media/audiofx/DynamicsProcessing;

    sput-object p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqBefore:[Landroid/media/audiofx/DynamicsProcessing$Eq;

    sput-boolean v1, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->voiceEqActive:Z

    .line 194
    :cond_3
    return v0

    .line 184
    :cond_4
    :goto_2
    return v0
.end method

.method private static voiceWanted(Landroid/content/Context;)Z
    .locals 2

    .line 147
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    const-string v1, "jmgo_speech_presence_v2"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 148
    const-string v1, "enabled"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 147
    :goto_0
    return v0
.end method

.method private static wanted(Landroid/content/Context;Z)Z
    .locals 1

    .line 70
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->prefs(Landroid/content/Context;Z)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string p1, "enabled"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method
