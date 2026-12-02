.class public final Lcom/jmgo/setting/recovery/SoundEqEngine;
.super Ljava/lang/Object;
.source "SoundEqEngine.java"


# static fields
.field private static final HZ:[I

.field private static final KEY_ON:Ljava/lang/String; = "active"

.field private static final KEY_PROFILE:Ljava/lang/String; = "profile"

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final PREF:Ljava/lang/String; = "jmgo_eq_state_v1"

.field private static final TAG:Ljava/lang/String; = "JMGO_EQ_ENGINE"

.field private static audio:Landroid/media/AudioManager;

.field private static owner:Landroid/content/Context;

.field private static routes:Landroid/media/AudioDeviceCallback;

.field private static serviceReady:Z


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 24
    const/16 v0, 0xe10

    const/16 v1, 0x36b0

    const/16 v2, 0x3c

    const/16 v3, 0xe6

    const/16 v4, 0x38e

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->HZ:[I

    .line 25
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->LOCK:Ljava/lang/Object;

    .line 26
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 19
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundEqEngine;->handleRouteChanged()V

    return-void
.end method

.method public static active()Z
    .locals 1

    .line 54
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->eqEnabled()Z

    move-result v0

    return v0
.end method

.method private static disable(Landroid/content/Context;)Z
    .locals 2

    .line 102
    const/4 v0, 0x0

    filled-new-array {v0, v0, v0, v0, v0}, [I

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->setEqEnabled(Landroid/content/Context;Z[I)Z

    move-result p0

    return p0
.end method

.method private static ensure(Landroid/content/Context;[I)Z
    .locals 1

    .line 98
    sget-boolean v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->serviceReady:Z

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->routeSupported(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->valid([I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 99
    :cond_0
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->neutral([I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p0, v0, p1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->setEqEnabled(Landroid/content/Context;Z[I)Z

    move-result p0

    return p0

    .line 98
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static factory(Landroid/content/Context;I)Z
    .locals 6

    .line 193
    const/4 v0, 0x0

    if-ltz p1, :cond_4

    const/4 v1, 0x3

    if-le p1, v1, :cond_0

    goto/16 :goto_0

    .line 194
    :cond_0
    sget-object v1, Lcom/jmgo/setting/recovery/SoundEqEngine;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 196
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->savedBands(Landroid/content/Context;)[I

    move-result-object v2

    .line 197
    const-string v3, "com.jmgo.setting.recovery.OemSoundBinderClient"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "setAudioSoundMode"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    .line 198
    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 199
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_1

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return v0

    .line 200
    :cond_1
    :try_start_2
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundEqEngine;->factoryMode()I

    move-result v3

    if-eq v3, p1, :cond_2

    .line 201
    const-string p0, "JMGO_EQ_ENGINE"

    const-string p1, "OEM_MODE_VERIFY_FAILED"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    return v0

    .line 203
    :cond_2
    :try_start_4
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->disable(Landroid/content/Context;)Z

    move-result v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v3, :cond_3

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    return v0

    .line 204
    :cond_3
    :try_start_6
    const-string v3, ""

    invoke-static {p0, v0, v2, v3}, Lcom/jmgo/setting/recovery/SoundEqEngine;->writeState(Landroid/content/Context;Z[ILjava/lang/String;)Z

    move-result p0

    .line 205
    const-string v2, "JMGO_EQ_ENGINE"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OEM_FACTORY_MODE_SET mode="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " saved="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 206
    :try_start_7
    monitor-exit v1

    return p0

    .line 207
    :catchall_0
    move-exception p0

    const-string p1, "JMGO_EQ_ENGINE"

    const-string v2, "OEM_MODE_EXCEPTION"

    invoke-static {p1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    monitor-exit v1

    return v0

    .line 208
    :catchall_1
    move-exception p0

    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    throw p0

    .line 193
    :cond_4
    :goto_0
    return v0
.end method

.method public static factoryMode()I
    .locals 4

    .line 188
    :try_start_0
    const-string v0, "com.jmgo.setting.recovery.OemSoundBinderClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getAudioSoundMode"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 189
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 188
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 190
    :catchall_0
    move-exception v0

    const-string v1, "JMGO_EQ_ENGINE"

    const-string v2, "OEM_SOUND_MODE_READ_FAILED"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, -0x1

    return v0
.end method

.method public static frequencies()[I
    .locals 1

    .line 45
    sget-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->HZ:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method private static handleRouteChanged()V
    .locals 5

    .line 128
    sget-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 129
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 130
    :cond_0
    sget-object v1, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->routeSupported(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 131
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundEqEngine;->active()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "JMGO_EQ_ENGINE"

    const-string v2, "EQ_EXTERNAL_ROUTE_DISABLED"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    :cond_1
    sget-object v1, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->disable(Landroid/content/Context;)Z

    goto :goto_0

    .line 133
    :cond_2
    sget-boolean v1, Lcom/jmgo/setting/recovery/SoundEqEngine;->serviceReady:Z

    if-eqz v1, :cond_3

    sget-object v1, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->requested(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/jmgo/setting/recovery/SoundEqEngine;->active()Z

    move-result v1

    if-nez v1, :cond_3

    .line 134
    sget-object v1, Lcom/jmgo/setting/recovery/SoundEqEngine;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/recovery/SoundEqEngine$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/jmgo/setting/recovery/SoundEqEngine$$ExternalSyntheticLambda0;-><init>()V

    const-wide/16 v3, 0x3e8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 141
    :cond_3
    :goto_0
    monitor-exit v0

    .line 142
    return-void

    .line 141
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method static synthetic lambda$handleRouteChanged$0()V
    .locals 3

    .line 135
    sget-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 136
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/SoundEqEngine;->serviceReady:Z

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->routeSupported(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    .line 137
    invoke-static {v1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->requested(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/jmgo/setting/recovery/SoundEqEngine;->active()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    sget-object v2, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    invoke-static {v2}, Lcom/jmgo/setting/recovery/SoundEqEngine;->savedBands(Landroid/content/Context;)[I

    move-result-object v2

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/SoundEqEngine;->ensure(Landroid/content/Context;[I)Z

    .line 138
    :cond_0
    monitor-exit v0

    .line 139
    return-void

    .line 138
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static neutral([I)Z
    .locals 4

    .line 42
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget v3, p0, v2

    if-eqz v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 43
    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static off(Landroid/content/Context;)Z
    .locals 4

    .line 181
    sget-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 182
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->disable(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return v2

    .line 183
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->savedBands(Landroid/content/Context;)[I

    move-result-object v1

    const-string v3, ""

    invoke-static {p0, v2, v1, v3}, Lcom/jmgo/setting/recovery/SoundEqEngine;->writeState(Landroid/content/Context;Z[ILjava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 184
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static onAccessibilityConnected(Landroid/content/Context;)V
    .locals 3

    .line 105
    sget-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 106
    :try_start_0
    const-string v1, "KD11CN"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 107
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    const/4 p0, 0x1

    sput-boolean p0, Lcom/jmgo/setting/recovery/SoundEqEngine;->serviceReady:Z

    .line 108
    sget-object p0, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    const-string v1, "audio"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    sput-object p0, Lcom/jmgo/setting/recovery/SoundEqEngine;->audio:Landroid/media/AudioManager;

    .line 109
    sget-object p0, Lcom/jmgo/setting/recovery/SoundEqEngine;->audio:Landroid/media/AudioManager;

    if-eqz p0, :cond_1

    sget-object p0, Lcom/jmgo/setting/recovery/SoundEqEngine;->routes:Landroid/media/AudioDeviceCallback;

    if-nez p0, :cond_1

    .line 110
    new-instance p0, Lcom/jmgo/setting/recovery/SoundEqEngine$1;

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine$1;-><init>()V

    sput-object p0, Lcom/jmgo/setting/recovery/SoundEqEngine;->routes:Landroid/media/AudioDeviceCallback;

    .line 118
    sget-object p0, Lcom/jmgo/setting/recovery/SoundEqEngine;->audio:Landroid/media/AudioManager;

    sget-object v1, Lcom/jmgo/setting/recovery/SoundEqEngine;->routes:Landroid/media/AudioDeviceCallback;

    sget-object v2, Lcom/jmgo/setting/recovery/SoundEqEngine;->MAIN:Landroid/os/Handler;

    invoke-virtual {p0, v1, v2}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V

    .line 120
    :cond_1
    sget-object p0, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->requested(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->savedBands(Landroid/content/Context;)[I

    move-result-object p0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->neutral([I)Z

    move-result p0

    if-nez p0, :cond_2

    sget-object p0, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    sget-object v1, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    .line 121
    invoke-static {v1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->savedBands(Landroid/content/Context;)[I

    move-result-object v1

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->ensure(Landroid/content/Context;[I)Z

    move-result p0

    if-nez p0, :cond_2

    .line 122
    const-string p0, "JMGO_EQ_ENGINE"

    const-string v1, "SHARED_EQ_RESTORE_NOT_AVAILABLE"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    :cond_2
    const-string p0, "JMGO_EQ_ENGINE"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "A11Y_READY sharedDsp=true active="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/jmgo/setting/recovery/SoundEqEngine;->active()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " requested="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    .line 124
    invoke-static {v2}, Lcom/jmgo/setting/recovery/SoundEqEngine;->requested(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 123
    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    monitor-exit v0

    .line 126
    return-void

    .line 125
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static onAccessibilityDestroyed(Landroid/content/Context;)V
    .locals 2

    .line 144
    sget-object p0, Lcom/jmgo/setting/recovery/SoundEqEngine;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 145
    const/4 v0, 0x0

    :try_start_0
    sput-boolean v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->serviceReady:Z

    .line 146
    sget-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->disable(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 147
    const-string v0, "JMGO_EQ_ENGINE"

    const-string v1, "SHARED_EQ_STOP_RESTORE_FAILED"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->audio:Landroid/media/AudioManager;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->routes:Landroid/media/AudioDeviceCallback;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_1

    .line 149
    :try_start_1
    sget-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->audio:Landroid/media/AudioManager;

    sget-object v1, Lcom/jmgo/setting/recovery/SoundEqEngine;->routes:Landroid/media/AudioDeviceCallback;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->unregisterAudioDeviceCallback(Landroid/media/AudioDeviceCallback;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 150
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 151
    :cond_1
    const/4 v0, 0x0

    :try_start_2
    sput-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->routes:Landroid/media/AudioDeviceCallback;

    sput-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->audio:Landroid/media/AudioManager;

    sput-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->owner:Landroid/content/Context;

    .line 152
    const-string v0, "JMGO_EQ_ENGINE"

    const-string v1, "A11Y_STOPPED sharedDsp=true"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    monitor-exit p0

    .line 154
    return-void

    .line 153
    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 34
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_eq_state_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static requested(Landroid/content/Context;)Z
    .locals 2

    .line 53
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "active"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static routeSupported(Landroid/content/Context;)Z
    .locals 7

    .line 69
    const/4 v0, 0x0

    if-eqz p0, :cond_7

    const-string v1, "KD11CN"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_4

    .line 70
    :cond_0
    const-string v1, "audio"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 71
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/media/AudioManager;->isBluetoothA2dpOn()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {p0}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result v1

    if-nez v1, :cond_6

    .line 72
    invoke-virtual {p0}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_3

    .line 73
    :cond_1
    nop

    .line 74
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object p0

    array-length v2, p0

    move v3, v0

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_5

    aget-object v5, p0, v3

    .line 75
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v5

    .line 76
    if-ne v5, v1, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    .line 77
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

    const/4 v6, 0x3

    if-eq v5, v6, :cond_4

    const/4 v6, 0x4

    if-eq v5, v6, :cond_4

    const/16 v6, 0xb

    if-eq v5, v6, :cond_4

    const/16 v6, 0x16

    if-eq v5, v6, :cond_4

    const/16 v6, 0xc

    if-ne v5, v6, :cond_3

    goto :goto_2

    .line 74
    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 85
    :cond_4
    :goto_2
    return v0

    .line 87
    :cond_5
    return v4

    .line 72
    :cond_6
    :goto_3
    return v0

    .line 69
    :cond_7
    :goto_4
    return v0
.end method

.method public static safeLevels([I)[S
    .locals 5

    .line 62
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->valid([I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 63
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_0

    aget v4, p0, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 64
    :cond_0
    const/4 v0, 0x5

    new-array v2, v0, [S

    .line 65
    nop

    :goto_1
    if-ge v1, v0, :cond_1

    aget v4, p0, v1

    sub-int/2addr v4, v3

    mul-int/lit8 v4, v4, 0x64

    int-to-short v4, v4

    aput-short v4, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 66
    :cond_1
    return-object v2

    .line 62
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "EQ range"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static savedBands(Landroid/content/Context;)[I
    .locals 6

    .line 47
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v0, 0x5

    new-array v1, v0, [I

    .line 48
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_0

    .line 49
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "g"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v5, 0x6

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/4 v5, -0x6

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    aput v4, v1, v3

    .line 48
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 50
    :cond_0
    return-object v1
.end method

.method public static select(Landroid/content/Context;[ILjava/lang/String;)Z
    .locals 6

    .line 169
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->valid([I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 170
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 171
    :try_start_0
    sget-boolean v2, Lcom/jmgo/setting/recovery/SoundEqEngine;->serviceReady:Z

    if-eqz v2, :cond_6

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->routeSupported(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_2

    .line 172
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->savedBands(Landroid/content/Context;)[I

    move-result-object v2

    .line 173
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->requested(Landroid/content/Context;)Z

    move-result v3

    .line 174
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->ensure(Landroid/content/Context;[I)Z

    move-result v4

    if-nez v4, :cond_2

    monitor-exit v0

    return v1

    .line 175
    :cond_2
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->neutral([I)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_3

    move v4, v5

    goto :goto_0

    :cond_3
    move v4, v1

    :goto_0
    invoke-static {p0, v4, p1, p2}, Lcom/jmgo/setting/recovery/SoundEqEngine;->writeState(Landroid/content/Context;Z[ILjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    monitor-exit v0

    return v5

    .line 176
    :cond_4
    if-eqz v3, :cond_5

    invoke-static {v2}, Lcom/jmgo/setting/recovery/SoundEqEngine;->neutral([I)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_1

    :cond_5
    move v5, v1

    :goto_1
    invoke-static {p0, v5, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->setEqEnabled(Landroid/content/Context;Z[I)Z

    .line 177
    monitor-exit v0

    return v1

    .line 171
    :cond_6
    :goto_2
    monitor-exit v0

    return v1

    .line 178
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static selected(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 52
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "profile"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static status(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 56
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->routeSupported(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s678:Ljava/lang/String;

    return-object p0

    .line 57
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundEqEngine;->active()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s679:Ljava/lang/String;

    return-object p0

    .line 58
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->requested(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s680:Ljava/lang/String;

    goto :goto_0

    :cond_2
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s681:Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method public static update(Landroid/content/Context;[I)Z
    .locals 7

    .line 156
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->valid([I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 157
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/SoundEqEngine;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 158
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->savedBands(Landroid/content/Context;)[I

    move-result-object v2

    .line 159
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->requested(Landroid/content/Context;)Z

    move-result v3

    .line 160
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->neutral([I)Z

    move-result v4

    if-nez v4, :cond_2

    sget-boolean v4, Lcom/jmgo/setting/recovery/SoundEqEngine;->serviceReady:Z

    if-eqz v4, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->routeSupported(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_2

    :cond_1
    monitor-exit v0

    return v1

    .line 161
    :cond_2
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->ensure(Landroid/content/Context;[I)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-static {p1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->neutral([I)Z

    move-result v4

    if-nez v4, :cond_3

    monitor-exit v0

    return v1

    .line 162
    :cond_3
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->neutral([I)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->disable(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_4

    monitor-exit v0

    return v1

    .line 163
    :cond_4
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->neutral([I)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_5

    move v4, v5

    goto :goto_0

    :cond_5
    move v4, v1

    :goto_0
    const-string v6, ""

    invoke-static {p0, v4, p1, v6}, Lcom/jmgo/setting/recovery/SoundEqEngine;->writeState(Landroid/content/Context;Z[ILjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    monitor-exit v0

    return v5

    .line 164
    :cond_6
    if-eqz v3, :cond_7

    invoke-static {v2}, Lcom/jmgo/setting/recovery/SoundEqEngine;->neutral([I)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_1

    :cond_7
    move v5, v1

    :goto_1
    invoke-static {p0, v5, v2}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->setEqEnabled(Landroid/content/Context;Z[I)Z

    .line 165
    monitor-exit v0

    return v1

    .line 166
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static valid([I)Z
    .locals 5

    .line 37
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    array-length v1, p0

    const/4 v2, 0x5

    if-eq v1, v2, :cond_0

    goto :goto_2

    .line 38
    :cond_0
    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_3

    aget v3, p0, v2

    const/4 v4, -0x6

    if-lt v3, v4, :cond_2

    const/4 v4, 0x6

    if-le v3, v4, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0

    .line 39
    :cond_3
    const/4 p0, 0x1

    return p0

    .line 37
    :cond_4
    :goto_2
    return v0
.end method

.method private static writeState(Landroid/content/Context;Z[ILjava/lang/String;)Z
    .locals 1

    .line 90
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 91
    const-string v0, "active"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-nez p3, :cond_0

    const-string p3, ""

    :cond_0
    const-string p1, "profile"

    invoke-interface {p0, p1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 92
    const/4 p1, 0x0

    :goto_0
    const/4 p3, 0x5

    if-ge p1, p3, :cond_1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "g"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    aget v0, p2, p1

    invoke-interface {p0, p3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 93
    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    .line 94
    if-nez p0, :cond_2

    const-string p1, "JMGO_EQ_ENGINE"

    const-string p2, "EQ_PREF_COMMIT_FAILED"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    :cond_2
    return p0
.end method
