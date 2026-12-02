.class public final Lcom/jmgo/setting/recovery/DurableAiAudio;
.super Ljava/lang/Object;
.source "DurableAiAudio.java"


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field private static final MIX:Ljava/lang/String; = "mix"

.field private static final NIGHT:Ljava/lang/String; = "night"

.field private static final OFF:Ljava/lang/String; = "off"

.field private static final PREF:Ljava/lang/String; = "jmgo_ai_user_mode_v1"

.field private static final TAG:Ljava/lang/String; = "JMGO_AI_DURABLE"

.field private static initializing:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/DurableAiAudio;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static apply(Landroid/content/Context;Ljava/lang/String;II)Z
    .locals 3

    .line 43
    const-string v0, "night"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 44
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->enable(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->isEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1

    .line 46
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->disable(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    return v2

    .line 47
    :cond_2
    const-string v0, "mix"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 48
    if-ltz p2, :cond_6

    const/16 p1, 0x64

    if-gt p2, p1, :cond_6

    if-ltz p3, :cond_6

    if-gt p3, p1, :cond_6

    add-int p1, p2, p3

    if-nez p1, :cond_3

    goto :goto_2

    .line 49
    :cond_3
    invoke-static {p0, p2, p3}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->applyMix(Landroid/content/Context;II)Z

    move-result p1

    if-nez p1, :cond_4

    return v2

    .line 50
    :cond_4
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->readMix(Landroid/content/Context;)[I

    move-result-object p0

    .line 51
    aget p1, p0, v2

    if-ne p1, p2, :cond_5

    aget p0, p0, v1

    if-ne p0, p3, :cond_5

    goto :goto_1

    :cond_5
    move v1, v2

    :goto_1
    return v1

    .line 48
    :cond_6
    :goto_2
    return v2

    .line 53
    :cond_7
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->restore(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static nightWanted(Landroid/content/Context;)Z
    .locals 1

    .line 83
    const-string v0, "night"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->wanted(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static onRouteChanged(Landroid/content/Context;)V
    .locals 8

    .line 118
    if-nez p0, :cond_0

    return-void

    .line 119
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/DurableAiAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 120
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->available(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 121
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->resetVolatile(Landroid/content/Context;)Z

    move-result v1

    .line 122
    const-string v2, "JMGO_AI_DURABLE"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ROUTE_SUSPEND "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " wanted="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->wanted(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    monitor-exit v0

    return-void

    .line 125
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->wanted(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 126
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->selection(Landroid/content/Context;)[I

    move-result-object v2

    .line 128
    const-string v3, "night"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_2

    .line 129
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->isEnabled(Landroid/content/Context;)Z

    move-result v3

    goto :goto_1

    .line 130
    :cond_2
    const-string v3, "mix"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 131
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->readMix(Landroid/content/Context;)[I

    move-result-object v3

    .line 132
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->isEnabled(Landroid/content/Context;)Z

    move-result v6

    if-nez v6, :cond_3

    aget v6, v3, v5

    aget v7, v2, v5

    if-ne v6, v7, :cond_3

    aget v3, v3, v4

    aget v6, v2, v4

    if-ne v3, v6, :cond_3

    move v3, v4

    goto :goto_0

    :cond_3
    move v3, v5

    .line 134
    :goto_0
    goto :goto_1

    .line 135
    :cond_4
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->isEnabled(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 136
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->readMix(Landroid/content/Context;)[I

    move-result-object v3

    aget v3, v3, v5

    const/4 v6, -0x1

    if-ne v3, v6, :cond_5

    move v3, v4

    goto :goto_1

    :cond_5
    move v3, v5

    .line 138
    :goto_1
    if-eqz v3, :cond_6

    monitor-exit v0

    return-void

    .line 139
    :cond_6
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->resetVolatile(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 140
    const-string p0, "JMGO_AI_DURABLE"

    const-string v1, "ROUTE_ROLLBACK_FAILED"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v0

    return-void

    .line 142
    :cond_7
    aget v3, v2, v5

    aget v2, v2, v4

    invoke-static {p0, v1, v3, v2}, Lcom/jmgo/setting/recovery/DurableAiAudio;->apply(Landroid/content/Context;Ljava/lang/String;II)Z

    move-result p0

    .line 143
    const-string v2, "JMGO_AI_DURABLE"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ROUTE_REAPPLY "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " success="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    monitor-exit v0

    .line 145
    return-void

    .line 144
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static onServiceDetached(Landroid/content/Context;)Z
    .locals 1

    .line 148
    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 149
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/DurableAiAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->resetVolatile(Landroid/content/Context;)Z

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

.method public static onServiceReady(Landroid/content/Context;)Z
    .locals 8

    .line 95
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    const-string v1, "KD11CN"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_0

    .line 96
    :cond_0
    sget-object v1, Lcom/jmgo/setting/recovery/DurableAiAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 97
    :try_start_0
    sget-boolean v2, Lcom/jmgo/setting/recovery/DurableAiAudio;->initializing:Z

    if-eqz v2, :cond_1

    monitor-exit v1

    return v0

    .line 98
    :cond_1
    const/4 v2, 0x1

    sput-boolean v2, Lcom/jmgo/setting/recovery/DurableAiAudio;->initializing:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 100
    :try_start_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->resetVolatile(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 101
    const-string p0, "JMGO_AI_DURABLE"

    const-string v2, "STARTUP_VOLATILE_ROLLBACK_FAILED"

    invoke-static {p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 113
    :try_start_2
    sput-boolean v0, Lcom/jmgo/setting/recovery/DurableAiAudio;->initializing:Z

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 101
    return v0

    .line 103
    :cond_2
    :try_start_3
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->wanted(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 104
    const-string v4, "off"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    const-string p0, "JMGO_AI_DURABLE"

    const-string v3, "STARTUP_USER_MODE_OFF"

    invoke-static {p0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 113
    :try_start_4
    sput-boolean v0, Lcom/jmgo/setting/recovery/DurableAiAudio;->initializing:Z

    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 104
    return v2

    .line 105
    :cond_3
    :try_start_5
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->available(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 106
    const-string p0, "JMGO_AI_DURABLE"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "STARTUP_ROUTE_UNSUPPORTED_PRESERVE_USER_MODE "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 107
    nop

    .line 113
    :try_start_6
    sput-boolean v0, Lcom/jmgo/setting/recovery/DurableAiAudio;->initializing:Z

    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 107
    return v0

    .line 109
    :cond_4
    :try_start_7
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->selection(Landroid/content/Context;)[I

    move-result-object v4

    .line 110
    aget v5, v4, v0

    aget v6, v4, v2

    invoke-static {p0, v3, v5, v6}, Lcom/jmgo/setting/recovery/DurableAiAudio;->apply(Landroid/content/Context;Ljava/lang/String;II)Z

    move-result p0

    .line 111
    const-string v5, "JMGO_AI_DURABLE"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "STARTUP_RESTORE "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v6, v4, v0

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "/"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v2, v4, v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ok="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 112
    nop

    .line 113
    :try_start_8
    sput-boolean v0, Lcom/jmgo/setting/recovery/DurableAiAudio;->initializing:Z

    monitor-exit v1

    .line 112
    return p0

    .line 113
    :catchall_0
    move-exception p0

    sput-boolean v0, Lcom/jmgo/setting/recovery/DurableAiAudio;->initializing:Z

    throw p0

    .line 114
    :catchall_1
    move-exception p0

    monitor-exit v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    throw p0

    .line 95
    :cond_5
    :goto_0
    return v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 23
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_ai_user_mode_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static resetAi(Landroid/content/Context;)Z
    .locals 3

    .line 153
    sget-object v0, Lcom/jmgo/setting/recovery/DurableAiAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 154
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->resetVolatile(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 155
    :cond_0
    const-string v1, "off"

    const/4 v2, -0x1

    invoke-static {p0, v1, v2, v2}, Lcom/jmgo/setting/recovery/DurableAiAudio;->save(Landroid/content/Context;Ljava/lang/String;II)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 156
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static resetVolatile(Landroid/content/Context;)Z
    .locals 0

    .line 89
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->onTimeout(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private static save(Landroid/content/Context;Ljava/lang/String;II)Z
    .locals 1

    .line 30
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "mode"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 31
    const-string p1, "vocal"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "accomp"

    invoke-interface {p0, p1, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    .line 32
    if-nez p0, :cond_0

    const-string p1, "JMGO_AI_DURABLE"

    const-string p2, "USER_INTENT_COMMIT_FAILED"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    :cond_0
    return p0
.end method

.method public static select(Landroid/content/Context;II)Z
    .locals 5

    .line 59
    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_1

    if-ltz p1, :cond_0

    const/16 v0, 0x64

    if-gt p1, v0, :cond_0

    if-ltz p2, :cond_0

    if-gt p2, v0, :cond_0

    add-int v0, p1, p2

    if-nez v0, :cond_1

    :cond_0
    return v1

    .line 60
    :cond_1
    if-gez p1, :cond_2

    const-string v0, "off"

    goto :goto_0

    :cond_2
    const-string v0, "mix"

    .line 61
    :goto_0
    sget-object v2, Lcom/jmgo/setting/recovery/DurableAiAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 62
    :try_start_0
    const-string v3, "off"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->available(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_3

    monitor-exit v2

    return v1

    .line 63
    :cond_3
    invoke-static {p0, v0, p1, p2}, Lcom/jmgo/setting/recovery/DurableAiAudio;->apply(Landroid/content/Context;Ljava/lang/String;II)Z

    move-result v3

    if-nez v3, :cond_4

    monitor-exit v2

    return v1

    .line 64
    :cond_4
    invoke-static {p0, v0, p1, p2}, Lcom/jmgo/setting/recovery/DurableAiAudio;->save(Landroid/content/Context;Ljava/lang/String;II)Z

    move-result p0

    .line 65
    if-nez p0, :cond_5

    const-string v1, "JMGO_AI_DURABLE"

    const-string v3, "SELECTION_APPLIED_BUT_NOT_DURABLE"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    :cond_5
    const-string v1, "JMGO_AI_DURABLE"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SELECTION "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " saved="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    monitor-exit v2

    return p0

    .line 68
    :catchall_0
    move-exception p0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static selectedMode(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 35
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->wanted(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static selection(Landroid/content/Context;)[I
    .locals 3

    .line 37
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 38
    const-string v1, "night"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->wanted(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0x64

    if-eqz v1, :cond_0

    const/16 p0, 0x23

    filled-new-array {v2, p0}, [I

    move-result-object p0

    return-object p0

    .line 39
    :cond_0
    const-string v1, "mix"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->wanted(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, -0x1

    filled-new-array {p0, p0}, [I

    move-result-object p0

    return-object p0

    .line 40
    :cond_1
    const-string p0, "vocal"

    invoke-interface {v0, p0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const-string v1, "accomp"

    const/16 v2, 0x32

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    filled-new-array {p0, v0}, [I

    move-result-object p0

    return-object p0
.end method

.method public static setNight(Landroid/content/Context;Z)Z
    .locals 6

    .line 71
    sget-object v0, Lcom/jmgo/setting/recovery/DurableAiAudio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 72
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 73
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->available(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    monitor-exit v0

    return v1

    .line 74
    :cond_0
    const-string p1, "night"

    const/16 v2, 0x23

    const/16 v3, 0x64

    invoke-static {p0, p1, v3, v2}, Lcom/jmgo/setting/recovery/DurableAiAudio;->apply(Landroid/content/Context;Ljava/lang/String;II)Z

    move-result p1

    if-nez p1, :cond_1

    monitor-exit v0

    return v1

    .line 75
    :cond_1
    const-string p1, "night"

    invoke-static {p0, p1, v3, v2}, Lcom/jmgo/setting/recovery/DurableAiAudio;->save(Landroid/content/Context;Ljava/lang/String;II)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 77
    :cond_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->disable(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_3

    monitor-exit v0

    return v1

    .line 78
    :cond_3
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->readMix(Landroid/content/Context;)[I

    move-result-object p1

    .line 79
    aget v2, p1, v1

    if-ltz v2, :cond_4

    const-string v2, "mix"

    goto :goto_0

    :cond_4
    const-string v2, "off"

    .line 80
    :goto_0
    aget v3, p1, v1

    const/4 v4, -0x1

    if-ltz v3, :cond_5

    aget v1, p1, v1

    goto :goto_1

    :cond_5
    move v1, v4

    :goto_1
    const/4 v3, 0x1

    aget v5, p1, v3

    if-ltz v5, :cond_6

    aget v4, p1, v3

    .line 79
    :cond_6
    invoke-static {p0, v2, v1, v4}, Lcom/jmgo/setting/recovery/DurableAiAudio;->save(Landroid/content/Context;Ljava/lang/String;II)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 81
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static wanted(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 26
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "mode"

    const-string v1, "off"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 27
    const-string v0, "mix"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "night"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    move-object v1, p0

    :cond_1
    return-object v1
.end method
