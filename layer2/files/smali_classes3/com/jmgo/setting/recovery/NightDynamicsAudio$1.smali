.class Lcom/jmgo/setting/recovery/NightDynamicsAudio$1;
.super Landroid/media/AudioDeviceCallback;
.source "NightDynamicsAudio.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/NightDynamicsAudio;->ensureWatcher()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 427
    invoke-direct {p0}, Landroid/media/AudioDeviceCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V
    .locals 0

    .line 428
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->access$000()V

    return-void
.end method

.method public onAudioDevicesRemoved([Landroid/media/AudioDeviceInfo;)V
    .locals 0

    .line 429
    invoke-static {}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->access$000()V

    return-void
.end method
