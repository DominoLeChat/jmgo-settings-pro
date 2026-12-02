.class public interface abstract Lcom/jmgo/projectionsync/IProjectionSyncService;
.super Ljava/lang/Object;
.source "IProjectionSyncService.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/projectionsync/IProjectionSyncService$Stub;,
        Lcom/jmgo/projectionsync/IProjectionSyncService$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.jmgo.projectionsync.IProjectionSyncService"


# virtual methods
.method public abstract abortControlSession(J)I
.end method

.method public abstract beginControlSession()J
.end method

.method public abstract cancelBluetoothPairing()I
.end method

.method public abstract commitControlSession(J)I
.end method

.method public abstract configurePeer(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)I
.end method

.method public abstract connectBluetoothPeer(Ljava/lang/String;)I
.end method

.method public abstract connectPeer()I
.end method

.method public abstract disconnectBluetoothPeer()I
.end method

.method public abstract disconnectPeer(Z)I
.end method

.method public abstract exitImageOverlayMode()I
.end method

.method public abstract getBondedDevicesJson()Ljava/lang/String;
.end method

.method public abstract getConnectionStateJson()Ljava/lang/String;
.end method

.method public abstract getSetting(Ljava/lang/String;Z)Ljava/lang/String;
.end method

.method public abstract getStatusJson()Ljava/lang/String;
.end method

.method public abstract isImageOverlayEnabled()Z
.end method

.method public abstract isImageOverlayPeer(Ljava/lang/String;)Z
.end method

.method public abstract listSettingsJson()Ljava/lang/String;
.end method

.method public abstract registerEndpoint(Ljava/lang/String;ILcom/jmgo/projectionsync/IProjectionSyncCallback;)I
.end method

.method public abstract registerSettingsObserver(Lcom/jmgo/projectionsync/IProjectionSettingsObserver;)I
.end method

.method public abstract requestSynchronizedShutdown(Z)I
.end method

.method public abstract sendPayload(Ljava/lang/String;I[BI)J
.end method

.method public abstract setBluetoothDiscoverable(Z)I
.end method

.method public abstract setPeerDisplaySuppressed(ZLcom/jmgo/projectionsync/IProjectionDisplayControlCallback;)J
.end method

.method public abstract setSetting(Ljava/lang/String;Ljava/lang/String;Z)I
.end method

.method public abstract setVolume(IIZZ)I
.end method

.method public abstract syncCurrentSettings(Lcom/jmgo/projectionsync/IProjectionSettingsSyncCallback;)J
.end method

.method public abstract unregisterEndpoint(Ljava/lang/String;Lcom/jmgo/projectionsync/IProjectionSyncCallback;)V
.end method

.method public abstract unregisterSettingsObserver(Lcom/jmgo/projectionsync/IProjectionSettingsObserver;)V
.end method
