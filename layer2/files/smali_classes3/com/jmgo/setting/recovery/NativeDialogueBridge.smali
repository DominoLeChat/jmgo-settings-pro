.class public final Lcom/jmgo/setting/recovery/NativeDialogueBridge;
.super Ljava/lang/Object;
.source "NativeDialogueBridge.java"


# static fields
.field public static final LEVELS:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "JMGO_AUDIODE_3774"

.field private static final loaded:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 14
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s310:Ljava/lang/String;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s311:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s268:Ljava/lang/String;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s312:Ljava/lang/String;

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->LEVELS:[Ljava/lang/String;

    .line 20
    nop

    .line 22
    :try_start_0
    const-string v0, "jmgo_dialogue_native"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    nop

    .line 26
    const/4 v0, 0x1

    goto :goto_0

    .line 24
    :catchall_0
    move-exception v0

    .line 25
    const-string v1, "JMGO_AUDIODE_3774"

    const-string v2, "NATIVE_LIB_NOT_LOADED"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 27
    :goto_0
    sput-boolean v0, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->loaded:Z

    .line 28
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized apply(Landroid/content/Context;I)Z
    .locals 7

    const-class v0, Lcom/jmgo/setting/recovery/NativeDialogueBridge;

    monitor-enter v0

    .line 56
    const/4 v1, 0x0

    if-ltz p1, :cond_b

    const/4 v2, 0x3

    if-le p1, v2, :cond_0

    goto/16 :goto_1

    .line 57
    :cond_0
    :try_start_0
    const-string v2, "KD11CN"

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v2, :cond_1

    monitor-exit v0

    return v1

    .line 58
    :cond_1
    if-eqz p1, :cond_2

    :try_start_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->nativeSpeakerRoute(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 59
    const-string p0, "JMGO_AUDIODE_3774"

    const-string p1, "REJECT_NON_SPEAKER_ROUTE"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 60
    monitor-exit v0

    return v1

    .line 62
    :cond_2
    :try_start_2
    invoke-static {}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->read()I

    move-result v2

    .line 63
    if-gez v2, :cond_3

    .line 64
    const-string p0, "JMGO_AUDIODE_3774"

    const-string p1, "REJECT_UNREADABLE_BASELINE"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 65
    monitor-exit v0

    return v1

    .line 67
    :cond_3
    :try_start_3
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->presenceEnabled(Landroid/content/Context;)Z

    move-result v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 69
    if-eq v2, p1, :cond_5

    .line 70
    :try_start_4
    invoke-static {p1}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->nativeSet(I)I

    move-result v4

    .line 71
    invoke-static {}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->read()I

    move-result v5

    .line 72
    if-nez v4, :cond_4

    if-eq v5, p1, :cond_5

    .line 73
    :cond_4
    const-string p0, "JMGO_AUDIODE_3774"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "NATIVE_SET_VERIFY_FAILED requested="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " rc="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " read="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " restoring="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    invoke-static {v2}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->rollback(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 76
    monitor-exit v0

    return v1

    .line 96
    :catchall_0
    move-exception p0

    goto :goto_0

    .line 82
    :cond_5
    if-eqz v3, :cond_7

    :try_start_5
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->setPresenceEnabled(Landroid/content/Context;Z)Z

    move-result p0

    if-nez p0, :cond_7

    .line 83
    const-string p0, "JMGO_AUDIODE_3774"

    const-string v3, "LEGACY_POSTEQ_DISABLE_FAILED"

    invoke-static {p0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    if-eq v2, p1, :cond_6

    invoke-static {v2}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->rollback(I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 85
    :cond_6
    monitor-exit v0

    return v1

    .line 87
    :cond_7
    :try_start_6
    invoke-static {}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->read()I

    move-result p0

    .line 88
    if-eq p0, p1, :cond_9

    .line 89
    const-string v3, "JMGO_AUDIODE_3774"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "NATIVE_LEVEL_NOT_STABLE requested="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " got="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    if-eq v2, p1, :cond_8

    invoke-static {v2}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->rollback(I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 91
    :cond_8
    monitor-exit v0

    return v1

    .line 93
    :cond_9
    :try_start_7
    const-string v4, "JMGO_AUDIODE_3774"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "NATIVE_AUDIODE_CONFIRMED from="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " to="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v5, " legacyPostEqDisabled="

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 95
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 97
    :goto_0
    :try_start_8
    const-string v3, "JMGO_AUDIODE_3774"

    const-string v4, "NATIVE_APPLY_FATAL"

    invoke-static {v3, v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 98
    if-eq v2, p1, :cond_a

    invoke-static {v2}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->rollback(I)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 99
    :cond_a
    monitor-exit v0

    return v1

    .line 55
    :catchall_1
    move-exception p0

    :try_start_9
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    throw p0

    .line 56
    :cond_b
    :goto_1
    monitor-exit v0

    return v1
.end method

.method private static native nativeGet()I
.end method

.method private static native nativeSet(I)I
.end method

.method public static declared-synchronized read()I
    .locals 6

    const-class v0, Lcom/jmgo/setting/recovery/NativeDialogueBridge;

    monitor-enter v0

    .line 35
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->loaded:Z

    const/4 v2, -0x1

    if-eqz v1, :cond_3

    const-string v1, "KD11CN"

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    goto :goto_1

    .line 37
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->nativeGet()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 38
    if-ltz v1, :cond_2

    const/4 v3, 0x3

    if-le v1, v3, :cond_1

    goto :goto_0

    .line 42
    :cond_1
    monitor-exit v0

    return v1

    .line 39
    :cond_2
    :goto_0
    :try_start_2
    const-string v3, "JMGO_AUDIODE_3774"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "NATIVE_READ_UNAVAILABLE code="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 40
    monitor-exit v0

    return v2

    .line 43
    :catchall_0
    move-exception v1

    .line 44
    :try_start_3
    const-string v3, "JMGO_AUDIODE_3774"

    const-string v4, "READ_FATAL"

    invoke-static {v3, v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 45
    monitor-exit v0

    return v2

    .line 35
    :cond_3
    :goto_1
    monitor-exit v0

    return v2

    .line 34
    :catchall_1
    move-exception v1

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v1
.end method

.method private static rollback(I)V
    .locals 5

    .line 104
    const-string v0, "JMGO_AUDIODE_3774"

    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->nativeSet(I)I

    move-result v1

    .line 105
    invoke-static {}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->read()I

    move-result v2

    .line 106
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ROLLBACK rc="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " original="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " after="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 107
    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v1, "ROLLBACK_FATAL"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 108
    :goto_0
    return-void
.end method

.method public static supported(Landroid/content/Context;)Z
    .locals 2

    .line 50
    const-string v0, "KD11CN"

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 51
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->nativeSpeakerRoute(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 52
    invoke-static {}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->read()I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 50
    :goto_0
    return p0
.end method
