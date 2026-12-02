.class public interface abstract Lcom/jmgo/vendor/middleware/IClient_jmgologd;
.super Ljava/lang/Object;
.source "IClient_jmgologd.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/IClient_jmgologd$Stub;,
        Lcom/jmgo/vendor/middleware/IClient_jmgologd$Default;
    }
.end annotation


# virtual methods
.method public abstract getResult(I)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract sendRequset(I[B)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
