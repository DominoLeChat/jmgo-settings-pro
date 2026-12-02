.class public Lcom/jmgo/projectionsync/IProjectionSyncService$Default;
.super Ljava/lang/Object;
.source "IProjectionSyncService.java"

# interfaces
.implements Lcom/jmgo/projectionsync/IProjectionSyncService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/projectionsync/IProjectionSyncService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abortControlSession(J)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public asBinder()Landroid/os/IBinder;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public beginControlSession()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public cancelBluetoothPairing()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public commitControlSession(J)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public configurePeer(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public connectBluetoothPeer(Ljava/lang/String;)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public connectPeer()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public disconnectBluetoothPeer()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public disconnectPeer(Z)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public exitImageOverlayMode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getBondedDevicesJson()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getConnectionStateJson()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getSetting(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getStatusJson()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public isImageOverlayEnabled()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isImageOverlayPeer(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public listSettingsJson()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public registerEndpoint(Ljava/lang/String;ILcom/jmgo/projectionsync/IProjectionSyncCallback;)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public registerSettingsObserver(Lcom/jmgo/projectionsync/IProjectionSettingsObserver;)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public requestSynchronizedShutdown(Z)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public sendPayload(Ljava/lang/String;I[BI)J
    .locals 0

    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public setBluetoothDiscoverable(Z)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setPeerDisplaySuppressed(ZLcom/jmgo/projectionsync/IProjectionDisplayControlCallback;)J
    .locals 0

    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public setSetting(Ljava/lang/String;Ljava/lang/String;Z)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setVolume(IIZZ)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public syncCurrentSettings(Lcom/jmgo/projectionsync/IProjectionSettingsSyncCallback;)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public unregisterEndpoint(Ljava/lang/String;Lcom/jmgo/projectionsync/IProjectionSyncCallback;)V
    .locals 0

    return-void
.end method

.method public unregisterSettingsObserver(Lcom/jmgo/projectionsync/IProjectionSettingsObserver;)V
    .locals 0

    return-void
.end method
