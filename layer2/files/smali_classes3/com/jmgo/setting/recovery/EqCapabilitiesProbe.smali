.class public final Lcom/jmgo/setting/recovery/EqCapabilitiesProbe;
.super Ljava/lang/Object;
.source "EqCapabilitiesProbe.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "JMGO_EQ_CAPS"

.field private static volatile done:Z

.field private static volatile running:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/EqCapabilitiesProbe;->running:Z

    .line 18
    sput-boolean v0, Lcom/jmgo/setting/recovery/EqCapabilitiesProbe;->done:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onSoundPage$0(Landroid/content/Context;)V
    .locals 14

    .line 25
    const-string v0, "RELEASE_FAILED"

    const-string v1, "JMGO_EQ_CAPS"

    .line 27
    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_0
    const-string v4, "audio"

    invoke-virtual {p0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 28
    if-nez p0, :cond_0

    const-string p0, "NO_AUDIO_MANAGER"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 74
    nop

    .line 77
    sput-boolean v2, Lcom/jmgo/setting/recovery/EqCapabilitiesProbe;->running:Z

    .line 28
    return-void

    .line 29
    :cond_0
    nop

    .line 30
    const/4 v4, 0x2

    :try_start_1
    invoke-virtual {p0, v4}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object v5

    array-length v6, v5

    move v7, v2

    move v8, v7

    move v9, v8

    :goto_0
    const/4 v10, 0x1

    if-ge v7, v6, :cond_4

    aget-object v11, v5, v7

    .line 31
    invoke-virtual {v11}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v12

    if-ne v12, v4, :cond_1

    move v8, v10

    goto :goto_1

    .line 32
    :cond_1
    invoke-virtual {v11}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v12

    const/16 v13, 0x9

    if-eq v12, v13, :cond_2

    .line 33
    invoke-virtual {v11}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v12

    const/16 v13, 0xa

    if-eq v12, v13, :cond_2

    .line 34
    invoke-virtual {v11}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v12

    const/16 v13, 0x1d

    if-eq v12, v13, :cond_2

    .line 35
    invoke-virtual {v11}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v12

    const/16 v13, 0x8

    if-eq v12, v13, :cond_2

    .line 36
    invoke-virtual {v11}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v12

    const/16 v13, 0xb

    if-eq v12, v13, :cond_2

    .line 37
    invoke-virtual {v11}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v11

    const/16 v12, 0x16

    if-ne v11, v12, :cond_3

    :cond_2
    move v9, v10

    .line 30
    :cond_3
    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 41
    :cond_4
    if-eqz v8, :cond_8

    if-eqz v9, :cond_5

    goto/16 :goto_6

    .line 45
    :cond_5
    new-instance v4, Landroid/media/audiofx/Equalizer;

    invoke-direct {v4, v2, v2}, Landroid/media/audiofx/Equalizer;-><init>(II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 46
    :try_start_2
    invoke-virtual {v4}, Landroid/media/audiofx/Equalizer;->hasControl()Z

    move-result v3

    invoke-virtual {v4}, Landroid/media/audiofx/Equalizer;->getEnabled()Z

    move-result v5

    .line 47
    invoke-virtual {v4}, Landroid/media/audiofx/Equalizer;->getNumberOfBands()S

    move-result v6

    .line 48
    invoke-virtual {v4}, Landroid/media/audiofx/Equalizer;->getBandLevelRange()[S

    move-result-object v7

    .line 49
    invoke-virtual {v4}, Landroid/media/audiofx/Equalizer;->getNumberOfPresets()S

    move-result v8

    .line 50
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "READ_ONLY_BEGIN bands="

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " enabled="

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, " hasControl="

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " rangeMb="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-short v5, v7, v2

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ":"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-short v5, v7, v10

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " presets="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " musicActive="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 52
    invoke-virtual {p0}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 50
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 53
    move p0, v2

    :goto_2
    if-ge p0, v6, :cond_6

    const/16 v3, 0x20

    if-ge p0, v3, :cond_6

    .line 55
    :try_start_3
    invoke-virtual {v4, p0}, Landroid/media/audiofx/Equalizer;->getCenterFreq(S)I

    move-result v3

    .line 56
    invoke-virtual {v4, p0}, Landroid/media/audiofx/Equalizer;->getBandFreqRange(S)[I

    move-result-object v5

    .line 57
    invoke-virtual {v4, p0}, Landroid/media/audiofx/Equalizer;->getBandLevel(S)S

    move-result v7

    .line 58
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "BAND index="

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " center_mHz="

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v9, " lower_mHz="

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v9, v5, v2

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v9, " upper_mHz="

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v5, v5, v10

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " level_mB="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 63
    goto :goto_3

    .line 61
    :catchall_0
    move-exception v3

    .line 62
    :try_start_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "BAND_READ_FAILED i="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 53
    :goto_3
    add-int/lit8 p0, p0, 0x1

    int-to-short p0, p0

    goto :goto_2

    .line 65
    :cond_6
    move p0, v2

    :goto_4
    if-ge p0, v8, :cond_7

    const/16 v3, 0x18

    if-ge p0, v3, :cond_7

    .line 66
    :try_start_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "OEM_PRESET i="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " name="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v4, p0}, Landroid/media/audiofx/Equalizer;->getPresetName(S)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_5

    .line 67
    :catchall_1
    move-exception v3

    :try_start_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PRESET_NAME_ERROR i="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_5
    nop

    .line 65
    add-int/lit8 p0, p0, 0x1

    int-to-short p0, p0

    goto :goto_4

    .line 69
    :cond_7
    const-string p0, "READ_ONLY_DONE modified=false"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    sput-boolean v10, Lcom/jmgo/setting/recovery/EqCapabilitiesProbe;->done:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 74
    :try_start_7
    invoke-virtual {v4}, Landroid/media/audiofx/Equalizer;->release()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_8

    :catchall_2
    move-exception p0

    goto :goto_9

    .line 71
    :catchall_3
    move-exception p0

    move-object v3, v4

    goto :goto_7

    .line 42
    :cond_8
    :goto_6
    :try_start_8
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SKIP_EXTERNAL_ROUTE speaker="

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " other="

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 74
    nop

    .line 77
    sput-boolean v2, Lcom/jmgo/setting/recovery/EqCapabilitiesProbe;->running:Z

    .line 43
    return-void

    .line 71
    :catchall_4
    move-exception p0

    .line 72
    :goto_7
    :try_start_9
    const-string v4, "READ_ONLY_FAILED"

    invoke-static {v1, v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 74
    if-eqz v3, :cond_9

    :try_start_a
    invoke-virtual {v3}, Landroid/media/audiofx/Equalizer;->release()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 76
    :goto_8
    goto :goto_a

    .line 74
    :catchall_5
    move-exception p0

    .line 75
    :goto_9
    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 77
    :cond_9
    :goto_a
    sput-boolean v2, Lcom/jmgo/setting/recovery/EqCapabilitiesProbe;->running:Z

    .line 78
    nop

    .line 79
    return-void

    .line 74
    :catchall_6
    move-exception p0

    if-eqz v3, :cond_a

    :try_start_b
    invoke-virtual {v3}, Landroid/media/audiofx/Equalizer;->release()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    .line 76
    goto :goto_b

    .line 74
    :catchall_7
    move-exception v3

    .line 75
    invoke-static {v1, v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 77
    :cond_a
    :goto_b
    sput-boolean v2, Lcom/jmgo/setting/recovery/EqCapabilitiesProbe;->running:Z

    .line 78
    throw p0
.end method

.method public static declared-synchronized onSoundPage(Landroid/view/View;)V
    .locals 3

    const-class v0, Lcom/jmgo/setting/recovery/EqCapabilitiesProbe;

    monitor-enter v0

    .line 21
    if-eqz p0, :cond_1

    :try_start_0
    const-string v1, "KD11CN"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-boolean v1, Lcom/jmgo/setting/recovery/EqCapabilitiesProbe;->running:Z

    if-nez v1, :cond_1

    sget-boolean v1, Lcom/jmgo/setting/recovery/EqCapabilitiesProbe;->done:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 22
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 23
    const/4 v1, 0x1

    sput-boolean v1, Lcom/jmgo/setting/recovery/EqCapabilitiesProbe;->running:Z

    .line 24
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/jmgo/setting/recovery/EqCapabilitiesProbe$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/recovery/EqCapabilitiesProbe$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    const-string p0, "jmgo-eq-readonly"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 79
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    monitor-exit v0

    return-void

    .line 20
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 21
    :cond_1
    :goto_0
    monitor-exit v0

    return-void
.end method
