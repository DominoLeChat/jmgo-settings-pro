.class public final Lcom/jmgo/setting/recovery/OemNativeAvcBridge;
.super Ljava/lang/Object;
.source "OemNativeAvcBridge.java"


# static fields
.field private static final GET:I = 0x407

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final PREF:Ljava/lang/String; = "jmgo_owned_native_avc_v1"

.field private static final SET:I = 0x1f

.field private static final TAG:Ljava/lang/String; = "JMGO_NATIVE_AVC"

.field private static audio:Landroid/media/AudioManager;

.field private static owner:Landroid/content/Context;

.field private static watcher:Landroid/media/AudioDeviceCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->LOCK:Ljava/lang/Object;

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 19
    invoke-static {}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->routeChanged()V

    return-void
.end method

.method public static available(Landroid/content/Context;)Z
    .locals 4

    .line 88
    sget-object v0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 89
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->speaker(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return v2

    .line 90
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->raw()I

    move-result v1

    .line 91
    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_2

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->owned(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    move v2, v3

    :cond_2
    monitor-exit v0

    return v2

    .line 92
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static clear(Landroid/content/Context;)Z
    .locals 0

    .line 100
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->state(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    return p0
.end method

.method private static exact(I)Z
    .locals 2

    .line 42
    if-ltz p0, :cond_0

    const/4 v0, 0x1

    if-gt p0, v0, :cond_0

    invoke-static {}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->raw()I

    move-result v1

    if-ne v1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 95
    sget-object v0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 96
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->speaker(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->owned(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->exact(I)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0

    .line 97
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method static synthetic lambda$routeChanged$0(Landroid/content/Context;)V
    .locals 2

    .line 159
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->onRouteChanged(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 160
    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v0, "JMGO_NATIVE_AVC"

    const-string v1, "AI_ROUTE_RECONCILE_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 161
    :goto_0
    return-void
.end method

.method static synthetic lambda$serviceAttached$1()V
    .locals 3

    .line 187
    sget-object v0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 188
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->owner:Landroid/content/Context;

    .line 189
    if-eqz v1, :cond_0

    invoke-static {v1}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->owned(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v1}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->recover(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 190
    const-string v1, "JMGO_NATIVE_AVC"

    const-string v2, "OEM_AVC_RESTART_RECOVERY_FAILED"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    monitor-exit v0

    return-void

    .line 193
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 194
    if-eqz v1, :cond_1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/DurableAiAudio;->onServiceReady(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 195
    const-string v0, "JMGO_NATIVE_AVC"

    const-string v1, "PERSISTENT_AI_REAPPLY_PENDING_ROUTE_OR_DRIVER"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    :cond_1
    return-void

    .line 193
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static owned(Landroid/content/Context;)Z
    .locals 2

    .line 85
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->state(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "pending"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private static raw()I
    .locals 5

    .line 35
    const/4 v0, -0x1

    :try_start_0
    const-string v1, "com.jmgo.setting.recovery.OemSoundBinderClient"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 36
    const-string v2, "getTvValue"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 37
    const/16 v2, 0x407

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 38
    instance-of v2, v1, Ljava/lang/Number;

    if-eqz v2, :cond_0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    .line 39
    :catchall_0
    move-exception v1

    const-string v2, "JMGO_NATIVE_AVC"

    const-string v3, "OEM_AVC_READ_FAILED"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private static recover(Landroid/content/Context;)Z
    .locals 5

    .line 107
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 108
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->owned(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    return v2

    .line 109
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->state(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "baseline"

    const/4 v4, -0x1

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 110
    const-string v3, "JMGO_NATIVE_AVC"

    if-eqz v1, :cond_2

    if-eq v1, v2, :cond_2

    .line 111
    const-string p0, "PENDING_BASELINE_INVALID"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 113
    :cond_2
    invoke-static {v1}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->exact(I)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-static {v1}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->write(I)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_0

    :cond_3
    move v2, v0

    .line 114
    :cond_4
    :goto_0
    if-nez v2, :cond_5

    .line 115
    const-string p0, "OEM_AVC_RESTORE_FAILED_KEEP_PENDING"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 117
    :cond_5
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->clear(Landroid/content/Context;)Z

    move-result p0

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OEM_AVC_BASELINE_RESTORED value="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " journalCleared="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    return p0
.end method

.method private static routeChanged()V
    .locals 4

    .line 150
    sget-object v0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->owner:Landroid/content/Context;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 151
    if-eqz v1, :cond_2

    .line 152
    invoke-static {v1}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->speaker(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 153
    sget-object v0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 154
    :try_start_1
    invoke-static {v1}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->owned(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v1}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->recover(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 155
    const-string v2, "JMGO_NATIVE_AVC"

    const-string v3, "OEM_AVC_ROUTE_CHANGE_RESTORE_FAILED"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    .line 158
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/jmgo/setting/recovery/OemNativeAvcBridge$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;)V

    const-string v1, "jmgo-aivs-route-reconcile"

    invoke-direct {v0, v2, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 161
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 163
    :cond_2
    return-void

    .line 150
    :catchall_1
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method public static serviceAttached(Landroid/content/Context;)V
    .locals 3

    .line 166
    if-eqz p0, :cond_3

    const-string v0, "KD11CN"

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 167
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 168
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->owner:Landroid/content/Context;

    .line 169
    sget-object p0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->audio:Landroid/media/AudioManager;

    if-nez p0, :cond_1

    .line 170
    sget-object p0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->owner:Landroid/content/Context;

    const-string v1, "audio"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    sput-object p0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->audio:Landroid/media/AudioManager;

    .line 171
    :cond_1
    sget-object p0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->audio:Landroid/media/AudioManager;

    if-eqz p0, :cond_2

    sget-object p0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->watcher:Landroid/media/AudioDeviceCallback;

    if-nez p0, :cond_2

    .line 172
    new-instance p0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge$1;

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge$1;-><init>()V

    sput-object p0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->watcher:Landroid/media/AudioDeviceCallback;

    .line 180
    sget-object p0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->audio:Landroid/media/AudioManager;

    sget-object v1, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->watcher:Landroid/media/AudioDeviceCallback;

    sget-object v2, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->MAIN:Landroid/os/Handler;

    invoke-virtual {p0, v1, v2}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V

    .line 182
    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 185
    new-instance p0, Ljava/lang/Thread;

    new-instance v0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "jmgo-native-avc-recovery"

    invoke-direct {p0, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 196
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 197
    return-void

    .line 182
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 166
    :cond_3
    :goto_0
    return-void
.end method

.method public static serviceDetached()V
    .locals 4

    .line 199
    sget-object v0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 200
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->owner:Landroid/content/Context;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->owner:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->owned(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->owner:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->recover(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 201
    const-string v1, "JMGO_NATIVE_AVC"

    const-string v2, "OEM_AVC_DETACH_RECOVERY_FAILED"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    :cond_0
    sget-object v1, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->audio:Landroid/media/AudioManager;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->watcher:Landroid/media/AudioDeviceCallback;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_1

    .line 203
    :try_start_1
    sget-object v1, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->audio:Landroid/media/AudioManager;

    sget-object v2, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->watcher:Landroid/media/AudioDeviceCallback;

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->unregisterAudioDeviceCallback(Landroid/media/AudioDeviceCallback;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 204
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v1

    :try_start_2
    const-string v2, "JMGO_NATIVE_AVC"

    const-string v3, "UNREGISTER_FAILED"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 206
    :cond_1
    :goto_1
    const/4 v1, 0x0

    sput-object v1, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->watcher:Landroid/media/AudioDeviceCallback;

    sput-object v1, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->audio:Landroid/media/AudioManager;

    sput-object v1, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->owner:Landroid/content/Context;

    .line 207
    monitor-exit v0

    .line 208
    return-void

    .line 207
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method public static setEnabled(Landroid/content/Context;Z)Z
    .locals 5

    .line 123
    sget-object v0, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 124
    const/4 v1, 0x0

    if-nez p0, :cond_0

    :try_start_0
    monitor-exit v0

    return v1

    .line 146
    :catchall_0
    move-exception p0

    goto/16 :goto_1

    .line 125
    :cond_0
    if-nez p1, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->recover(Landroid/content/Context;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 126
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->speaker(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_2

    monitor-exit v0

    return v1

    .line 127
    :cond_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->owned(Landroid/content/Context;)Z

    move-result p1

    const/4 v2, 0x1

    if-eqz p1, :cond_3

    invoke-static {v2}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->exact(I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 128
    :cond_3
    invoke-static {}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->raw()I

    move-result p1

    .line 129
    if-eqz p1, :cond_4

    .line 130
    const-string p0, "JMGO_NATIVE_AVC"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OEM_AVC_REFUSE_EXTERNAL_STATE baseline="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    monitor-exit v0

    return v1

    .line 134
    :cond_4
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->state(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "pending"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "baseline"

    .line 135
    invoke-interface {v3, v4, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v3

    if-nez v3, :cond_5

    .line 136
    const-string p0, "JMGO_NATIVE_AVC"

    const-string p1, "OEM_AVC_JOURNAL_COMMIT_FAILED"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v0

    return v1

    .line 138
    :cond_5
    invoke-static {v2}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->write(I)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->speaker(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_6

    goto :goto_0

    .line 143
    :cond_6
    const-string p0, "JMGO_NATIVE_AVC"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OEM_AVC_ON_ACK_ONLY baseline="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " acousticAcceptance=PENDING"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    monitor-exit v0

    return v2

    .line 139
    :cond_7
    :goto_0
    const-string p1, "JMGO_NATIVE_AVC"

    const-string v2, "OEM_AVC_ACTIVATION_REJECTED"

    invoke-static {p1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->recover(Landroid/content/Context;)Z

    .line 141
    monitor-exit v0

    return v1

    .line 146
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static speaker(Landroid/content/Context;)Z
    .locals 7

    .line 61
    const/4 v0, 0x0

    if-eqz p0, :cond_7

    const-string v1, "KD11CN"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 63
    :cond_0
    :try_start_0
    const-string v1, "audio"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 64
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/media/AudioManager;->isBluetoothA2dpOn()Z

    move-result v1

    if-nez v1, :cond_6

    .line 65
    invoke-virtual {p0}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {p0}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_3

    .line 66
    :cond_1
    nop

    .line 67
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object p0

    array-length v2, p0

    move v3, v0

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_5

    aget-object v5, p0, v3

    .line 68
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    if-ne v5, v1, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    .line 70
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

    .line 67
    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 79
    :cond_4
    :goto_2
    return v0

    .line 81
    :cond_5
    return v4

    .line 65
    :cond_6
    :goto_3
    return v0

    .line 82
    :catchall_0
    move-exception p0

    const-string v1, "JMGO_NATIVE_AVC"

    const-string v2, "ROUTE_CHECK_FAILED"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0

    .line 61
    :cond_7
    :goto_4
    return v0
.end method

.method private static state(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 31
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_owned_native_avc_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static write(I)Z
    .locals 8

    .line 45
    const-string v0, "JMGO_NATIVE_AVC"

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p0, :cond_0

    if-eq p0, v1, :cond_0

    return v2

    .line 46
    :cond_0
    nop

    .line 48
    :try_start_0
    const-string v3, "com.jmgo.setting.recovery.OemSoundBinderClient"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 49
    const-string v4, "setTvValue"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5, v6, v7}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 50
    const/16 v4, 0x1f

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, -0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v4, v5, v6}, [Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 51
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    goto :goto_0

    :catchall_0
    move-exception v3

    const-string v4, "OEM_AVC_WRITE_FAILED"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v3, v2

    .line 53
    :goto_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->exact(I)Z

    move-result v4

    .line 54
    if-eqz v3, :cond_1

    if-nez v4, :cond_2

    .line 55
    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "OEM_AVC_SET_FAILED requested="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v5, " accepted="

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v5, " readback="

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 56
    invoke-static {}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->raw()I

    move-result v5

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 55
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    :cond_2
    if-eqz v3, :cond_3

    if-eqz v4, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    return v1
.end method
