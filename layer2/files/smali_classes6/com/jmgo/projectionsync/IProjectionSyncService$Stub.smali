.class public abstract Lcom/jmgo/projectionsync/IProjectionSyncService$Stub;
.super Landroid/os/Binder;
.source "IProjectionSyncService.java"

# interfaces
.implements Lcom/jmgo/projectionsync/IProjectionSyncService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/projectionsync/IProjectionSyncService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/projectionsync/IProjectionSyncService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_abortControlSession:I = 0x13

.field static final TRANSACTION_beginControlSession:I = 0x11

.field static final TRANSACTION_cancelBluetoothPairing:I = 0x7

.field static final TRANSACTION_commitControlSession:I = 0x12

.field static final TRANSACTION_configurePeer:I = 0xe

.field static final TRANSACTION_connectBluetoothPeer:I = 0x4

.field static final TRANSACTION_connectPeer:I = 0xf

.field static final TRANSACTION_disconnectBluetoothPeer:I = 0x5

.field static final TRANSACTION_disconnectPeer:I = 0x10

.field static final TRANSACTION_exitImageOverlayMode:I = 0x1b

.field static final TRANSACTION_getBondedDevicesJson:I = 0x3

.field static final TRANSACTION_getConnectionStateJson:I = 0x2

.field static final TRANSACTION_getSetting:I = 0x15

.field static final TRANSACTION_getStatusJson:I = 0x1

.field static final TRANSACTION_isImageOverlayEnabled:I = 0x1a

.field static final TRANSACTION_isImageOverlayPeer:I = 0x1c

.field static final TRANSACTION_listSettingsJson:I = 0x14

.field static final TRANSACTION_registerEndpoint:I = 0x8

.field static final TRANSACTION_registerSettingsObserver:I = 0xc

.field static final TRANSACTION_requestSynchronizedShutdown:I = 0x18

.field static final TRANSACTION_sendPayload:I = 0xa

.field static final TRANSACTION_setBluetoothDiscoverable:I = 0x6

.field static final TRANSACTION_setPeerDisplaySuppressed:I = 0x19

.field static final TRANSACTION_setSetting:I = 0x16

.field static final TRANSACTION_setVolume:I = 0x17

.field static final TRANSACTION_syncCurrentSettings:I = 0xb

.field static final TRANSACTION_unregisterEndpoint:I = 0x9

.field static final TRANSACTION_unregisterSettingsObserver:I = 0xd


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.jmgo.projectionsync.IProjectionSyncService"

    .line 2
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/jmgo/projectionsync/IProjectionSyncService;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "com.jmgo.projectionsync.IProjectionSyncService"

    .line 1
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2
    instance-of v1, v0, Lcom/jmgo/projectionsync/IProjectionSyncService;

    if-eqz v1, :cond_1

    .line 3
    check-cast v0, Lcom/jmgo/projectionsync/IProjectionSyncService;

    return-object v0

    .line 4
    :cond_1
    new-instance v0, Lcom/jmgo/projectionsync/IProjectionSyncService$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/jmgo/projectionsync/IProjectionSyncService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 3

    const/4 v0, 0x1

    const-string v1, "com.jmgo.projectionsync.IProjectionSyncService"

    if-lt p1, v0, :cond_0

    const v2, 0xffffff

    if-gt p1, v2, :cond_0

    .line 1
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_0
    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_a

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    .line 2
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 3
    :pswitch_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 4
    invoke-interface {p0, p1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->isImageOverlayPeer(Ljava/lang/String;)Z

    move-result p1

    .line 5
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 6
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_1

    .line 7
    :pswitch_1
    invoke-interface {p0}, Lcom/jmgo/projectionsync/IProjectionSyncService;->exitImageOverlayMode()I

    move-result p1

    .line 8
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 9
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_1

    .line 10
    :pswitch_2
    invoke-interface {p0}, Lcom/jmgo/projectionsync/IProjectionSyncService;->isImageOverlayEnabled()Z

    move-result p1

    .line 11
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 12
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_1

    .line 13
    :pswitch_3
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    .line 14
    :cond_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/jmgo/projectionsync/IProjectionDisplayControlCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/projectionsync/IProjectionDisplayControlCallback;

    move-result-object p1

    .line 15
    invoke-interface {p0, v1, p1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->setPeerDisplaySuppressed(ZLcom/jmgo/projectionsync/IProjectionDisplayControlCallback;)J

    move-result-wide p1

    .line 16
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 17
    invoke-virtual {p3, p1, p2}, Landroid/os/Parcel;->writeLong(J)V

    goto/16 :goto_1

    .line 18
    :pswitch_4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    .line 19
    :cond_2
    invoke-interface {p0, v1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->requestSynchronizedShutdown(Z)I

    move-result p1

    .line 20
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 21
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_1

    .line 22
    :pswitch_5
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 23
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 24
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    .line 25
    :goto_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_4

    const/4 v1, 0x1

    .line 26
    :cond_4
    invoke-interface {p0, p1, p4, v2, v1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->setVolume(IIZZ)I

    move-result p1

    .line 27
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 28
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_1

    .line 29
    :pswitch_6
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 30
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 31
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_5

    const/4 v1, 0x1

    .line 32
    :cond_5
    invoke-interface {p0, p1, p4, v1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->setSetting(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p1

    .line 33
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 34
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_1

    .line 35
    :pswitch_7
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 36
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_6

    const/4 v1, 0x1

    .line 37
    :cond_6
    invoke-interface {p0, p1, v1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->getSetting(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 38
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 39
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 40
    :pswitch_8
    invoke-interface {p0}, Lcom/jmgo/projectionsync/IProjectionSyncService;->listSettingsJson()Ljava/lang/String;

    move-result-object p1

    .line 41
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 42
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 43
    :pswitch_9
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide p1

    .line 44
    invoke-interface {p0, p1, p2}, Lcom/jmgo/projectionsync/IProjectionSyncService;->abortControlSession(J)I

    move-result p1

    .line 45
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 46
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_1

    .line 47
    :pswitch_a
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide p1

    .line 48
    invoke-interface {p0, p1, p2}, Lcom/jmgo/projectionsync/IProjectionSyncService;->commitControlSession(J)I

    move-result p1

    .line 49
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 50
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_1

    .line 51
    :pswitch_b
    invoke-interface {p0}, Lcom/jmgo/projectionsync/IProjectionSyncService;->beginControlSession()J

    move-result-wide p1

    .line 52
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 53
    invoke-virtual {p3, p1, p2}, Landroid/os/Parcel;->writeLong(J)V

    goto/16 :goto_1

    .line 54
    :pswitch_c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_7

    const/4 v1, 0x1

    .line 55
    :cond_7
    invoke-interface {p0, v1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->disconnectPeer(Z)I

    move-result p1

    .line 56
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 57
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_1

    .line 58
    :pswitch_d
    invoke-interface {p0}, Lcom/jmgo/projectionsync/IProjectionSyncService;->connectPeer()I

    move-result p1

    .line 59
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 60
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_1

    .line 61
    :pswitch_e
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 62
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 63
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 64
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_8

    const/4 v1, 0x1

    .line 65
    :cond_8
    invoke-interface {p0, p1, p4, v2, v1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->configurePeer(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p1

    .line 66
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 67
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_1

    .line 68
    :pswitch_f
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/jmgo/projectionsync/IProjectionSettingsObserver$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/projectionsync/IProjectionSettingsObserver;

    move-result-object p1

    .line 69
    invoke-interface {p0, p1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->unregisterSettingsObserver(Lcom/jmgo/projectionsync/IProjectionSettingsObserver;)V

    .line 70
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_1

    .line 71
    :pswitch_10
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/jmgo/projectionsync/IProjectionSettingsObserver$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/projectionsync/IProjectionSettingsObserver;

    move-result-object p1

    .line 72
    invoke-interface {p0, p1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->registerSettingsObserver(Lcom/jmgo/projectionsync/IProjectionSettingsObserver;)I

    move-result p1

    .line 73
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 74
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_1

    .line 75
    :pswitch_11
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/jmgo/projectionsync/IProjectionSettingsSyncCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/projectionsync/IProjectionSettingsSyncCallback;

    move-result-object p1

    .line 76
    invoke-interface {p0, p1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->syncCurrentSettings(Lcom/jmgo/projectionsync/IProjectionSettingsSyncCallback;)J

    move-result-wide p1

    .line 77
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 78
    invoke-virtual {p3, p1, p2}, Landroid/os/Parcel;->writeLong(J)V

    goto/16 :goto_1

    .line 79
    :pswitch_12
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 80
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 81
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 82
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 83
    invoke-interface {p0, p1, p4, v1, p2}, Lcom/jmgo/projectionsync/IProjectionSyncService;->sendPayload(Ljava/lang/String;I[BI)J

    move-result-wide p1

    .line 84
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 85
    invoke-virtual {p3, p1, p2}, Landroid/os/Parcel;->writeLong(J)V

    goto/16 :goto_1

    .line 86
    :pswitch_13
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 87
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Lcom/jmgo/projectionsync/IProjectionSyncCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/projectionsync/IProjectionSyncCallback;

    move-result-object p2

    .line 88
    invoke-interface {p0, p1, p2}, Lcom/jmgo/projectionsync/IProjectionSyncService;->unregisterEndpoint(Ljava/lang/String;Lcom/jmgo/projectionsync/IProjectionSyncCallback;)V

    .line 89
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_1

    .line 90
    :pswitch_14
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 91
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 92
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Lcom/jmgo/projectionsync/IProjectionSyncCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/projectionsync/IProjectionSyncCallback;

    move-result-object p2

    .line 93
    invoke-interface {p0, p1, p4, p2}, Lcom/jmgo/projectionsync/IProjectionSyncService;->registerEndpoint(Ljava/lang/String;ILcom/jmgo/projectionsync/IProjectionSyncCallback;)I

    move-result p1

    .line 94
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 95
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_1

    .line 96
    :pswitch_15
    invoke-interface {p0}, Lcom/jmgo/projectionsync/IProjectionSyncService;->cancelBluetoothPairing()I

    move-result p1

    .line 97
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 98
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_1

    .line 99
    :pswitch_16
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_9

    const/4 v1, 0x1

    .line 100
    :cond_9
    invoke-interface {p0, v1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->setBluetoothDiscoverable(Z)I

    move-result p1

    .line 101
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 102
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_1

    .line 103
    :pswitch_17
    invoke-interface {p0}, Lcom/jmgo/projectionsync/IProjectionSyncService;->disconnectBluetoothPeer()I

    move-result p1

    .line 104
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 105
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_1

    .line 106
    :pswitch_18
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 107
    invoke-interface {p0, p1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->connectBluetoothPeer(Ljava/lang/String;)I

    move-result p1

    .line 108
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 109
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_1

    .line 110
    :pswitch_19
    invoke-interface {p0}, Lcom/jmgo/projectionsync/IProjectionSyncService;->getBondedDevicesJson()Ljava/lang/String;

    move-result-object p1

    .line 111
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 112
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_1

    .line 113
    :pswitch_1a
    invoke-interface {p0}, Lcom/jmgo/projectionsync/IProjectionSyncService;->getConnectionStateJson()Ljava/lang/String;

    move-result-object p1

    .line 114
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 115
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_1

    .line 116
    :pswitch_1b
    invoke-interface {p0}, Lcom/jmgo/projectionsync/IProjectionSyncService;->getStatusJson()Ljava/lang/String;

    move-result-object p1

    .line 117
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 118
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :goto_1
    return v0

    .line 119
    :cond_a
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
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
