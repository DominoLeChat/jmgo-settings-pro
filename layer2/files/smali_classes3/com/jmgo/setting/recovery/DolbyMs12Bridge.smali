.class public final Lcom/jmgo/setting/recovery/DolbyMs12Bridge;
.super Ljava/lang/Object;
.source "DolbyMs12Bridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;
    }
.end annotation


# static fields
.field private static final ACTION:Ljava/lang/String; = "com.dolby.android.audio.service.IDolbyAudioService"

.field private static final FEATURE_DIALOGUE:I = 0x6

.field private static final FEATURE_DIALOGUE_ALL:I = 0x19

.field private static final FEATURE_DRC_BOOST_MULTI:I = 0x8

.field private static final FEATURE_DRC_BOOST_STEREO:I = 0x9

.field private static final FEATURE_DRC_CUT_MULTI:I = 0xa

.field private static final FEATURE_DRC_CUT_STEREO:I = 0xb

.field private static final FEATURE_DRC_MODE_MULTI:I = 0xc

.field private static final FEATURE_DRC_MODE_STEREO:I = 0xd

.field private static final FEATURE_LEVELER:I = 0x13

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final PACKAGE:Ljava/lang/String; = "com.dolby.android.audio.service"

.field private static final READ_CODES:[I

.field private static final SNAP_PREF:Ljava/lang/String; = "jmgo_dolby_drc_owned_snapshot_v1"

.field private static final SPEECH_PREF:Ljava/lang/String; = "jmgo_dolby_speech_session_v1"

.field private static final TAG:Ljava/lang/String; = "JMGO_DOLBY_MS12"

.field private static final TX_DIALOGUE_ALL_RANGE:I = 0x38

.field private static final TX_DIALOGUE_RANGE:I = 0x37

.field private static final TX_IS_SUPPORTED:I = 0x4d

.field private static final TX_LEVELER_RANGE:I = 0x31

.field private static final TX_MULTI_BOOST_RANGE:I = 0x19

.field private static final TX_MULTI_CUT_RANGE:I = 0x1c

.field private static final TX_MULTI_DRC_BOOST:I = 0x18

.field private static final TX_MULTI_DRC_CUT:I = 0x1b

.field private static final TX_MULTI_DRC_MODE:I = 0x16

.field private static final TX_SET_DIALOGUE_ALL:I = 0xb

.field private static final TX_SET_MULTI_DRC_BOOST:I = 0x17

.field private static final TX_SET_MULTI_DRC_CUT:I = 0x1a

.field private static final TX_SET_MULTI_DRC_MODE:I = 0x15

.field private static final TX_SET_STEREO_DRC_BOOST:I = 0x23

.field private static final TX_SET_STEREO_DRC_CUT:I = 0x26

.field private static final TX_SET_STEREO_DRC_MODE:I = 0x11

.field private static final TX_STEREO_BOOST_RANGE:I = 0x25

.field private static final TX_STEREO_CUT_RANGE:I = 0x28

.field private static final TX_STEREO_DRC_BOOST:I = 0x24

.field private static final TX_STEREO_DRC_CUT:I = 0x27

.field private static final TX_STEREO_DRC_MODE:I = 0x12

.field private static final WRITE_CODES:[I

.field private static allDialogueSupported:Z

.field private static binding:Z

.field private static connected:Z

.field private static connection:Landroid/content/ServiceConnection;

.field private static currentBase:[I

.field private static last:Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

.field private static live:Landroid/os/IBinder;

.field private static nightActive:Z

.field private static owner:Landroid/content/Context;

.field private static routeWatcher:Landroid/media/AudioDeviceCallback;

.field private static speechActive:Z


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 65
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->MAIN:Landroid/os/Handler;

    .line 66
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->LOCK:Ljava/lang/Object;

    .line 88
    new-instance v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    const/4 v12, -0x1

    const-string v13, "NOT_PROBED"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    const/4 v11, -0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v13}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;-><init>(ZZZZIIIIIIILjava/lang/String;)V

    sput-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->last:Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    .line 245
    const/4 v0, 0x6

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->READ_CODES:[I

    .line 249
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->WRITE_CODES:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x12
        0x24
        0x27
        0x16
        0x18
        0x1b
    .end array-data

    :array_1
    .array-data 4
        0x11
        0x23
        0x26
        0x15
        0x17
        0x1a
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/os/IBinder;I)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 29
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->supports(Landroid/os/IBinder;I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Landroid/os/IBinder;I)[I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 29
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->range(Landroid/os/IBinder;I)[I

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000(Landroid/content/Context;Landroid/os/IBinder;)V
    .locals 0

    .line 29
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->recoverPendingState(Landroid/content/Context;Landroid/os/IBinder;)V

    return-void
.end method

.method static synthetic access$1100(Landroid/content/Context;Landroid/os/IBinder;)V
    .locals 0

    .line 29
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->recoverPendingSpeech(Landroid/content/Context;Landroid/os/IBinder;)V

    return-void
.end method

.method static synthetic access$1202(Z)Z
    .locals 0

    .line 29
    sput-boolean p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->nightActive:Z

    return p0
.end method

.method static synthetic access$1302(Z)Z
    .locals 0

    .line 29
    sput-boolean p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speechActive:Z

    return p0
.end method

.method static synthetic access$200(Landroid/os/IBinder;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 29
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->value(Landroid/os/IBinder;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$300()Ljava/lang/Object;
    .locals 1

    .line 29
    sget-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$402(Landroid/os/IBinder;)Landroid/os/IBinder;
    .locals 0

    .line 29
    sput-object p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    return-object p0
.end method

.method static synthetic access$502(Z)Z
    .locals 0

    .line 29
    sput-boolean p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->allDialogueSupported:Z

    return p0
.end method

.method static synthetic access$602(Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;)Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;
    .locals 0

    .line 29
    sput-object p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->last:Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    return-object p0
.end method

.method static synthetic access$702(Z)Z
    .locals 0

    .line 29
    sput-boolean p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->connected:Z

    return p0
.end method

.method static synthetic access$802(Z)Z
    .locals 0

    .line 29
    sput-boolean p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->binding:Z

    return p0
.end method

.method static synthetic access$900()Landroid/content/Context;
    .locals 1

    .line 29
    sget-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->owner:Landroid/content/Context;

    return-object v0
.end method

.method private static call(Landroid/os/IBinder;ILjava/lang/Integer;Z)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 104
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 106
    :try_start_0
    const-string v2, "com.dolby.android.audio.service.IDolbyAudioService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 107
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 108
    :cond_0
    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 110
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 111
    if-eqz p3, :cond_1

    invoke-virtual {v1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 113
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 111
    return-object p0

    .line 112
    :cond_1
    :try_start_1
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 113
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 112
    return-object p0

    .line 109
    :cond_2
    :try_start_2
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "TRANSACTION_NOT_SUPPORTED_"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 113
    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p0
.end method

.method private static clearBaseline(Landroid/content/Context;)Z
    .locals 0

    .line 289
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    return p0
.end method

.method public static detach()V
    .locals 3

    .line 460
    sget-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 461
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->owner:Landroid/content/Context;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->connection:Landroid/content/ServiceConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    .line 462
    :try_start_1
    sget-object v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->owner:Landroid/content/Context;

    sget-object v2, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->connection:Landroid/content/ServiceConnection;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 463
    :cond_0
    :goto_0
    const/4 v1, 0x0

    :try_start_2
    sput-object v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->owner:Landroid/content/Context;

    sput-object v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->connection:Landroid/content/ServiceConnection;

    const/4 v2, 0x0

    sput-boolean v2, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->binding:Z

    sput-boolean v2, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->connected:Z

    sput-object v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    sput-boolean v2, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->nightActive:Z

    .line 464
    sput-boolean v2, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speechActive:Z

    sput-boolean v2, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->allDialogueSupported:Z

    .line 465
    monitor-exit v0

    .line 466
    return-void

    .line 465
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method private static equalsDrc([I[I)Z
    .locals 0

    .line 259
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p0

    return p0
.end method

.method public static getLastStatus()Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;
    .locals 2

    .line 152
    sget-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->last:Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static isNightEnabled(Landroid/content/Context;)Z
    .locals 1

    .line 304
    sget-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 305
    if-eqz p0, :cond_0

    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speakerOnly(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    if-eqz p0, :cond_0

    sget-boolean p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->nightActive:Z

    if-eqz p0, :cond_0

    sget-object p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->currentBase:[I

    if-eqz p0, :cond_0

    sget-object p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->last:Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    iget-boolean p0, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->drcSupported:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    .line 307
    :catchall_0
    move-exception p0

    goto :goto_1

    .line 305
    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0

    .line 307
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static isSpeechEnabled(Landroid/content/Context;)Z
    .locals 1

    .line 410
    sget-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 411
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speakerOnly(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    if-eqz p0, :cond_0

    sget-boolean p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speechActive:Z

    if-eqz p0, :cond_0

    sget-boolean p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->allDialogueSupported:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0

    .line 413
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static nativeAllDialogueSet(Landroid/os/IBinder;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 386
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x0

    const/16 v1, 0xb

    invoke-static {p0, v1, p1, v0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->call(Landroid/os/IBinder;ILjava/lang/Integer;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 387
    if-nez p0, :cond_0

    .line 388
    const/4 p0, 0x1

    return p0

    .line 387
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DIALOGUE_ALL_NATIVE_REJECTED "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static probe(Landroid/content/Context;)V
    .locals 15

    .line 154
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speakerOnly(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 155
    sget-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    new-instance p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    const-string v13, "NOT_SPEAKER_ROUTE"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    const/4 v11, -0x1

    const/4 v12, -0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v13}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;-><init>(ZZZZIIIIIIILjava/lang/String;)V

    sput-object p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->last:Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    .line 156
    monitor-exit v0

    .line 157
    return-void

    .line 156
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 159
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 160
    :try_start_1
    sget-boolean v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->binding:Z

    if-nez v1, :cond_3

    sget-boolean v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->connected:Z

    if-eqz v1, :cond_1

    goto/16 :goto_2

    .line 161
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->owner:Landroid/content/Context;

    .line 162
    const/4 p0, 0x1

    sput-boolean p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->binding:Z

    .line 163
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 164
    new-instance v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$1;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$1;-><init>()V

    .line 224
    sget-object v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_2
    sput-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->connection:Landroid/content/ServiceConnection;

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 226
    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.dolby.android.audio.service.IDolbyAudioService"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "com.dolby.android.audio.service"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 227
    sget-object v3, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->owner:Landroid/content/Context;

    invoke-virtual {v3, v2, v0, p0}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p0

    if-nez p0, :cond_2

    .line 228
    sget-object p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->LOCK:Ljava/lang/Object;

    monitor-enter p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 229
    :try_start_4
    sput-boolean v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->binding:Z

    .line 230
    new-instance v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    const-string v14, "BIND_REJECTED"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    const/4 v11, -0x1

    const/4 v12, -0x1

    const/4 v13, -0x1

    move-object v2, v0

    invoke-direct/range {v2 .. v14}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;-><init>(ZZZZIIIIIIILjava/lang/String;)V

    sput-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->last:Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    .line 232
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 233
    :try_start_5
    const-string p0, "JMGO_DOLBY_MS12"

    const-string v0, "DOLBY_BIND_REJECTED"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_0

    .line 232
    :catchall_1
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 242
    :cond_2
    :goto_0
    goto :goto_1

    .line 235
    :catchall_2
    move-exception p0

    .line 236
    sget-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 237
    :try_start_8
    sput-boolean v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->binding:Z

    .line 238
    new-instance v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    const-string v14, "BIND_EXCEPTION"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    const/4 v11, -0x1

    const/4 v12, -0x1

    const/4 v13, -0x1

    move-object v2, v1

    invoke-direct/range {v2 .. v14}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;-><init>(ZZZZIIIIIIILjava/lang/String;)V

    sput-object v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->last:Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    .line 240
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 241
    const-string v0, "JMGO_DOLBY_MS12"

    const-string v1, "DOLBY_BIND_ERROR"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 243
    :goto_1
    return-void

    .line 240
    :catchall_3
    move-exception p0

    :try_start_9
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    throw p0

    .line 224
    :catchall_4
    move-exception p0

    :try_start_a
    monitor-exit v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    throw p0

    .line 160
    :cond_3
    :goto_2
    :try_start_b
    monitor-exit v0

    return-void

    .line 163
    :catchall_5
    move-exception p0

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    throw p0
.end method

.method private static range(Landroid/os/IBinder;I)[I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 122
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, p1, v0, v1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->call(Landroid/os/IBinder;ILjava/lang/Integer;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    .line 123
    if-eqz p0, :cond_0

    array-length v0, p0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    const/4 v0, 0x0

    aget v2, p0, v0

    if-ltz v2, :cond_0

    aget v1, p0, v1

    aget v0, p0, v0

    if-lt v1, v0, :cond_0

    .line 125
    return-object p0

    .line 124
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNEXPECTED_RANGE_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readDrc(Landroid/os/IBinder;)[I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 254
    sget-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->READ_CODES:[I

    array-length v0, v0

    new-array v0, v0, [I

    .line 255
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->READ_CODES:[I

    array-length v2, v2

    if-ge v1, v2, :cond_0

    sget-object v2, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->READ_CODES:[I

    aget v2, v2, v1

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->value(Landroid/os/IBinder;I)I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 256
    :cond_0
    return-object v0
.end method

.method private static recoverPendingSpeech(Landroid/content/Context;Landroid/os/IBinder;)V
    .locals 3

    .line 391
    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speechStore(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "pending"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 392
    :cond_0
    sget-boolean v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->allDialogueSupported:Z

    const-string v1, "JMGO_DOLBY_MS12"

    if-nez v0, :cond_1

    .line 393
    const-string p0, "DOLBY_SPEECH_RECOVERY_UNSUPPORTED"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    return-void

    .line 397
    :cond_1
    :try_start_0
    invoke-static {p1, v2}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->nativeAllDialogueSet(Landroid/os/IBinder;I)Z

    .line 398
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speechStore(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 399
    sput-boolean v2, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speechActive:Z

    .line 400
    const-string p0, "DOLBY_SPEECH_NEUTRAL_DEFAULT_RECOVERED"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 401
    :cond_2
    const-string p0, "DOLBY_SPEECH_PREF_CLEAR_FAILED"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 402
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    const-string p1, "DOLBY_SPEECH_RECOVERY_FAILED"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 403
    :goto_1
    return-void

    .line 391
    :cond_3
    :goto_2
    return-void
.end method

.method private static recoverPendingState(Landroid/content/Context;Landroid/os/IBinder;)V
    .locals 2

    .line 292
    const-string v0, "JMGO_DOLBY_MS12"

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_2

    .line 293
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->storedBaseline(Landroid/content/Context;)[I

    move-result-object v1

    .line 294
    if-nez v1, :cond_1

    return-void

    .line 296
    :cond_1
    :try_start_0
    invoke-static {p1, v1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->setDrc(Landroid/os/IBinder;[I)V

    .line 297
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->clearBaseline(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 298
    const/4 p0, 0x0

    sput-object p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->currentBase:[I

    const/4 p0, 0x0

    sput-boolean p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->nightActive:Z

    .line 299
    const-string p0, "DOLBY_DRC_RECOVERED_ORIGINAL_STATE"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 300
    :cond_2
    const-string p0, "DOLBY_DRC_RECOVERY_PREF_CLEAR_FAILED"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 301
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    const-string p1, "DOLBY_DRC_RECOVERY_FAILED"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 302
    :goto_1
    return-void

    .line 292
    :cond_3
    :goto_2
    return-void
.end method

.method private static setDrc(Landroid/os/IBinder;[I)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 262
    if-eqz p1, :cond_3

    array-length v0, p1

    const/4 v1, 0x6

    if-ne v0, v1, :cond_3

    .line 265
    new-array v0, v1, [I

    fill-array-data v0, :array_0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    .line 266
    sget-object v5, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->WRITE_CODES:[I

    aget v5, v5, v4

    aget v6, p1, v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {p0, v5, v6, v2}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->call(Landroid/os/IBinder;ILjava/lang/Integer;Z)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 267
    if-nez v5, :cond_0

    .line 265
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 267
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "DOLBY_SET_REJECTED "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " RC="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 269
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->readDrc(Landroid/os/IBinder;)[I

    move-result-object p0

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->equalsDrc([I[I)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 271
    return-void

    .line 270
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "DOLBY_DRC_READBACK_MISMATCH"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 263
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "DRC_SNAPSHOT_REQUIRED"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :array_0
    .array-data 4
        0x1
        0x2
        0x4
        0x5
        0x0
        0x3
    .end array-data
.end method

.method public static setNightEnabled(Landroid/content/Context;Z)Z
    .locals 10

    .line 316
    sget-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 317
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speakerOnly(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_9

    sget-object v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    if-eqz v1, :cond_9

    sget-object v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->last:Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    iget-boolean v1, v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->bound:Z

    if-eqz v1, :cond_9

    sget-object v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->last:Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    iget-boolean v1, v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->drcSupported:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 322
    :cond_0
    const/4 v1, 0x1

    if-eqz p1, :cond_5

    .line 323
    :try_start_1
    sget-boolean v3, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->nightActive:Z

    if-eqz v3, :cond_1

    sget-object v3, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->currentBase:[I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v3, :cond_1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    return v1

    .line 324
    :cond_1
    :try_start_3
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "pending"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 325
    const-string p0, "JMGO_DOLBY_MS12"

    const-string v1, "DOLBY_DRC_STALE_PENDING_RESTORE_REQUIRED"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 326
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    return v2

    .line 328
    :cond_2
    :try_start_5
    sget-object v3, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    invoke-static {v3}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->readDrc(Landroid/os/IBinder;)[I

    move-result-object v3

    .line 330
    sget-object v4, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    const/16 v5, 0x25

    invoke-static {v4, v5}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->range(Landroid/os/IBinder;I)[I

    move-result-object v4

    .line 331
    sget-object v5, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    const/16 v6, 0x28

    invoke-static {v5, v6}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->range(Landroid/os/IBinder;I)[I

    move-result-object v5

    .line 332
    sget-object v6, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    const/16 v7, 0x19

    invoke-static {v6, v7}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->range(Landroid/os/IBinder;I)[I

    move-result-object v6

    .line 333
    sget-object v7, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    const/16 v8, 0x1c

    invoke-static {v7, v8}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->range(Landroid/os/IBinder;I)[I

    move-result-object v7

    .line 334
    aget v8, v4, v2

    const/16 v9, 0x64

    if-gt v8, v9, :cond_4

    aget v8, v5, v2

    if-gt v8, v9, :cond_4

    aget v8, v6, v2

    if-gt v8, v9, :cond_4

    aget v8, v7, v2

    if-gt v8, v9, :cond_4

    aget v4, v4, v1

    if-lt v4, v9, :cond_4

    aget v4, v5, v1

    if-lt v4, v9, :cond_4

    aget v4, v6, v1

    if-lt v4, v9, :cond_4

    aget v4, v7, v1

    if-lt v4, v9, :cond_4

    .line 337
    const/4 v4, 0x6

    new-array v4, v4, [I

    fill-array-data v4, :array_0

    .line 338
    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->writeBaseline(Landroid/content/Context;[I)Z

    move-result v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz v5, :cond_3

    .line 341
    :try_start_6
    sget-object v5, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    invoke-static {v5, v4}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->setDrc(Landroid/os/IBinder;[I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 350
    nop

    .line 351
    :try_start_7
    sput-object v3, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->currentBase:[I

    sput-boolean v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->nightActive:Z

    .line 352
    const-string p0, "JMGO_DOLBY_MS12"

    const-string v3, "DOLBY_DRC_NATIVE_ON_STEREO_AND_5_1_RF"

    invoke-static {p0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 353
    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    return v1

    .line 342
    :catchall_0
    move-exception v1

    .line 344
    :try_start_9
    sget-object v4, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    invoke-static {v4, v3}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->setDrc(Landroid/os/IBinder;[I)V

    .line 345
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->clearBaseline(Landroid/content/Context;)Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 348
    goto :goto_0

    .line 346
    :catchall_1
    move-exception p0

    .line 347
    :try_start_a
    const-string v3, "JMGO_DOLBY_MS12"

    const-string v4, "DOLBY_DRC_ROLLBACK_FAILED"

    invoke-static {v3, v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 349
    :goto_0
    throw v1

    .line 339
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "SNAPSHOT_PERSIST_FAILED"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 336
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "DOLBY_UNEXPECTED_DRC_STRENGTH_RANGE"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 355
    :cond_5
    sget-object v3, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->currentBase:[I

    if-nez v3, :cond_6

    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->storedBaseline(Landroid/content/Context;)[I

    move-result-object v3

    goto :goto_1

    :cond_6
    sget-object v3, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->currentBase:[I

    .line 356
    :goto_1
    if-nez v3, :cond_7

    .line 357
    const-string p0, "JMGO_DOLBY_MS12"

    const-string v1, "DOLBY_DRC_NO_OWNED_SESSION"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 358
    :try_start_b
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    return v2

    .line 360
    :cond_7
    :try_start_c
    sget-object v4, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    invoke-static {v4, v3}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->setDrc(Landroid/os/IBinder;[I)V

    .line 361
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->clearBaseline(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_8

    .line 362
    const-string p0, "JMGO_DOLBY_MS12"

    const-string v1, "DOLBY_DRC_PREF_CLEAR_FAILED"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    .line 363
    :try_start_d
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    return v2

    .line 365
    :cond_8
    const/4 p0, 0x0

    :try_start_e
    sput-object p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->currentBase:[I

    sput-boolean v2, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->nightActive:Z

    .line 366
    const-string p0, "JMGO_DOLBY_MS12"

    const-string v3, "DOLBY_DRC_NATIVE_OFF_ORIGINAL_RESTORED"

    invoke-static {p0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    .line 367
    :try_start_f
    monitor-exit v0

    return v1

    .line 368
    :catchall_2
    move-exception p0

    .line 369
    const-string v1, "JMGO_DOLBY_MS12"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DOLBY_DRC_CHANGE_FAILED requested="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 370
    monitor-exit v0

    return v2

    .line 318
    :cond_9
    :goto_2
    const-string p0, "JMGO_DOLBY_MS12"

    const-string p1, "DOLBY_DRC_UNAVAILABLE_ROUTE_OR_CAPABILITY"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    monitor-exit v0

    return v2

    .line 372
    :catchall_3
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    throw p0

    nop

    :array_0
    .array-data 4
        0x1
        0x64
        0x64
        0x1
        0x64
        0x64
    .end array-data
.end method

.method public static setSpeechEnabled(Landroid/content/Context;Z)Z
    .locals 5

    .line 416
    sget-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 417
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speakerOnly(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_7

    sget-object v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    if-eqz v1, :cond_7

    sget-object v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->last:Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    iget-boolean v1, v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->bound:Z

    if-eqz v1, :cond_7

    sget-boolean v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->allDialogueSupported:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 422
    :cond_0
    const/4 v1, 0x1

    if-eqz p1, :cond_4

    .line 423
    :try_start_1
    sget-boolean v3, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speechActive:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v3, :cond_1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    return v1

    .line 424
    :cond_1
    :try_start_3
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speechStore(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "pending"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 425
    const-string p0, "JMGO_DOLBY_MS12"

    const-string v1, "DOLBY_SPEECH_PENDING_RECOVERY_REQUIRED"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 426
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    return v2

    .line 429
    :cond_2
    :try_start_5
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speechStore(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "pending"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-nez v3, :cond_3

    .line 430
    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    return v2

    .line 432
    :cond_3
    :try_start_7
    sget-object v3, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    const/16 v4, 0x8

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->nativeAllDialogueSet(Landroid/os/IBinder;I)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 441
    nop

    .line 442
    :try_start_8
    sput-boolean v1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speechActive:Z

    .line 443
    const-string p0, "JMGO_DOLBY_MS12"

    const-string v3, "DOLBY_SPEECH_ALL_NATIVE_ON_ACK_ONLY_8_OF_12"

    invoke-static {p0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 444
    :try_start_9
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    return v1

    .line 433
    :catchall_0
    move-exception v1

    .line 435
    :try_start_a
    sget-object v3, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    invoke-static {v3, v2}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->nativeAllDialogueSet(Landroid/os/IBinder;I)Z

    .line 436
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speechStore(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 439
    goto :goto_0

    .line 437
    :catchall_1
    move-exception p0

    .line 438
    :try_start_b
    const-string v3, "JMGO_DOLBY_MS12"

    const-string v4, "DOLBY_SPEECH_ROLLBACK_FAILED"

    invoke-static {v3, v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 440
    :goto_0
    throw v1

    .line 446
    :cond_4
    sget-boolean v3, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speechActive:Z

    if-nez v3, :cond_5

    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speechStore(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "pending"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    if-nez v3, :cond_5

    .line 447
    :try_start_c
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    return v1

    .line 448
    :cond_5
    :try_start_d
    sget-object v3, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    invoke-static {v3, v2}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->nativeAllDialogueSet(Landroid/os/IBinder;I)Z

    .line 449
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speechStore(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    if-nez p0, :cond_6

    :try_start_e
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    return v2

    .line 450
    :cond_6
    :try_start_f
    sput-boolean v2, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speechActive:Z

    .line 451
    const-string p0, "JMGO_DOLBY_MS12"

    const-string v3, "DOLBY_SPEECH_ALL_OFF_NEUTRAL_DEFAULT_ACK_ONLY"

    invoke-static {p0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    .line 452
    :try_start_10
    monitor-exit v0

    return v1

    .line 453
    :catchall_2
    move-exception p0

    .line 454
    const-string v1, "JMGO_DOLBY_MS12"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DOLBY_SPEECH_CHANGE_FAILED requested="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 455
    monitor-exit v0

    return v2

    .line 418
    :cond_7
    :goto_1
    const-string p0, "JMGO_DOLBY_MS12"

    const-string p1, "DOLBY_SPEECH_ALL_UNAVAILABLE"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    monitor-exit v0

    return v2

    .line 457
    :catchall_3
    move-exception p0

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    throw p0
.end method

.method private static speakerOnly(Landroid/content/Context;)Z
    .locals 7

    .line 128
    const-string v0, "KD11CN"

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    if-nez p0, :cond_0

    goto/16 :goto_4

    .line 130
    :cond_0
    :try_start_0
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 131
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/media/AudioManager;->isBluetoothA2dpOn()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result v0

    if-nez v0, :cond_6

    .line 132
    invoke-virtual {p0}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_3

    .line 133
    :cond_1
    nop

    .line 134
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object p0

    array-length v2, p0

    move v3, v1

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_5

    aget-object v5, p0, v3

    .line 135
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 136
    if-ne v5, v0, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    .line 137
    :cond_2
    const/16 v6, 0x9

    if-eq v5, v6, :cond_4

    const/16 v6, 0xa

    if-eq v5, v6, :cond_4

    const/16 v6, 0x1d

    if-eq v5, v6, :cond_4

    const/16 v6, 0xb

    if-eq v5, v6, :cond_4

    const/16 v6, 0x16

    if-eq v5, v6, :cond_4

    const/16 v6, 0xc

    if-eq v5, v6, :cond_4

    const/16 v6, 0x8

    if-eq v5, v6, :cond_4

    const/4 v6, 0x7

    if-eq v5, v6, :cond_4

    const/4 v6, 0x3

    if-eq v5, v6, :cond_4

    const/4 v6, 0x4

    if-ne v5, v6, :cond_3

    goto :goto_2

    .line 134
    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 146
    :cond_4
    :goto_2
    return v1

    .line 148
    :cond_5
    return v4

    .line 132
    :cond_6
    :goto_3
    return v1

    .line 149
    :catchall_0
    move-exception p0

    const-string v0, "JMGO_DOLBY_MS12"

    const-string v2, "ROUTE_UNKNOWN"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1

    .line 128
    :cond_7
    :goto_4
    return v1
.end method

.method public static speechAvailable(Landroid/content/Context;)Z
    .locals 1

    .line 405
    sget-object v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 406
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->speakerOnly(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->live:Landroid/os/IBinder;

    if-eqz p0, :cond_0

    sget-object p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->last:Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    iget-boolean p0, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->bound:Z

    if-eqz p0, :cond_0

    sget-boolean p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->allDialogueSupported:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0

    .line 407
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static speechStore(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 382
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_dolby_speech_session_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static store(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 273
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_dolby_drc_owned_snapshot_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static storedBaseline(Landroid/content/Context;)[I
    .locals 8

    .line 276
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 277
    const-string v0, "pending"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return-object v2

    .line 278
    :cond_0
    const/4 v0, 0x6

    new-array v3, v0, [I

    .line 279
    move v4, v1

    :goto_0
    const/high16 v5, -0x80000000

    if-ge v4, v0, :cond_1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "v"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p0, v6, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    aput v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 280
    :cond_1
    nop

    :goto_1
    if-ge v1, v0, :cond_3

    aget p0, v3, v1

    if-ne p0, v5, :cond_2

    return-object v2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 281
    :cond_3
    return-object v3
.end method

.method private static supports(Landroid/os/IBinder;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 119
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/16 v0, 0x4d

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->call(Landroid/os/IBinder;ILjava/lang/Integer;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method private static value(Landroid/os/IBinder;I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 116
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->call(Landroid/os/IBinder;ILjava/lang/Integer;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static writeBaseline(Landroid/content/Context;[I)Z
    .locals 3

    .line 284
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pending"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 285
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x6

    if-ge v0, v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aget v2, p1, v0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 286
    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    return p0
.end method
