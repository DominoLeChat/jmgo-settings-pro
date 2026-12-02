.class public interface abstract Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;
.super Ljava/lang/Object;
.source "IJmGOTvFactoryService.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;,
        Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Default;
    }
.end annotation


# virtual methods
.method public abstract getFaWbRGBGain(II)Lcom/jmgo/vendor/middleware/tv/ColorTempData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getSarAdcLevel(I)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getSpdifOutMode()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract setFaWbRGBGain(IIIII)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract setSpdifOutMode(I)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
