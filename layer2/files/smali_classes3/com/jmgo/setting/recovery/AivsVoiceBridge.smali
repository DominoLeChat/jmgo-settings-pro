.class public final Lcom/jmgo/setting/recovery/AivsVoiceBridge;
.super Ljava/lang/Object;
.source "AivsVoiceBridge.java"


# static fields
.field private static final ACCOMP:Ljava/lang/String; = "vendor.mtk.aivs.debug.accomp.percentage"

.field private static final ENABLE:Ljava/lang/String; = "vendor.mtk.aivs.debug.enable"

.field private static final PREF:Ljava/lang/String; = "jmgo_aivs_experimental_3775"

.field private static final TAG:Ljava/lang/String; = "JMGO_AIVS_3778"

.field private static final VOICE:Ljava/lang/String; = "vendor.mtk.aivs.debug.voice.percentage"

.field private static final loaded:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 20
    nop

    .line 21
    :try_start_0
    const-string v0, "jmgo_aivs_native"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    const/4 v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "JMGO_AIVS_3778"

    const-string v2, "JNI_LOAD_FAILED"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 23
    :goto_0
    sput-boolean v0, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->loaded:Z

    .line 24
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized applyMix(Landroid/content/Context;II)Z
    .locals 8

    const-class v0, Lcom/jmgo/setting/recovery/AivsVoiceBridge;

    monitor-enter v0

    .line 88
    const/4 v1, 0x0

    if-ltz p1, :cond_9

    const/16 v2, 0x64

    if-gt p1, v2, :cond_9

    if-ltz p2, :cond_9

    if-gt p2, v2, :cond_9

    add-int v2, p1, p2

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 92
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->available(Landroid/content/Context;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_1

    monitor-exit v0

    return v1

    .line 93
    :cond_1
    :try_start_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 94
    const-string v3, "pending"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 95
    const/4 v4, 0x1

    if-nez v3, :cond_4

    .line 96
    const-string v3, "vendor.mtk.aivs.debug.enable"

    invoke-static {v3}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "vendor.mtk.aivs.debug.voice.percentage"

    invoke-static {v5}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "vendor.mtk.aivs.debug.accomp.percentage"

    invoke-static {v6}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 97
    if-eqz v3, :cond_3

    if-eqz v5, :cond_3

    if-eqz v6, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_2

    const-string v7, "0"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    goto :goto_0

    .line 101
    :cond_2
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v7, "orig_enable"

    invoke-interface {v2, v7, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "orig_voice"

    .line 102
    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "orig_accomp"

    invoke-interface {v2, v3, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "pending"

    .line 103
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2

    if-nez v2, :cond_5

    .line 104
    const-string p0, "JMGO_AIVS_3778"

    const-string p1, "ORIGINAL_SNAPSHOT_NOT_SAVED"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 105
    monitor-exit v0

    return v1

    .line 98
    :cond_3
    :goto_0
    :try_start_2
    const-string p0, "JMGO_AIVS_3778"

    const-string p1, "REJECT_EXTERNAL_ACTIVE_AIVS"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 99
    monitor-exit v0

    return v1

    .line 107
    :cond_4
    :try_start_3
    const-string v2, "1"

    const-string v3, "vendor.mtk.aivs.debug.enable"

    invoke-static {v3}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 108
    const-string p1, "JMGO_AIVS_3778"

    const-string p2, "REJECT_FOREIGN_AIVS_STATE"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->restore(Landroid/content/Context;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 110
    monitor-exit v0

    return v1

    .line 107
    :cond_5
    nop

    .line 113
    :try_start_4
    const-string v2, "vendor.mtk.aivs.debug.enable"

    const-string v3, "0"

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->set(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "vendor.mtk.aivs.debug.voice.percentage"

    .line 114
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->set(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "vendor.mtk.aivs.debug.accomp.percentage"

    .line 115
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->set(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "vendor.mtk.aivs.debug.enable"

    const-string v3, "1"

    .line 116
    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->set(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    move v2, v4

    goto :goto_1

    :cond_6
    move v2, v1

    .line 117
    :goto_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->readMix(Landroid/content/Context;)[I

    move-result-object v3

    .line 118
    if-eqz v2, :cond_8

    aget v2, v3, v1

    if-ne v2, p1, :cond_8

    aget v2, v3, v4

    if-eq v2, p2, :cond_7

    goto :goto_2

    .line 123
    :cond_7
    const-string p0, "JMGO_AIVS_3778"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MIX_APPLIED vocal="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " accomp="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " persistent=true"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 125
    monitor-exit v0

    return v4

    .line 119
    :cond_8
    :goto_2
    :try_start_5
    const-string p1, "JMGO_AIVS_3778"

    const-string p2, "MIX_APPLY_FAILED roll_back=true"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->restore(Landroid/content/Context;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 121
    monitor-exit v0

    return v1

    .line 89
    :cond_9
    :goto_3
    :try_start_6
    const-string p0, "JMGO_AIVS_3778"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "REJECT_INVALID_MIX "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "/"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 90
    monitor-exit v0

    return v1

    .line 87
    :catchall_0
    move-exception p0

    :try_start_7
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    throw p0
.end method

.method public static available(Landroid/content/Context;)Z
    .locals 2

    .line 47
    const-string v0, "KD11CN"

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 48
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->nativeSpeakerRoute(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-boolean p0, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->loaded:Z

    if-eqz p0, :cond_0

    .line 49
    const-string p0, "vendor.mtk.aivs.debug.enable"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string p0, "vendor.mtk.aivs.debug.voice.percentage"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string p0, "vendor.mtk.aivs.debug.accomp.percentage"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 47
    :goto_0
    return p0
.end method

.method private static get(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 32
    sget-boolean v0, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->loaded:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 33
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->nativeGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 34
    :catchall_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PROPERTY_GET_FAILED "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "JMGO_AIVS_3778"

    invoke-static {v2, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method private static native nativeGet(Ljava/lang/String;)Ljava/lang/String;
.end method

.method private static native nativeSet(Ljava/lang/String;Ljava/lang/String;)I
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 29
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_aivs_experimental_3775"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized readMix(Landroid/content/Context;)[I
    .locals 4

    const-class v0, Lcom/jmgo/setting/recovery/AivsVoiceBridge;

    monitor-enter v0

    .line 53
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "pending"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, -0x1

    filled-new-array {p0, p0}, [I

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 54
    :cond_0
    :try_start_1
    const-string p0, "vendor.mtk.aivs.debug.enable"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "vendor.mtk.aivs.debug.voice.percentage"

    invoke-static {v1}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "vendor.mtk.aivs.debug.accomp.percentage"

    invoke-static {v2}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 56
    :try_start_2
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 57
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 58
    const-string v3, "1"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    if-ltz v1, :cond_1

    const/16 p0, 0x64

    if-gt v1, p0, :cond_1

    if-ltz v2, :cond_1

    if-gt v2, p0, :cond_1

    add-int p0, v1, v2

    if-lez p0, :cond_1

    .line 60
    filled-new-array {v1, v2}, [I

    move-result-object p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object p0

    .line 61
    :catch_0
    move-exception p0

    :cond_1
    nop

    .line 62
    const/4 p0, -0x2

    :try_start_3
    filled-new-array {p0, p0}, [I

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v0

    return-object p0

    .line 52
    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method public static declared-synchronized recoverPending(Landroid/content/Context;)Z
    .locals 1

    const-class v0, Lcom/jmgo/setting/recovery/AivsVoiceBridge;

    monitor-enter v0

    .line 66
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->restore(Landroid/content/Context;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    .line 66
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized restore(Landroid/content/Context;)Z
    .locals 8

    const-class v0, Lcom/jmgo/setting/recovery/AivsVoiceBridge;

    monitor-enter v0

    .line 69
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 70
    const-string v1, "pending"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    monitor-exit v0

    return v3

    .line 71
    :cond_0
    :try_start_1
    const-string v1, "orig_enable"

    const-string v4, ""

    invoke-interface {p0, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 72
    const-string v4, "orig_voice"

    const-string v5, ""

    invoke-interface {p0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 73
    const-string v5, "orig_accomp"

    const-string v6, ""

    invoke-interface {p0, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 75
    const-string v6, "vendor.mtk.aivs.debug.enable"

    const-string v7, ""

    invoke-static {v6, v7}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->set(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    .line 76
    if-eqz v6, :cond_1

    const-string v7, "vendor.mtk.aivs.debug.voice.percentage"

    invoke-static {v7, v4}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->set(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    move v4, v3

    goto :goto_0

    :cond_1
    move v4, v2

    .line 77
    :goto_0
    if-eqz v4, :cond_2

    const-string v7, "vendor.mtk.aivs.debug.accomp.percentage"

    invoke-static {v7, v5}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->set(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    move v5, v3

    goto :goto_1

    :cond_2
    move v5, v2

    .line 78
    :goto_1
    if-eqz v5, :cond_3

    const-string v7, "vendor.mtk.aivs.debug.enable"

    invoke-static {v7, v1}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->set(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    move v1, v3

    goto :goto_2

    :cond_3
    move v1, v2

    .line 79
    :goto_2
    if-eqz v6, :cond_4

    if-eqz v4, :cond_4

    if-eqz v5, :cond_4

    if-eqz v1, :cond_4

    move v2, v3

    .line 80
    :cond_4
    if-eqz v2, :cond_5

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2

    .line 81
    :cond_5
    const-string p0, "JMGO_AIVS_3778"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RESTORE "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v2, :cond_6

    const-string v3, "PASS"

    goto :goto_3

    :cond_6
    const-string v3, "FAILED_PENDING_RETAINED"

    :goto_3
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 82
    monitor-exit v0

    return v2

    .line 68
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method private static set(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 37
    const-string v0, "JMGO_AIVS_3778"

    sget-boolean v1, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->loaded:Z

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 39
    :cond_0
    :try_start_0
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->nativeSet(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 40
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 41
    if-nez v1, :cond_1

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    move p1, v2

    .line 42
    :goto_0
    if-nez p1, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PROPERTY_SET_READBACK_FAILED name="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " rc="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    :cond_2
    return p1

    .line 44
    :catchall_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PROPERTY_WRITE_FAILED "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v2
.end method
