.class public final Lcom/jmgo/setting/recovery/SoundOutputVisibility;
.super Ljava/lang/Object;
.source "SoundOutputVisibility.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "JMGO_AUDIO_OUTPUT_3784"

.field private static callback:Landroid/media/AudioDeviceCallback;

.field private static manager:Landroid/media/AudioManager;

.field private static watched:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->MAIN:Landroid/os/Handler;

    .line 21
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->watched:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/os/Handler;
    .locals 1

    .line 16
    sget-object v0, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$100(Landroid/content/Context;)V
    .locals 0

    .line 16
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->render(Landroid/content/Context;)V

    return-void
.end method

.method public static declared-synchronized bind(Landroid/content/Context;Landroid/view/View;)V
    .locals 3

    const-class v0, Lcom/jmgo/setting/recovery/SoundOutputVisibility;

    monitor-enter v0

    .line 65
    if-nez p1, :cond_0

    monitor-exit v0

    return-void

    .line 66
    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->watched:Ljava/lang/ref/WeakReference;

    .line 67
    sget-object p1, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->manager:Landroid/media/AudioManager;

    if-eqz p1, :cond_1

    sget-object p1, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->callback:Landroid/media/AudioDeviceCallback;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz p1, :cond_1

    .line 68
    :try_start_1
    sget-object p1, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->manager:Landroid/media/AudioManager;

    sget-object v1, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->callback:Landroid/media/AudioDeviceCallback;

    invoke-virtual {p1, v1}, Landroid/media/AudioManager;->unregisterAudioDeviceCallback(Landroid/media/AudioDeviceCallback;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 69
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p1

    :try_start_2
    const-string v1, "JMGO_AUDIO_OUTPUT_3784"

    const-string v2, "OUTPUT_UNREGISTER_FAILED"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 70
    :cond_1
    :goto_1
    const-string p1, "audio"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    sput-object p1, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->manager:Landroid/media/AudioManager;

    .line 71
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 72
    sget-object p1, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->manager:Landroid/media/AudioManager;

    if-eqz p1, :cond_2

    .line 73
    new-instance p1, Lcom/jmgo/setting/recovery/SoundOutputVisibility$1;

    invoke-direct {p1, p0}, Lcom/jmgo/setting/recovery/SoundOutputVisibility$1;-><init>(Landroid/content/Context;)V

    sput-object p1, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->callback:Landroid/media/AudioDeviceCallback;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 81
    :try_start_3
    sget-object p1, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->manager:Landroid/media/AudioManager;

    sget-object v1, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->callback:Landroid/media/AudioDeviceCallback;

    sget-object v2, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->MAIN:Landroid/os/Handler;

    invoke-virtual {p1, v1, v2}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 82
    :goto_2
    goto :goto_3

    :catchall_1
    move-exception p1

    :try_start_4
    const-string v1, "JMGO_AUDIO_OUTPUT_3784"

    const-string v2, "OUTPUT_WATCH_FAILED"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2

    .line 84
    :cond_2
    :goto_3
    sget-object p1, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/SoundOutputVisibility$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/SoundOutputVisibility$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 85
    monitor-exit v0

    return-void

    .line 64
    :catchall_2
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p0
.end method

.method public static hasAlternative(Landroid/content/Context;)Z
    .locals 7

    .line 41
    const-string v0, "JMGO_AUDIO_OUTPUT_3784"

    const/4 v1, 0x1

    :try_start_0
    const-string v2, "audio"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 42
    if-nez p0, :cond_0

    return v1

    .line 43
    :cond_0
    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object p0

    .line 44
    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, p0, v4

    .line 45
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v6

    invoke-static {v6}, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->isAlternative(I)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 46
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ALTERNATIVE_CONNECTED type="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    return v1

    .line 44
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 50
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ONLY_BUILTIN_OUTPUT connected_count="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length p0, p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    return v3

    .line 52
    :catchall_0
    move-exception p0

    .line 53
    const-string v2, "OUTPUT_QUERY_UNAVAILABLE_KEEP_VISIBLE"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 54
    return v1
.end method

.method private static isAlternative(I)Z
    .locals 1

    .line 24
    const/16 v0, 0x9

    if-eq p0, v0, :cond_1

    const/16 v0, 0xa

    if-eq p0, v0, :cond_1

    const/16 v0, 0x1d

    if-eq p0, v0, :cond_1

    const/16 v0, 0x8

    if-eq p0, v0, :cond_1

    const/4 v0, 0x7

    if-eq p0, v0, :cond_1

    const/16 v0, 0x1a

    if-eq p0, v0, :cond_1

    const/16 v0, 0x1b

    if-eq p0, v0, :cond_1

    const/16 v0, 0xb

    if-eq p0, v0, :cond_1

    const/16 v0, 0x16

    if-eq p0, v0, :cond_1

    const/16 v0, 0xc

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x6

    if-eq p0, v0, :cond_1

    const/16 v0, 0x13

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static synthetic lambda$bind$0(Landroid/content/Context;)V
    .locals 0

    .line 84
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->render(Landroid/content/Context;)V

    return-void
.end method

.method private static render(Landroid/content/Context;)V
    .locals 2

    .line 58
    sget-object v0, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->watched:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 59
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 60
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->hasAlternative(Landroid/content/Context;)Z

    move-result p0

    .line 61
    if-eqz p0, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OUTPUT_ROW "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p0, :cond_2

    const-string p0, "VISIBLE"

    goto :goto_1

    :cond_2
    const-string p0, "HIDDEN"

    :goto_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "JMGO_AUDIO_OUTPUT_3784"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    return-void

    .line 59
    :cond_3
    :goto_2
    return-void
.end method
