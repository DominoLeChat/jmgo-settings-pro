.class public final Lcom/jmgo/setting/recovery/SoundShortcutActions;
.super Ljava/lang/Object;
.source "SoundShortcutActions.java"


# static fields
.field private static final BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "JMGO_SOUND_SHORTCUTS"

.field private static pendingAdvanced:Ljava/lang/String;

.field private static pendingAt:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/SoundShortcutActions;->MAIN:Landroid/os/Handler;

    .line 16
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/jmgo/setting/recovery/SoundShortcutActions;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static advanced(Landroid/content/Context;Ljava/lang/String;)V
    .locals 7

    .line 48
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 49
    sget-object v0, Lcom/jmgo/setting/recovery/SoundShortcutActions;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/SoundShortcutActions$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/SoundShortcutActions$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 51
    :cond_0
    const-class v0, Lcom/jmgo/setting/recovery/SoundShortcutActions;

    monitor-enter v0

    .line 52
    :try_start_0
    sput-object p1, Lcom/jmgo/setting/recovery/SoundShortcutActions;->pendingAdvanced:Ljava/lang/String;

    .line 53
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sput-wide v1, Lcom/jmgo/setting/recovery/SoundShortcutActions;->pendingAt:J

    .line 54
    const-string v1, "sound_shortcut"

    const-string v2, "requested"

    invoke-static {p0, v1, p1, v2}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 59
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->maybeOpenPending()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 61
    :cond_1
    :try_start_1
    const-string v0, "audio.ai.soundpage"

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->invoke(Landroid/content/Context;Landroid/app/Dialog;Ljava/lang/String;)V

    .line 62
    const-string v0, "JMGO_SOUND_SHORTCUTS"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ADVANCED_ROUTE "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    const/16 v0, 0xce4

    const/16 v1, 0x15e

    const/16 v2, 0x2ee

    const/16 v3, 0x4e2

    const/16 v4, 0x866

    filled-new-array {v1, v2, v3, v4, v0}, [I

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x5

    if-ge v1, v2, :cond_2

    aget v2, v0, v1

    .line 64
    sget-object v3, Lcom/jmgo/setting/recovery/SoundShortcutActions;->MAIN:Landroid/os/Handler;

    new-instance v4, Lcom/jmgo/setting/recovery/SoundShortcutActions$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lcom/jmgo/setting/recovery/SoundShortcutActions$$ExternalSyntheticLambda1;-><init>()V

    int-to-long v5, v2

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 63
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 68
    :cond_2
    goto :goto_1

    .line 65
    :catchall_0
    move-exception v0

    .line 66
    const-string v1, "JMGO_SOUND_SHORTCUTS"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ADVANCED_ROUTE_FAILED "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 67
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s797:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->feedback(Landroid/content/Context;Ljava/lang/String;)V

    .line 69
    :goto_1
    return-void

    .line 55
    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public static claimAdvanced()Ljava/lang/String;
    .locals 7

    .line 40
    const-class v0, Lcom/jmgo/setting/recovery/SoundShortcutActions;

    monitor-enter v0

    .line 41
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/SoundShortcutActions;->pendingAdvanced:Ljava/lang/String;

    .line 42
    const/4 v2, 0x0

    sput-object v2, Lcom/jmgo/setting/recovery/SoundShortcutActions;->pendingAdvanced:Ljava/lang/String;

    .line 43
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sget-wide v5, Lcom/jmgo/setting/recovery/SoundShortcutActions;->pendingAt:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x2710

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    monitor-exit v0

    return-object v2

    .line 44
    :cond_0
    monitor-exit v0

    return-object v1

    .line 45
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static dispatch(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    .line 110
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 111
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    sparse-switch v1, :sswitch_data_0

    :cond_1
    goto :goto_0

    :sswitch_0
    const-string v1, "SOUND_FINE_ADVANCED"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x5

    goto :goto_1

    :sswitch_1
    const-string v1, "SOUND_EQ_ADVANCED"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x3

    goto :goto_1

    :sswitch_2
    const-string v1, "SOUND_PRESETS_ADVANCED"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x4

    goto :goto_1

    :sswitch_3
    const-string v1, "SOUND_NIGHT_ADVANCED"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    goto :goto_1

    :sswitch_4
    const-string v1, "SOUND_SEPARATION_ADVANCED"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v0

    goto :goto_1

    :sswitch_5
    const-string v1, "SOUND_DIALOGUE_ADVANCED"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_1

    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 119
    const-string v1, "MEMC_CYCLE"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 120
    sget-object p1, Lcom/jmgo/setting/recovery/SoundShortcutActions;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/jmgo/setting/recovery/SoundShortcutActions$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/SoundShortcutActions$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 121
    return v2

    .line 117
    :pswitch_0
    const-string p1, "fine"

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->advanced(Landroid/content/Context;Ljava/lang/String;)V

    return v2

    .line 116
    :pswitch_1
    const-string p1, "presets"

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->advanced(Landroid/content/Context;Ljava/lang/String;)V

    return v2

    .line 115
    :pswitch_2
    const-string p1, "eq"

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->advanced(Landroid/content/Context;Ljava/lang/String;)V

    return v2

    .line 114
    :pswitch_3
    const-string p1, "night"

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->advanced(Landroid/content/Context;Ljava/lang/String;)V

    return v2

    .line 113
    :pswitch_4
    const-string p1, "dialogue"

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->advanced(Landroid/content/Context;Ljava/lang/String;)V

    return v2

    .line 112
    :pswitch_5
    const-string p1, "separation"

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->advanced(Landroid/content/Context;Ljava/lang/String;)V

    return v2

    .line 123
    :cond_2
    const-string v1, "SOUND_"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    .line 124
    :cond_3
    sget-object v1, Lcom/jmgo/setting/recovery/SoundShortcutActions;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_4

    .line 125
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "REJECT_CONCURRENT_ACTION "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_SOUND_SHORTCUTS"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    return v2

    .line 129
    :cond_4
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/jmgo/setting/recovery/SoundShortcutActions$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1, p0}, Lcom/jmgo/setting/recovery/SoundShortcutActions$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    const-string p0, "jmgo-sound-quick-action"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 204
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 205
    return v2

    .line 110
    :cond_5
    :goto_2
    return v0

    :sswitch_data_0
    .sparse-switch
        -0x6d42b0a7 -> :sswitch_5
        -0x4de26655 -> :sswitch_4
        -0x4ac32a27 -> :sswitch_3
        -0x20f31003 -> :sswitch_2
        0x1651c305 -> :sswitch_1
        0x31d941b7 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static executeLeaf(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 90
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    const-string v1, "audio.ai."

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 92
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :cond_1
    goto/16 :goto_0

    :sswitch_0
    const-string v1, "audio.ai.eq.advanced"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x9

    goto/16 :goto_1

    :sswitch_1
    const-string v1, "audio.ai.voice.advanced"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x6

    goto/16 :goto_1

    :sswitch_2
    const-string v1, "audio.ai.dialogue.quick"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :sswitch_3
    const-string v1, "audio.ai.presets.advanced"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xa

    goto :goto_1

    :sswitch_4
    const-string v1, "audio.ai.fine.advanced"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xb

    goto :goto_1

    :sswitch_5
    const-string v1, "audio.ai.presets.quick"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x5

    goto :goto_1

    :sswitch_6
    const-string v1, "audio.ai.voice.quick"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v0

    goto :goto_1

    :sswitch_7
    const-string v1, "audio.ai.bass.quick"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x4

    goto :goto_1

    :sswitch_8
    const-string v1, "audio.ai.night.advanced"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x8

    goto :goto_1

    :sswitch_9
    const-string v1, "audio.ai.dialogue.advanced"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x7

    goto :goto_1

    :sswitch_a
    const-string v1, "audio.ai.night.quick"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x2

    goto :goto_1

    :sswitch_b
    const-string v1, "audio.ai.fine.quick"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x3

    goto :goto_1

    :goto_0
    const/4 p1, -0x1

    :goto_1
    packed-switch p1, :pswitch_data_0

    .line 105
    return v0

    .line 104
    :pswitch_0
    const-string p1, "SOUND_FINE_ADVANCED"

    goto :goto_2

    .line 103
    :pswitch_1
    const-string p1, "SOUND_PRESETS_ADVANCED"

    goto :goto_2

    .line 102
    :pswitch_2
    const-string p1, "SOUND_EQ_ADVANCED"

    goto :goto_2

    .line 101
    :pswitch_3
    const-string p1, "SOUND_NIGHT_ADVANCED"

    goto :goto_2

    .line 100
    :pswitch_4
    const-string p1, "SOUND_DIALOGUE_ADVANCED"

    goto :goto_2

    .line 99
    :pswitch_5
    const-string p1, "SOUND_SEPARATION_ADVANCED"

    goto :goto_2

    .line 98
    :pswitch_6
    const-string p1, "SOUND_PRESET_CYCLE"

    goto :goto_2

    .line 97
    :pswitch_7
    const-string p1, "SOUND_BASS_TOGGLE"

    goto :goto_2

    .line 96
    :pswitch_8
    const-string p1, "SOUND_FINE_TOGGLE"

    goto :goto_2

    .line 95
    :pswitch_9
    const-string p1, "SOUND_NIGHT_TOGGLE"

    goto :goto_2

    .line 94
    :pswitch_a
    const-string p1, "SOUND_DIALOGUE_CYCLE"

    goto :goto_2

    .line 93
    :pswitch_b
    const-string p1, "SOUND_SEPARATION_CYCLE"

    .line 107
    :goto_2
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->dispatch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 90
    :cond_2
    :goto_3
    return v0

    :sswitch_data_0
    .sparse-switch
        -0x6424d9d9 -> :sswitch_b
        -0x4b1f9f17 -> :sswitch_a
        -0x339e95b6 -> :sswitch_9
        -0x2019845a -> :sswitch_8
        0x148f078c -> :sswitch_7
        0x1d642283 -> :sswitch_6
        0x1e9c34c5 -> :sswitch_5
        0x3855c5a8 -> :sswitch_4
        0x3899ca4a -> :sswitch_3
        0x48f894c5 -> :sswitch_2
        0x5c851bcc -> :sswitch_1
        0x6c512b76 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static feedback(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->show(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static label(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 21
    if-nez p0, :cond_0

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s798:Ljava/lang/String;

    return-object p0

    .line 22
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_1
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "SOUND_PRESET_CYCLE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x5

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "SOUND_FINE_TOGGLE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x3

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "SOUND_SEPARATION_CYCLE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_3
    const-string v0, "SOUND_FINE_ADVANCED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xb

    goto :goto_1

    :sswitch_4
    const-string v0, "SOUND_EQ_ADVANCED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x9

    goto :goto_1

    :sswitch_5
    const-string v0, "SOUND_BASS_TOGGLE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_6
    const-string v0, "SOUND_NIGHT_TOGGLE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_7
    const-string v0, "SOUND_PRESETS_ADVANCED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xa

    goto :goto_1

    :sswitch_8
    const-string v0, "SOUND_DIALOGUE_CYCLE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_9
    const-string v0, "SOUND_NIGHT_ADVANCED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x8

    goto :goto_1

    :sswitch_a
    const-string v0, "SOUND_SEPARATION_ADVANCED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x6

    goto :goto_1

    :sswitch_b
    const-string v0, "SOUND_DIALOGUE_ADVANCED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x7

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 35
    const/16 v0, 0x5f

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 34
    :pswitch_0
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s342:Ljava/lang/String;

    return-object p0

    .line 33
    :pswitch_1
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s341:Ljava/lang/String;

    return-object p0

    .line 32
    :pswitch_2
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s340:Ljava/lang/String;

    return-object p0

    .line 31
    :pswitch_3
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s339:Ljava/lang/String;

    return-object p0

    .line 30
    :pswitch_4
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s338:Ljava/lang/String;

    return-object p0

    .line 29
    :pswitch_5
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s337:Ljava/lang/String;

    return-object p0

    .line 28
    :pswitch_6
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s799:Ljava/lang/String;

    return-object p0

    .line 27
    :pswitch_7
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s335:Ljava/lang/String;

    return-object p0

    .line 26
    :pswitch_8
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s334:Ljava/lang/String;

    return-object p0

    .line 25
    :pswitch_9
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s333:Ljava/lang/String;

    return-object p0

    .line 24
    :pswitch_a
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s332:Ljava/lang/String;

    return-object p0

    .line 23
    :pswitch_b
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s331:Ljava/lang/String;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6d42b0a7 -> :sswitch_b
        -0x4de26655 -> :sswitch_a
        -0x4ac32a27 -> :sswitch_9
        -0x41e33311 -> :sswitch_8
        -0x20f31003 -> :sswitch_7
        -0xc5cd135 -> :sswitch_6
        -0xb2ba9c -> :sswitch_5
        0x1651c305 -> :sswitch_4
        0x31d941b7 -> :sswitch_3
        0x3f2ef3dd -> :sswitch_2
        0x6184fa29 -> :sswitch_1
        0x6b7cccb6 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic lambda$advanced$0(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 49
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->advanced(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$advanced$1()V
    .locals 0

    .line 64
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->maybeOpenPending()Z

    return-void
.end method

.method static synthetic lambda$dispatch$3(Landroid/content/Context;)V
    .locals 2

    .line 120
    const/4 v0, 0x0

    const-string v1, "picture.memc.native"

    invoke-static {p0, v0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->invoke(Landroid/content/Context;Landroid/app/Dialog;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$dispatch$4(Ljava/lang/String;Landroid/content/Context;)V
    .locals 16

    .line 130
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s800:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s801:Ljava/lang/String;

    const-string v5, "JMGO_SOUND_SHORTCUTS"

    .line 131
    nop

    .line 133
    const/4 v6, 0x0

    const/4 v7, 0x0

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v8, 0x4

    const/4 v9, 0x3

    const/4 v10, -0x1

    const/4 v11, 0x1

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "SOUND_PRESET_CYCLE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v8

    goto :goto_1

    :sswitch_1
    const-string v0, "SOUND_FINE_TOGGLE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v9

    goto :goto_1

    :sswitch_2
    const-string v0, "SOUND_SEPARATION_CYCLE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v6

    goto :goto_1

    :sswitch_3
    const-string v0, "MEMC_CYCLE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto :goto_1

    :sswitch_4
    const-string v0, "SOUND_BASS_TOGGLE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_5
    const-string v0, "SOUND_NIGHT_TOGGLE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_6
    const-string v0, "SOUND_DIALOGUE_CYCLE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v0, :cond_0

    move v0, v11

    goto :goto_1

    :goto_0
    move v0, v10

    :goto_1
    sget-object v12, Lcom/jmgo/setting/plus/Tr;->s802:Ljava/lang/String;

    sget-object v13, Lcom/jmgo/setting/plus/Tr;->s8:Ljava/lang/String;

    const/16 v14, 0x64

    packed-switch v0, :pswitch_data_0

    .line 195
    goto/16 :goto_d

    .line 190
    :pswitch_0
    :try_start_1
    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->cycleMemcLevels(Landroid/content/Context;)Z

    move-result v0

    .line 192
    nop

    .line 193
    move v8, v0

    goto/16 :goto_e

    .line 177
    :pswitch_1
    invoke-static {}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->bassState()Ljava/lang/Boolean;

    move-result-object v0

    .line 178
    if-eqz v0, :cond_10

    .line 179
    const-string v8, "audio.bass"

    invoke-static {v2, v8}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggleOem(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 180
    if-eqz v8, :cond_11

    .line 181
    const-wide/16 v9, 0x352

    :try_start_2
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V

    .line 182
    invoke-static {}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->bassState()Ljava/lang/Boolean;

    move-result-object v9

    .line 183
    if-eqz v9, :cond_1

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eq v10, v0, :cond_1

    goto :goto_2

    :cond_1
    move v11, v6

    .line 184
    :goto_2
    :try_start_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s803:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v9, :cond_2

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_3

    :cond_2
    move-object v12, v13

    :goto_3
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 185
    move-object v7, v0

    move v8, v11

    goto/16 :goto_e

    .line 198
    :catchall_0
    move-exception v0

    move v8, v11

    goto/16 :goto_f

    .line 167
    :pswitch_2
    :try_start_4
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundEqEngine;->factoryMode()I

    move-result v0

    .line 168
    if-ltz v0, :cond_10

    if-gt v0, v9, :cond_10

    .line 169
    add-int/2addr v0, v11

    rem-int/2addr v0, v8

    .line 170
    invoke-static {v2, v0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->factory(Landroid/content/Context;I)Z

    move-result v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 171
    :try_start_5
    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s708:Ljava/lang/String;

    sget-object v10, Lcom/jmgo/setting/plus/Tr;->s709:Ljava/lang/String;

    sget-object v11, Lcom/jmgo/setting/plus/Tr;->s706:Ljava/lang/String;

    sget-object v12, Lcom/jmgo/setting/plus/Tr;->s707:Ljava/lang/String;

    filled-new-array {v9, v10, v11, v12}, [Ljava/lang/String;

    move-result-object v9

    .line 172
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v11, Lcom/jmgo/setting/plus/Tr;->s804:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    aget-object v0, v9, v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 173
    move-object v7, v0

    goto/16 :goto_e

    .line 161
    :pswitch_3
    :try_start_6
    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->isUserEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_4

    :cond_3
    move v11, v6

    .line 162
    :goto_4
    invoke-static {v2, v11}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->setUserEnabled(Landroid/content/Context;Z)Z

    move-result v8
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 163
    :try_start_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s805:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v11, :cond_4

    goto :goto_5

    :cond_4
    move-object v12, v13

    :goto_5
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 164
    move-object v7, v0

    goto/16 :goto_e

    .line 155
    :pswitch_4
    :try_start_8
    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/DurableAiAudio;->nightWanted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_6

    :cond_5
    move v11, v6

    .line 156
    :goto_6
    invoke-static {v2, v11}, Lcom/jmgo/setting/recovery/DurableAiAudio;->setNight(Landroid/content/Context;Z)Z

    move-result v8
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 157
    :try_start_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s806:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v11, :cond_6

    goto :goto_7

    :cond_6
    move-object v12, v13

    :goto_7
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 158
    move-object v7, v0

    goto/16 :goto_e

    .line 145
    :pswitch_5
    :try_start_a
    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/DurableAiAudio;->selection(Landroid/content/Context;)[I

    move-result-object v0

    .line 146
    aget v8, v0, v6

    const/16 v9, 0x32

    const/16 v12, 0x50

    if-ne v8, v14, :cond_7

    aget v8, v0, v11

    if-ne v8, v12, :cond_7

    move v15, v9

    goto :goto_8

    .line 147
    :cond_7
    aget v8, v0, v6

    const/16 v15, 0x14

    if-ne v8, v14, :cond_8

    aget v8, v0, v11

    if-ne v8, v9, :cond_8

    goto :goto_8

    .line 148
    :cond_8
    aget v8, v0, v6

    if-ne v8, v14, :cond_9

    aget v0, v0, v11

    if-ne v0, v15, :cond_9

    move v15, v10

    goto :goto_8

    :cond_9
    move v15, v12

    .line 149
    :goto_8
    if-gez v15, :cond_a

    goto :goto_9

    :cond_a
    move v10, v14

    :goto_9
    invoke-static {v2, v10, v15}, Lcom/jmgo/setting/recovery/DurableAiAudio;->select(Landroid/content/Context;II)Z

    move-result v8
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 150
    :try_start_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v10, Lcom/jmgo/setting/plus/Tr;->s807:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-gez v15, :cond_b

    :goto_a
    goto :goto_b

    :cond_b
    if-ne v15, v12, :cond_c

    sget-object v13, Lcom/jmgo/setting/plus/Tr;->s312:Ljava/lang/String;

    goto :goto_a

    .line 151
    :cond_c
    if-ne v15, v9, :cond_d

    sget-object v13, Lcom/jmgo/setting/plus/Tr;->s310:Ljava/lang/String;

    goto :goto_b

    :cond_d
    sget-object v13, Lcom/jmgo/setting/plus/Tr;->s311:Ljava/lang/String;

    :goto_b
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 152
    move-object v7, v0

    goto :goto_e

    .line 135
    :pswitch_6
    :try_start_c
    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/DurableAiAudio;->selection(Landroid/content/Context;)[I

    move-result-object v0

    .line 137
    aget v8, v0, v6

    if-ne v8, v14, :cond_e

    aget v8, v0, v11

    if-nez v8, :cond_e

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s615:Ljava/lang/String;

    move v10, v6

    goto :goto_c

    .line 138
    :cond_e
    aget v8, v0, v6

    if-nez v8, :cond_f

    aget v0, v0, v11

    if-ne v0, v14, :cond_f

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s808:Ljava/lang/String;

    move v14, v10

    goto :goto_c

    .line 139
    :cond_f
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s809:Ljava/lang/String;

    move v10, v14

    move v14, v6

    .line 140
    :goto_c
    invoke-static {v2, v10, v14}, Lcom/jmgo/setting/recovery/DurableAiAudio;->select(Landroid/content/Context;II)Z

    move-result v8
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    .line 141
    :try_start_d
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v10, Lcom/jmgo/setting/plus/Tr;->s810:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    .line 142
    move-object v7, v0

    goto :goto_e

    .line 195
    :goto_d
    :try_start_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "UNKNOWN_ACTION "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    .line 197
    :cond_10
    move v8, v6

    :cond_11
    :goto_e
    :try_start_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "ACTION_RESULT "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, " success="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    .line 200
    sget-object v0, Lcom/jmgo/setting/recovery/SoundShortcutActions;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 201
    if-eqz v7, :cond_12

    if-eqz v8, :cond_13

    goto :goto_10

    .line 202
    :cond_12
    if-nez v8, :cond_15

    goto :goto_11

    .line 198
    :catchall_1
    move-exception v0

    goto :goto_f

    :catchall_2
    move-exception v0

    move v8, v6

    :goto_f
    :try_start_10
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "ACTION_FAILED "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    .line 200
    sget-object v0, Lcom/jmgo/setting/recovery/SoundShortcutActions;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 201
    if-eqz v7, :cond_14

    if-eqz v8, :cond_13

    :goto_10
    move-object v3, v7

    :cond_13
    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->feedback(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_12

    .line 202
    :cond_14
    if-nez v8, :cond_15

    :goto_11
    invoke-static {v2, v4}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->feedback(Landroid/content/Context;Ljava/lang/String;)V

    .line 204
    :cond_15
    :goto_12
    return-void

    .line 200
    :catchall_3
    move-exception v0

    sget-object v1, Lcom/jmgo/setting/recovery/SoundShortcutActions;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 201
    if-eqz v7, :cond_17

    if-eqz v8, :cond_16

    move-object v3, v7

    :cond_16
    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->feedback(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_13

    .line 202
    :cond_17
    if-nez v8, :cond_18

    invoke-static {v2, v4}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->feedback(Landroid/content/Context;Ljava/lang/String;)V

    .line 203
    :cond_18
    :goto_13
    throw v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x41e33311 -> :sswitch_6
        -0xc5cd135 -> :sswitch_5
        -0xb2ba9c -> :sswitch_4
        0x2d7af675 -> :sswitch_3
        0x3f2ef3dd -> :sswitch_2
        0x6184fa29 -> :sswitch_1
        0x6b7cccb6 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic lambda$maybeOpenPending$2()V
    .locals 0

    .line 72
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->maybeOpenPending()Z

    return-void
.end method

.method public static maybeOpenPending()Z
    .locals 7

    .line 71
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 72
    sget-object v0, Lcom/jmgo/setting/recovery/SoundShortcutActions;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/SoundShortcutActions$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/jmgo/setting/recovery/SoundShortcutActions$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return v2

    .line 75
    :cond_0
    const-class v0, Lcom/jmgo/setting/recovery/SoundShortcutActions;

    monitor-enter v0

    .line 76
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/SoundShortcutActions;->pendingAdvanced:Ljava/lang/String;

    .line 77
    if-nez v1, :cond_1

    monitor-exit v0

    return v2

    .line 78
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sget-wide v5, Lcom/jmgo/setting/recovery/SoundShortcutActions;->pendingAt:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x251c

    cmp-long v3, v3, v5

    const/4 v4, 0x0

    if-lez v3, :cond_2

    .line 79
    sput-object v4, Lcom/jmgo/setting/recovery/SoundShortcutActions;->pendingAdvanced:Ljava/lang/String;

    monitor-exit v0

    return v2

    .line 81
    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 82
    invoke-static {v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->openLiveAdvanced(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    return v2

    .line 83
    :cond_3
    const-class v2, Lcom/jmgo/setting/recovery/SoundShortcutActions;

    monitor-enter v2

    .line 84
    :try_start_1
    sget-object v0, Lcom/jmgo/setting/recovery/SoundShortcutActions;->pendingAdvanced:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sput-object v4, Lcom/jmgo/setting/recovery/SoundShortcutActions;->pendingAdvanced:Ljava/lang/String;

    .line 85
    :cond_4
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 86
    const-string v0, "JMGO_SOUND_SHORTCUTS"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ADVANCED_LIVE_OPEN "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    const/4 v0, 0x1

    return v0

    .line 85
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 81
    :catchall_1
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method
