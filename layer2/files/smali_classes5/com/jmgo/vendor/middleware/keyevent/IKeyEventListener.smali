.class public interface abstract Lcom/jmgo/vendor/middleware/keyevent/IKeyEventListener;
.super Ljava/lang/Object;
.source "IKeyEventListener.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/keyevent/IKeyEventListener$Stub;,
        Lcom/jmgo/vendor/middleware/keyevent/IKeyEventListener$Default;
    }
.end annotation


# virtual methods
.method public abstract onKeyEvent(Landroid/view/KeyEvent;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
