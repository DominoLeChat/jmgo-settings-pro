.class public abstract Lcom/jmgo/vendor/middleware/service/IHippoService$Stub;
.super Landroid/os/Binder;
.source "IHippoService.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/service/IHippoService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/service/IHippoService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/service/IHippoService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.jmgo.middleware.service.IHippoService"

.field static final TRANSACTION_registerCallback:I = 0x1

.field static final TRANSACTION_unregisterCallback:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 32
    const-string v0, "com.jmgo.middleware.service.IHippoService"

    invoke-virtual {p0, p0, v0}, Lcom/jmgo/vendor/middleware/service/IHippoService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 33
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/service/IHippoService;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 40
    if-nez p0, :cond_0

    .line 41
    const/4 v0, 0x0

    return-object v0

    .line 43
    :cond_0
    const-string v0, "com.jmgo.middleware.service.IHippoService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 44
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/jmgo/vendor/middleware/service/IHippoService;

    if-eqz v1, :cond_1

    .line 45
    move-object v1, v0

    check-cast v1, Lcom/jmgo/vendor/middleware/service/IHippoService;

    return-object v1

    .line 47
    :cond_1
    new-instance v1, Lcom/jmgo/vendor/middleware/service/IHippoService$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/service/IHippoService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Lcom/jmgo/vendor/middleware/service/IHippoService;
    .locals 1

    .line 170
    sget-object v0, Lcom/jmgo/vendor/middleware/service/IHippoService$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/service/IHippoService;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/jmgo/vendor/middleware/service/IHippoService;)Z
    .locals 2
    .param p0, "impl"    # Lcom/jmgo/vendor/middleware/service/IHippoService;

    .line 160
    sget-object v0, Lcom/jmgo/vendor/middleware/service/IHippoService$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/service/IHippoService;

    if-nez v0, :cond_1

    .line 163
    if-eqz p0, :cond_0

    .line 164
    sput-object p0, Lcom/jmgo/vendor/middleware/service/IHippoService$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/service/IHippoService;

    .line 165
    const/4 v0, 0x1

    return v0

    .line 167
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 161
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 51
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 5
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 55
    const-string v0, "com.jmgo.middleware.service.IHippoService"

    .line 56
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    sparse-switch p1, :sswitch_data_0

    .line 89
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 60
    :sswitch_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 61
    return v1

    .line 77
    :sswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 79
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 81
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Lcom/jmgo/vendor/middleware/service/IHippoClient$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/service/IHippoClient;

    move-result-object v3

    .line 82
    .local v3, "_arg1":Lcom/jmgo/vendor/middleware/service/IHippoClient;
    invoke-virtual {p0, v2, v3}, Lcom/jmgo/vendor/middleware/service/IHippoService$Stub;->unregisterCallback(Ljava/lang/String;Lcom/jmgo/vendor/middleware/service/IHippoClient;)Z

    move-result v4

    .line 83
    .local v4, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 84
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 85
    return v1

    .line 65
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Lcom/jmgo/vendor/middleware/service/IHippoClient;
    .end local v4    # "_result":Z
    :sswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 67
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 69
    .restart local v2    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Lcom/jmgo/vendor/middleware/service/IHippoClient$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/service/IHippoClient;

    move-result-object v3

    .line 70
    .restart local v3    # "_arg1":Lcom/jmgo/vendor/middleware/service/IHippoClient;
    invoke-virtual {p0, v2, v3}, Lcom/jmgo/vendor/middleware/service/IHippoService$Stub;->registerCallback(Ljava/lang/String;Lcom/jmgo/vendor/middleware/service/IHippoClient;)Z

    move-result v4

    .line 71
    .restart local v4    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 72
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 73
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_2
        0x2 -> :sswitch_1
        0x5f4e5446 -> :sswitch_0
    .end sparse-switch
.end method
