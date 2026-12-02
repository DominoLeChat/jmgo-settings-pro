.class public interface abstract Lcom/jmgo/vendor/middleware/service/IHippoService;
.super Ljava/lang/Object;
.source "IHippoService.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/service/IHippoService$Stub;,
        Lcom/jmgo/vendor/middleware/service/IHippoService$Default;
    }
.end annotation


# virtual methods
.method public abstract registerCallback(Ljava/lang/String;Lcom/jmgo/vendor/middleware/service/IHippoClient;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract unregisterCallback(Ljava/lang/String;Lcom/jmgo/vendor/middleware/service/IHippoClient;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
