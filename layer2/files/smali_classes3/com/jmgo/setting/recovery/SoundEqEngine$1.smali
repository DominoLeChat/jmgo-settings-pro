.class Lcom/jmgo/setting/recovery/SoundEqEngine$1;
.super Landroid/media/AudioDeviceCallback;
.source "SoundEqEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/SoundEqEngine;->onAccessibilityConnected(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 110
    invoke-direct {p0}, Landroid/media/AudioDeviceCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V
    .locals 0

    .line 112
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundEqEngine;->access$000()V

    .line 113
    return-void
.end method

.method public onAudioDevicesRemoved([Landroid/media/AudioDeviceInfo;)V
    .locals 0

    .line 115
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundEqEngine;->access$000()V

    .line 116
    return-void
.end method
