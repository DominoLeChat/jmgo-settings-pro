.class public final Lcom/jmgo/setting/recovery/AivsNightBridge;
.super Ljava/lang/Object;
.source "AivsNightBridge.java"


# static fields
.field private static final PREF:Ljava/lang/String; = "jmgo_ai_night_v1"

.field private static final TAG:Ljava/lang/String; = "JMGO_AI_NIGHT_3777"

.field private static recoveryDone:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized available(Landroid/content/Context;)Z
    .locals 2

    const-class v0, Lcom/jmgo/setting/recovery/AivsNightBridge;

    monitor-enter v0

    .line 26
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->available(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->available(Landroid/content/Context;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0

    .line 26
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized disable(Landroid/content/Context;)Z
    .locals 8

    const-class v0, Lcom/jmgo/setting/recovery/AivsNightBridge;

    monitor-enter v0

    .line 71
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->journal(Landroid/content/Context;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    if-nez v1, :cond_0

    monitor-exit v0

    return v2

    .line 72
    :cond_0
    :try_start_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 73
    const-string v3, "had_mix"

    const/4 v4, 0x0

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 74
    const-string v5, "prev_vocal"

    const/4 v6, -0x1

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 75
    const-string v7, "prev_accomp"

    invoke-interface {v1, v7, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 76
    if-eqz v3, :cond_1

    if-ltz v5, :cond_1

    if-ltz v6, :cond_1

    .line 77
    invoke-static {p0, v5, v6}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->applyMix(Landroid/content/Context;II)Z

    move-result v5

    goto :goto_0

    .line 78
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->restore(Landroid/content/Context;)Z

    move-result v5

    .line 79
    :goto_0
    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->setEnabled(Landroid/content/Context;Z)Z

    move-result p0

    .line 80
    if-eqz v5, :cond_2

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v2, v4

    .line 81
    :goto_1
    if-eqz v2, :cond_3

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2

    .line 82
    :cond_3
    const-string v1, "JMGO_AI_NIGHT_3777"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HYBRID_DISABLE "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v2, :cond_4

    const-string v5, "PASS"

    goto :goto_2

    :cond_4
    const-string v5, "FAILED"

    :goto_2
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " restoredPreviousMix="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " avc="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 84
    monitor-exit v0

    return v2

    .line 70
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized enable(Landroid/content/Context;)Z
    .locals 9

    const-class v0, Lcom/jmgo/setting/recovery/AivsNightBridge;

    monitor-enter v0

    .line 30
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->journal(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->isEnabled(Landroid/content/Context;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    .line 31
    :cond_0
    :try_start_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->available(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_b

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->isEnabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_2

    .line 35
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->readMix(Landroid/content/Context;)[I

    move-result-object v1

    .line 36
    aget v3, v1, v2

    const/4 v4, -0x2

    if-ne v3, v4, :cond_2

    .line 37
    const-string p0, "JMGO_AI_NIGHT_3777"

    const-string v1, "HYBRID_REJECT_UNKNOWN_AIVS_STATE"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 38
    monitor-exit v0

    return v2

    .line 40
    :cond_2
    :try_start_2
    aget v3, v1, v2

    const/4 v4, 0x1

    if-ltz v3, :cond_3

    move v3, v4

    goto :goto_0

    :cond_3
    move v3, v2

    .line 41
    :goto_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "pending"

    invoke-interface {v5, v6, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "had_mix"

    .line 42
    invoke-interface {v5, v6, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "prev_vocal"

    .line 43
    const/4 v7, -0x1

    if-eqz v3, :cond_4

    aget v8, v1, v2

    goto :goto_1

    :cond_4
    move v8, v7

    :goto_1
    invoke-interface {v5, v6, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "prev_accomp"

    .line 44
    if-eqz v3, :cond_5

    aget v7, v1, v4

    :cond_5
    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    if-nez v1, :cond_6

    .line 45
    const-string p0, "JMGO_AI_NIGHT_3777"

    const-string v1, "NIGHT_JOURNAL_COMMIT_FAILED"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return v2

    .line 47
    :cond_6
    :try_start_3
    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->setEnabled(Landroid/content/Context;Z)Z

    move-result v1

    .line 48
    if-nez v1, :cond_7

    .line 49
    const-string v1, "JMGO_AI_NIGHT_3777"

    const-string v3, "OEM_AVC_FAILED"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->setEnabled(Landroid/content/Context;Z)Z

    .line 51
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 52
    monitor-exit v0

    return v2

    .line 54
    :cond_7
    const/16 v1, 0x64

    const/16 v3, 0x23

    :try_start_4
    invoke-static {p0, v1, v3}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->applyMix(Landroid/content/Context;II)Z

    move-result v1

    if-nez v1, :cond_9

    .line 55
    const-string v1, "JMGO_AI_NIGHT_3777"

    const-string v3, "AIVS_FAILED_RESTORE_AVC"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->setEnabled(Landroid/content/Context;Z)Z

    move-result v1

    .line 57
    if-eqz v1, :cond_8

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 58
    :cond_8
    monitor-exit v0

    return v2

    .line 60
    :cond_9
    :try_start_5
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->isEnabled(Landroid/content/Context;)Z

    move-result v1

    .line 61
    if-nez v1, :cond_a

    .line 62
    const-string v1, "JMGO_AI_NIGHT_3777"

    const-string v3, "HYBRID_READBACK_FAILED"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->disable(Landroid/content/Context;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 64
    monitor-exit v0

    return v2

    .line 66
    :cond_a
    :try_start_6
    const-string p0, "JMGO_AI_NIGHT_3777"

    const-string v1, "HYBRID_ENABLED vocal=100 accomp=35 avc=1"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 67
    monitor-exit v0

    return v4

    .line 32
    :cond_b
    :goto_2
    :try_start_7
    const-string p0, "JMGO_AI_NIGHT_3777"

    const-string v1, "HYBRID_UNAVAILABLE_OR_AVC_ALREADY_ACTIVE"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 33
    monitor-exit v0

    return v2

    .line 29
    :catchall_0
    move-exception p0

    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    throw p0
.end method

.method public static declared-synchronized isEnabled(Landroid/content/Context;)Z
    .locals 5

    const-class v0, Lcom/jmgo/setting/recovery/AivsNightBridge;

    monitor-enter v0

    .line 21
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->journal(Landroid/content/Context;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return v2

    .line 22
    :cond_0
    :try_start_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->readMix(Landroid/content/Context;)[I

    move-result-object v1

    .line 23
    aget v3, v1, v2

    const/16 v4, 0x64

    if-ne v3, v4, :cond_1

    const/4 v3, 0x1

    aget v1, v1, v3

    const/16 v4, 0x23

    if-ne v1, v4, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->isEnabled(Landroid/content/Context;)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_1

    move v2, v3

    :cond_1
    monitor-exit v0

    return v2

    .line 20
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method private static journal(Landroid/content/Context;)Z
    .locals 2

    .line 19
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "pending"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static declared-synchronized onServiceDetached(Landroid/content/Context;)Z
    .locals 1

    const-class v0, Lcom/jmgo/setting/recovery/AivsNightBridge;

    monitor-enter v0

    .line 108
    if-nez p0, :cond_0

    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 109
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->onTimeout(Landroid/content/Context;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    .line 107
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized onTimeout(Landroid/content/Context;)Z
    .locals 5

    const-class v0, Lcom/jmgo/setting/recovery/AivsNightBridge;

    monitor-enter v0

    .line 88
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->journal(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->setEnabled(Landroid/content/Context;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v2

    .line 89
    :goto_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->restore(Landroid/content/Context;)Z

    move-result v4

    .line 90
    if-eqz v1, :cond_2

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    .line 91
    :goto_2
    if-eqz v2, :cond_3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->journal(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2

    .line 92
    :cond_3
    const-string p0, "JMGO_AI_NIGHT_3777"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "TIMEOUT_BOTH_RESTORED "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    monitor-exit v0

    return v2

    .line 87
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 17
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_ai_night_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized recoverOnStart(Landroid/content/Context;)Z
    .locals 4

    const-class v0, Lcom/jmgo/setting/recovery/AivsNightBridge;

    monitor-enter v0

    .line 99
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/AivsNightBridge;->recoveryDone:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    monitor-exit v0

    return v2

    .line 100
    :cond_0
    if-nez p0, :cond_1

    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 101
    :cond_1
    :try_start_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->onTimeout(Landroid/content/Context;)Z

    move-result p0

    .line 102
    if-eqz p0, :cond_2

    sput-boolean v2, Lcom/jmgo/setting/recovery/AivsNightBridge;->recoveryDone:Z

    .line 103
    :cond_2
    const-string v1, "JMGO_AI_NIGHT_3777"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "STARTUP_RECOVERY "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz p0, :cond_3

    const-string v3, "PASS"

    goto :goto_0

    :cond_3
    const-string v3, "PENDING"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 104
    monitor-exit v0

    return p0

    .line 98
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method
