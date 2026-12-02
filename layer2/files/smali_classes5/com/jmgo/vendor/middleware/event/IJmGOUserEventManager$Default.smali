.class public Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager$Default;
.super Ljava/lang/Object;
.source "IJmGOUserEventManager.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;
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

    .line 16
    const/4 v0, 0x0

    return-object v0
.end method

.method public send(Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;)Z
    .locals 1
    .param p1, "eventData"    # Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 12
    const/4 v0, 0x0

    return v0
.end method
