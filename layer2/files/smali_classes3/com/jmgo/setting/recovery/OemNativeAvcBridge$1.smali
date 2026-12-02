.class Lcom/jmgo/setting/recovery/OemNativeAvcBridge$1;
.super Landroid/media/AudioDeviceCallback;
.source "OemNativeAvcBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->serviceAttached(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 172
    invoke-direct {p0}, Landroid/media/AudioDeviceCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V
    .locals 0

    .line 174
    invoke-static {}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->access$000()V

    .line 175
    return-void
.end method

.method public onAudioDevicesRemoved([Landroid/media/AudioDeviceInfo;)V
    .locals 0

    .line 177
    invoke-static {}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->access$000()V

    .line 178
    return-void
.end method
