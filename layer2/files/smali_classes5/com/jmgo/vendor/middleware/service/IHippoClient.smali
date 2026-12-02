.class public interface abstract Lcom/jmgo/vendor/middleware/service/IHippoClient;
.super Ljava/lang/Object;
.source "IHippoClient.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/service/IHippoClient$Stub;,
        Lcom/jmgo/vendor/middleware/service/IHippoClient$Default;
    }
.end annotation


# virtual methods
.method public abstract onAsyncCallback(Landroid/os/Message;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onCallback(Landroid/os/Message;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
