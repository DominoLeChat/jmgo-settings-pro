.class public abstract Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager$Stub;
.super Landroid/os/Binder;
.source "IJmGOKeyEventManager.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.jmgo.middleware.keyevent.IJmGOKeyEventManager"

.field static final TRANSACTION_addClient:I = 0x2

.field static final TRANSACTION_interceptKeyEvent:I = 0x1

.field static final TRANSACTION_isRunning:I = 0x4

.field static final TRANSACTION_removeClient:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 38
    const-string v0, "com.jmgo.middleware.keyevent.IJmGOKeyEventManager"

    invoke-virtual {p0, p0, v0}, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 39
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 46
    if-nez p0, :cond_0

    .line 47
    const/4 v0, 0x0

    return-object v0

    .line 49
    :cond_0
    const-string v0, "com.jmgo.middleware.keyevent.IJmGOKeyEventManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 50
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    if-eqz v1, :cond_1

    .line 51
    move-object v1, v0

    check-cast v1, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    return-object v1

    .line 53
    :cond_1
    new-instance v1, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;
    .locals 1

    .line 236
    sget-object v0, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;)Z
    .locals 2
    .param p0, "impl"    # Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    .line 226
    sget-object v0, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    if-nez v0, :cond_1

    .line 229
    if-eqz p0, :cond_0

    .line 230
    sput-object p0, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    .line 231
    const/4 v0, 0x1

    return v0

    .line 233
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 227
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 57
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 4
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 61
    const-string v0, "com.jmgo.middleware.keyevent.IJmGOKeyEventManager"

    .line 62
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    sparse-switch p1, :sswitch_data_0

    .line 112
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 66
    :sswitch_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 67
    return v1

    .line 104
    :sswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 105
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager$Stub;->isRunning()Z

    move-result v2

    .line 106
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 107
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 108
    return v1

    .line 95
    .end local v2    # "_result":Z
    :sswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 97
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    .line 98
    .local v2, "_arg0":Landroid/os/IBinder;
    invoke-virtual {p0, v2}, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager$Stub;->removeClient(Landroid/os/IBinder;)V

    .line 99
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 100
    return v1

    .line 86
    .end local v2    # "_arg0":Landroid/os/IBinder;
    :sswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 88
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    .line 89
    .restart local v2    # "_arg0":Landroid/os/IBinder;
    invoke-virtual {p0, v2}, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager$Stub;->addClient(Landroid/os/IBinder;)V

    .line 90
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 91
    return v1

    .line 71
    .end local v2    # "_arg0":Landroid/os/IBinder;
    :sswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 73
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_0

    .line 74
    sget-object v2, Landroid/view/KeyEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/KeyEvent;

    .local v2, "_arg0":Landroid/view/KeyEvent;
    goto :goto_0

    .line 77
    .end local v2    # "_arg0":Landroid/view/KeyEvent;
    :cond_0
    const/4 v2, 0x0

    .line 79
    .restart local v2    # "_arg0":Landroid/view/KeyEvent;
    :goto_0
    invoke-virtual {p0, v2}, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager$Stub;->interceptKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v3

    .line 80
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 81
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 82
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_4
        0x2 -> :sswitch_3
        0x3 -> :sswitch_2
        0x4 -> :sswitch_1
        0x5f4e5446 -> :sswitch_0
    .end sparse-switch
.end method
