.class public abstract Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Stub;
.super Landroid/os/Binder;
.source "IJmGOTvSettingService.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.jmgo.middleware.tv.IJmGOTvSettingService"

.field static final TRANSACTION_get:I = 0x2

.field static final TRANSACTION_getString:I = 0x4

.field static final TRANSACTION_registerTvSettingCallback:I = 0x6

.field static final TRANSACTION_set:I = 0x1

.field static final TRANSACTION_setString:I = 0x3

.field static final TRANSACTION_setSurface:I = 0x5


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 46
    const-string v0, "com.jmgo.middleware.tv.IJmGOTvSettingService"

    invoke-virtual {p0, p0, v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 47
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 54
    if-nez p0, :cond_0

    .line 55
    const/4 v0, 0x0

    return-object v0

    .line 57
    :cond_0
    const-string v0, "com.jmgo.middleware.tv.IJmGOTvSettingService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 58
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    if-eqz v1, :cond_1

    .line 59
    move-object v1, v0

    check-cast v1, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    return-object v1

    .line 61
    :cond_1
    new-instance v1, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    .locals 1

    .line 332
    sget-object v0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;)Z
    .locals 2
    .param p0, "impl"    # Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    .line 322
    sget-object v0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    if-nez v0, :cond_1

    .line 325
    if-eqz p0, :cond_0

    .line 326
    sput-object p0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    .line 327
    const/4 v0, 0x1

    return v0

    .line 329
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 323
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 65
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 6
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 69
    const-string v0, "com.jmgo.middleware.tv.IJmGOTvSettingService"

    .line 70
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    sparse-switch p1, :sswitch_data_0

    .line 154
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 74
    :sswitch_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 75
    return v1

    .line 142
    :sswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 144
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 146
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;

    move-result-object v3

    .line 147
    .local v3, "_arg1":Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;
    invoke-virtual {p0, v2, v3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Stub;->registerTvSettingCallback(Ljava/lang/String;Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;)I

    move-result v4

    .line 148
    .local v4, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 149
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 150
    return v1

    .line 127
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;
    .end local v4    # "_result":I
    :sswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 129
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_0

    .line 130
    sget-object v2, Landroid/view/Surface;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/Surface;

    .local v2, "_arg0":Landroid/view/Surface;
    goto :goto_0

    .line 133
    .end local v2    # "_arg0":Landroid/view/Surface;
    :cond_0
    const/4 v2, 0x0

    .line 135
    .restart local v2    # "_arg0":Landroid/view/Surface;
    :goto_0
    invoke-virtual {p0, v2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Stub;->setSurface(Landroid/view/Surface;)I

    move-result v3

    .line 136
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 137
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 138
    return v1

    .line 117
    .end local v2    # "_arg0":Landroid/view/Surface;
    .end local v3    # "_result":I
    :sswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 119
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 120
    .local v2, "_arg0":I
    invoke-virtual {p0, v2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Stub;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 121
    .local v3, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 122
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 123
    return v1

    .line 105
    .end local v2    # "_arg0":I
    .end local v3    # "_result":Ljava/lang/String;
    :sswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 107
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 109
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 110
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v2, v3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Stub;->setString(ILjava/lang/String;)I

    move-result v4

    .line 111
    .restart local v4    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 112
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 113
    return v1

    .line 93
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_result":I
    :sswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 95
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 97
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 98
    .local v3, "_arg1":I
    invoke-virtual {p0, v2, v3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Stub;->get(II)I

    move-result v4

    .line 99
    .restart local v4    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 100
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 101
    return v1

    .line 79
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_result":I
    :sswitch_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 81
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 83
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 85
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 86
    .local v4, "_arg2":I
    invoke-virtual {p0, v2, v3, v4}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Stub;->set(III)Z

    move-result v5

    .line 87
    .local v5, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 88
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 89
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_6
        0x2 -> :sswitch_5
        0x3 -> :sswitch_4
        0x4 -> :sswitch_3
        0x5 -> :sswitch_2
        0x6 -> :sswitch_1
        0x5f4e5446 -> :sswitch_0
    .end sparse-switch
.end method
