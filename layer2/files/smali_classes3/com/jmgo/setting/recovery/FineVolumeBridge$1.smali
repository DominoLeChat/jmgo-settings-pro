.class Lcom/jmgo/setting/recovery/FineVolumeBridge$1;
.super Landroid/media/AudioDeviceCallback;
.source "FineVolumeBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/FineVolumeBridge;->watchOutputChanges()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 194
    invoke-direct {p0}, Landroid/media/AudioDeviceCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V
    .locals 0

    .line 196
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$000()V

    .line 197
    return-void
.end method

.method public onAudioDevicesRemoved([Landroid/media/AudioDeviceInfo;)V
    .locals 0

    .line 199
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$000()V

    .line 200
    return-void
.end method
