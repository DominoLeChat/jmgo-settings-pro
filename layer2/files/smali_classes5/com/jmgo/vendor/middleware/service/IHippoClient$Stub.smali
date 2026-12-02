.class public abstract Lcom/jmgo/vendor/middleware/service/IHippoClient$Stub;
.super Landroid/os/Binder;
.source "IHippoClient.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/service/IHippoClient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/service/IHippoClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/service/IHippoClient$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.jmgo.middleware.service.IHippoClient"

.field static final TRANSACTION_onAsyncCallback:I = 0x2

.field static final TRANSACTION_onCallback:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 29
    const-string v0, "com.jmgo.middleware.service.IHippoClient"

    invoke-virtual {p0, p0, v0}, Lcom/jmgo/vendor/middleware/service/IHippoClient$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 30
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/service/IHippoClient;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 37
    if-nez p0, :cond_0

    .line 38
    const/4 v0, 0x0

    return-object v0

    .line 40
    :cond_0
    const-string v0, "com.jmgo.middleware.service.IHippoClient"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 41
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/jmgo/vendor/middleware/service/IHippoClient;

    if-eqz v1, :cond_1

    .line 42
    move-object v1, v0

    check-cast v1, Lcom/jmgo/vendor/middleware/service/IHippoClient;

    return-object v1

    .line 44
    :cond_1
    new-instance v1, Lcom/jmgo/vendor/middleware/service/IHippoClient$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/service/IHippoClient$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Lcom/jmgo/vendor/middleware/service/IHippoClient;
    .locals 1

    .line 176
    sget-object v0, Lcom/jmgo/vendor/middleware/service/IHippoClient$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/service/IHippoClient;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/jmgo/vendor/middleware/service/IHippoClient;)Z
    .locals 2
    .param p0, "impl"    # Lcom/jmgo/vendor/middleware/service/IHippoClient;

    .line 166
    sget-object v0, Lcom/jmgo/vendor/middleware/service/IHippoClient$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/service/IHippoClient;

    if-nez v0, :cond_1

    .line 169
    if-eqz p0, :cond_0

    .line 170
    sput-object p0, Lcom/jmgo/vendor/middleware/service/IHippoClient$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/service/IHippoClient;

    .line 171
    const/4 v0, 0x1

    return v0

    .line 173
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 167
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 48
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

    .line 52
    const-string v0, "com.jmgo.middleware.service.IHippoClient"

    .line 53
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    sparse-switch p1, :sswitch_data_0

    .line 90
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 57
    :sswitch_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 58
    return v1

    .line 77
    :sswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 79
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_0

    .line 80
    sget-object v2, Landroid/os/Message;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Message;

    .local v2, "_arg0":Landroid/os/Message;
    goto :goto_0

    .line 83
    .end local v2    # "_arg0":Landroid/os/Message;
    :cond_0
    const/4 v2, 0x0

    .line 85
    .restart local v2    # "_arg0":Landroid/os/Message;
    :goto_0
    invoke-virtual {p0, v2}, Lcom/jmgo/vendor/middleware/service/IHippoClient$Stub;->onAsyncCallback(Landroid/os/Message;)V

    .line 86
    return v1

    .line 62
    .end local v2    # "_arg0":Landroid/os/Message;
    :sswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 64
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_1

    .line 65
    sget-object v2, Landroid/os/Message;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Message;

    .restart local v2    # "_arg0":Landroid/os/Message;
    goto :goto_1

    .line 68
    .end local v2    # "_arg0":Landroid/os/Message;
    :cond_1
    const/4 v2, 0x0

    .line 70
    .restart local v2    # "_arg0":Landroid/os/Message;
    :goto_1
    invoke-virtual {p0, v2}, Lcom/jmgo/vendor/middleware/service/IHippoClient$Stub;->onCallback(Landroid/os/Message;)Z

    move-result v3

    .line 71
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 72
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 73
    return v1

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_2
        0x2 -> :sswitch_1
        0x5f4e5446 -> :sswitch_0
    .end sparse-switch
.end method
