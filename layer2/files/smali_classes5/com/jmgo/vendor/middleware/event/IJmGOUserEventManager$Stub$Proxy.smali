.class Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager$Stub$Proxy;
.super Ljava/lang/Object;
.source "IJmGOUserEventManager.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .locals 0
    .param p1, "remote"    # Landroid/os/IBinder;

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    .line 84
    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public getInterfaceDescriptor()Ljava/lang/String;
    .locals 1

    .line 91
    const-string v0, "com.jmgo.middleware.event.IJmGOUserEventManager"

    return-object v0
.end method

.method public send(Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;)Z
    .locals 6
    .param p1, "eventData"    # Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 95
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 96
    .local v0, "_data":Landroid/os/Parcel;
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 99
    .local v1, "_reply":Landroid/os/Parcel;
    :try_start_0
    const-string v2, "com.jmgo.middleware.event.IJmGOUserEventManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 100
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p1, :cond_0

    .line 101
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 102
    invoke-virtual {p1, v0, v3}, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_0

    .line 105
    :cond_0
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 107
    :goto_0
    iget-object v4, p0, Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    invoke-interface {v4, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v4

    .line 108
    .local v4, "_status":Z
    if-nez v4, :cond_1

    invoke-static {}, Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager$Stub;->getDefaultImpl()Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 109
    invoke-static {}, Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager$Stub;->getDefaultImpl()Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;->send(Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 115
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 116
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 109
    return v2

    .line 111
    :cond_1
    :try_start_1
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 112
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    .line 115
    .end local v4    # "_status":Z
    .local v2, "_result":Z
    :goto_1
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 116
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 117
    nop

    .line 118
    return v2

    .line 115
    .end local v2    # "_result":Z
    :catchall_0
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 116
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 117
    throw v2
.end method
