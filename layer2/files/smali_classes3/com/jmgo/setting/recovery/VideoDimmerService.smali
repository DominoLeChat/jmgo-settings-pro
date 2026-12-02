.class public final Lcom/jmgo/setting/recovery/VideoDimmerService;
.super Landroid/app/Service;
.source "VideoDimmerService.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "JMGO_EXT_BRIGHT_3794"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 14
    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .locals 0

    .line 33
    invoke-static {}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->serviceStopped()V

    .line 34
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 35
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2

    .line 16
    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->saved(Landroid/content/Context;)I

    move-result p1

    .line 19
    const/4 p2, 0x2

    const-string v0, "JMGO_EXT_BRIGHT_3794"

    if-lez p1, :cond_2

    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->isSelected(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 24
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->startFromService(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 25
    const-string p1, "DIMMER_SERVICE_NO_OVERLAY"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    invoke-virtual {p0, p3}, Lcom/jmgo/setting/recovery/VideoDimmerService;->stopSelf(I)V

    .line 27
    return p2

    .line 29
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "DIMMER_SERVICE_STICKY level="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    const/4 p1, 0x1

    return p1

    .line 20
    :cond_2
    :goto_0
    const-string p1, "ORPHAN_LEGACY_OVERLAY_SERVICE_STOP"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    invoke-virtual {p0, p3}, Lcom/jmgo/setting/recovery/VideoDimmerService;->stopSelf(I)V

    .line 22
    return p2
.end method
