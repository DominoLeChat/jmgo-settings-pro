.class public Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Default;
.super Ljava/lang/Object;
.source "IJmGOTvFactoryService.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 32
    const/4 v0, 0x0

    return-object v0
.end method

.method public getFaWbRGBGain(II)Lcom/jmgo/vendor/middleware/tv/ColorTempData;
    .locals 1
    .param p1, "intputSrcType"    # I
    .param p2, "ColorTemp"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 16
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSarAdcLevel(I)I
    .locals 1
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 28
    const/4 v0, 0x0

    return v0
.end method

.method public getSpdifOutMode()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    const/4 v0, 0x0

    return v0
.end method

.method public setFaWbRGBGain(IIIII)Z
    .locals 1
    .param p1, "intputSrcType"    # I
    .param p2, "ColorTemp"    # I
    .param p3, "RGain"    # I
    .param p4, "GGain"    # I
    .param p5, "BGain"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 12
    const/4 v0, 0x0

    return v0
.end method

.method public setSpdifOutMode(I)Z
    .locals 1
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 20
    const/4 v0, 0x0

    return v0
.end method
