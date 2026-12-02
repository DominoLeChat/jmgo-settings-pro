.class public interface abstract Lcom/jmgo/vendor/middleware/dlp/IEventListener;
.super Ljava/lang/Object;
.source "IEventListener.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/dlp/IEventListener$Stub;,
        Lcom/jmgo/vendor/middleware/dlp/IEventListener$Default;
    }
.end annotation


# virtual methods
.method public abstract onEvent(Landroid/os/Message;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
