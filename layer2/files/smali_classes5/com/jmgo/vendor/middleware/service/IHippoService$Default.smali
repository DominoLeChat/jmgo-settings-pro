.class public Lcom/jmgo/vendor/middleware/service/IHippoService$Default;
.super Ljava/lang/Object;
.source "IHippoService.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/service/IHippoService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/service/IHippoService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 22
    const/4 v0, 0x0

    return-object v0
.end method

.method public registerCallback(Ljava/lang/String;Lcom/jmgo/vendor/middleware/service/IHippoClient;)Z
    .locals 1
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "client"    # Lcom/jmgo/vendor/middleware/service/IHippoClient;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 14
    const/4 v0, 0x0

    return v0
.end method

.method public unregisterCallback(Ljava/lang/String;Lcom/jmgo/vendor/middleware/service/IHippoClient;)Z
    .locals 1
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "client"    # Lcom/jmgo/vendor/middleware/service/IHippoClient;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 18
    const/4 v0, 0x0

    return v0
.end method
