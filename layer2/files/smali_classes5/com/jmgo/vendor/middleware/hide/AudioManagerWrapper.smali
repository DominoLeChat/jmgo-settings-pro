.class public Lcom/jmgo/vendor/middleware/hide/AudioManagerWrapper;
.super Ljava/lang/Object;
.source "AudioManagerWrapper.java"


# static fields
.field public static final DEVICE_OUT_SPEAKER:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDevicesForStream(Landroid/media/AudioManager;I)I
    .locals 0

    .line 8
    invoke-virtual {p0, p1}, Landroid/media/AudioManager;->getDevicesForStream(I)I

    move-result p0

    return p0
.end method
