.class public abstract Lcom/jmgo/vendor/middleware/dlp/IEventListener$Stub;
.super Landroid/os/Binder;
.source "IEventListener.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/dlp/IEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/dlp/IEventListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/dlp/IEventListener$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.jmgo.middleware.dlp.IEventListener"

.field static final TRANSACTION_onEvent:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 30
    const-string v0, "com.jmgo.middleware.dlp.IEventListener"

    invoke-virtual {p0, p0, v0}, Lcom/jmgo/vendor/middleware/dlp/IEventListener$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 31
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/dlp/IEventListener;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 38
    if-nez p0, :cond_0

    .line 39
    const/4 v0, 0x0

    return-object v0

    .line 41
    :cond_0
    const-string v0, "com.jmgo.middleware.dlp.IEventListener"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 42
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/jmgo/vendor/middleware/dlp/IEventListener;

    if-eqz v1, :cond_1

    .line 43
    move-object v1, v0

    check-cast v1, Lcom/jmgo/vendor/middleware/dlp/IEventListener;

    return-object v1

    .line 45
    :cond_1
    new-instance v1, Lcom/jmgo/vendor/middleware/dlp/IEventListener$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/dlp/IEventListener$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Lcom/jmgo/vendor/middleware/dlp/IEventListener;
    .locals 1

    .line 137
    sget-object v0, Lcom/jmgo/vendor/middleware/dlp/IEventListener$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/dlp/IEventListener;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/jmgo/vendor/middleware/dlp/IEventListener;)Z
    .locals 2
    .param p0, "impl"    # Lcom/jmgo/vendor/middleware/dlp/IEventListener;

    .line 127
    sget-object v0, Lcom/jmgo/vendor/middleware/dlp/IEventListener$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/dlp/IEventListener;

    if-nez v0, :cond_1

    .line 130
    if-eqz p0, :cond_0

    .line 131
    sput-object p0, Lcom/jmgo/vendor/middleware/dlp/IEventListener$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/dlp/IEventListener;

    .line 132
    const/4 v0, 0x1

    return v0

    .line 134
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 128
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 49
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 3
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 53
    const-string v0, "com.jmgo.middleware.dlp.IEventListener"

    .line 54
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    sparse-switch p1, :sswitch_data_0

    .line 76
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 58
    :sswitch_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 59
    return v1

    .line 63
    :sswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 65
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_0

    .line 66
    sget-object v2, Landroid/os/Message;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Message;

    .local v2, "_arg0":Landroid/os/Message;
    goto :goto_0

    .line 69
    .end local v2    # "_arg0":Landroid/os/Message;
    :cond_0
    const/4 v2, 0x0

    .line 71
    .restart local v2    # "_arg0":Landroid/os/Message;
    :goto_0
    invoke-virtual {p0, v2}, Lcom/jmgo/vendor/middleware/dlp/IEventListener$Stub;->onEvent(Landroid/os/Message;)V

    .line 72
    return v1

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_1
        0x5f4e5446 -> :sswitch_0
    .end sparse-switch
.end method
