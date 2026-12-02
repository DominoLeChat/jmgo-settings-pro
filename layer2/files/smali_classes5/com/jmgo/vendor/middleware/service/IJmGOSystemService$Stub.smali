.class public abstract Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub;
.super Landroid/os/Binder;
.source "IJmGOSystemService.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.jmgo.middleware.service.IJmGOSystemService"

.field static final TRANSACTION_getDlpManagerService:I = 0x5

.field static final TRANSACTION_getHippoService:I = 0x6

.field static final TRANSACTION_getPrivateStorageService:I = 0x4

.field static final TRANSACTION_getTvFactoryService:I = 0x2

.field static final TRANSACTION_getTvInputSrcService:I = 0x3

.field static final TRANSACTION_getTvSettingService:I = 0x1

.field static final TRANSACTION_getUserEventManagerService:I = 0x7


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 51
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 52
    const-string v0, "com.jmgo.middleware.service.IJmGOSystemService"

    invoke-virtual {p0, p0, v0}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 53
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 60
    if-nez p0, :cond_0

    .line 61
    const/4 v0, 0x0

    return-object v0

    .line 63
    :cond_0
    const-string v0, "com.jmgo.middleware.service.IJmGOSystemService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 64
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;

    if-eqz v1, :cond_1

    .line 65
    move-object v1, v0

    check-cast v1, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;

    return-object v1

    .line 67
    :cond_1
    new-instance v1, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;
    .locals 1

    .line 325
    sget-object v0, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;)Z
    .locals 2
    .param p0, "impl"    # Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;

    .line 315
    sget-object v0, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;

    if-nez v0, :cond_1

    .line 318
    if-eqz p0, :cond_0

    .line 319
    sput-object p0, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;

    .line 320
    const/4 v0, 0x1

    return v0

    .line 322
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 316
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 71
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

    .line 75
    const-string v0, "com.jmgo.middleware.service.IJmGOSystemService"

    .line 76
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    sparse-switch p1, :sswitch_data_0

    .line 141
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 80
    :sswitch_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 81
    return v1

    .line 133
    :sswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 134
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub;->getUserEventManagerService()Landroid/os/IBinder;

    move-result-object v2

    .line 135
    .local v2, "_result":Landroid/os/IBinder;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 136
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 137
    return v1

    .line 125
    .end local v2    # "_result":Landroid/os/IBinder;
    :sswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 126
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub;->getHippoService()Landroid/os/IBinder;

    move-result-object v2

    .line 127
    .restart local v2    # "_result":Landroid/os/IBinder;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 128
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 129
    return v1

    .line 117
    .end local v2    # "_result":Landroid/os/IBinder;
    :sswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 118
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub;->getDlpManagerService()Landroid/os/IBinder;

    move-result-object v2

    .line 119
    .restart local v2    # "_result":Landroid/os/IBinder;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 120
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 121
    return v1

    .line 109
    .end local v2    # "_result":Landroid/os/IBinder;
    :sswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 110
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub;->getPrivateStorageService()Landroid/os/IBinder;

    move-result-object v2

    .line 111
    .restart local v2    # "_result":Landroid/os/IBinder;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 112
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 113
    return v1

    .line 101
    .end local v2    # "_result":Landroid/os/IBinder;
    :sswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 102
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub;->getTvInputSrcService()Landroid/os/IBinder;

    move-result-object v2

    .line 103
    .restart local v2    # "_result":Landroid/os/IBinder;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 104
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 105
    return v1

    .line 93
    .end local v2    # "_result":Landroid/os/IBinder;
    :sswitch_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 94
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub;->getTvFactoryService()Landroid/os/IBinder;

    move-result-object v2

    .line 95
    .restart local v2    # "_result":Landroid/os/IBinder;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 96
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 97
    return v1

    .line 85
    .end local v2    # "_result":Landroid/os/IBinder;
    :sswitch_7
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 86
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub;->getTvSettingService()Landroid/os/IBinder;

    move-result-object v2

    .line 87
    .restart local v2    # "_result":Landroid/os/IBinder;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 88
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 89
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_7
        0x2 -> :sswitch_6
        0x3 -> :sswitch_5
        0x4 -> :sswitch_4
        0x5 -> :sswitch_3
        0x6 -> :sswitch_2
        0x7 -> :sswitch_1
        0x5f4e5446 -> :sswitch_0
    .end sparse-switch
.end method
