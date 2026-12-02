.class public Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Default;
.super Ljava/lang/Object;
.source "IJmGOTvSettingService.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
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

    .line 36
    const/4 v0, 0x0

    return-object v0
.end method

.method public get(II)I
    .locals 1
    .param p1, "funcId"    # I
    .param p2, "args"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 16
    const/4 v0, 0x0

    return v0
.end method

.method public getString(I)Ljava/lang/String;
    .locals 1
    .param p1, "funcId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    const/4 v0, 0x0

    return-object v0
.end method

.method public registerTvSettingCallback(Ljava/lang/String;Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;)I
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "cb"    # Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 32
    const/4 v0, 0x0

    return v0
.end method

.method public set(III)Z
    .locals 1
    .param p1, "funcId"    # I
    .param p2, "args0"    # I
    .param p3, "args1"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 12
    const/4 v0, 0x0

    return v0
.end method

.method public setString(ILjava/lang/String;)I
    .locals 1
    .param p1, "funcId"    # I
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 20
    const/4 v0, 0x0

    return v0
.end method

.method public setSurface(Landroid/view/Surface;)I
    .locals 1
    .param p1, "surface"    # Landroid/view/Surface;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 28
    const/4 v0, 0x0

    return v0
.end method
