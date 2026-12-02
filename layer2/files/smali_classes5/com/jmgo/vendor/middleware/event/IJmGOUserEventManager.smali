.class public interface abstract Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;
.super Ljava/lang/Object;
.source "IJmGOUserEventManager.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager$Stub;,
        Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager$Default;
    }
.end annotation


# virtual methods
.method public abstract send(Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
