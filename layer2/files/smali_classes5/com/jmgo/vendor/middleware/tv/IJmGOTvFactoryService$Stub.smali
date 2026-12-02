.class public abstract Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;
.super Landroid/os/Binder;
.source "IJmGOTvFactoryService.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.jmgo.middleware.tv.IJmGOTvFactoryService"

.field static final TRANSACTION_getFaWbRGBGain:I = 0x2

.field static final TRANSACTION_getSarAdcLevel:I = 0x5

.field static final TRANSACTION_getSpdifOutMode:I = 0x4

.field static final TRANSACTION_setFaWbRGBGain:I = 0x1

.field static final TRANSACTION_setSpdifOutMode:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 42
    const-string v0, "com.jmgo.middleware.tv.IJmGOTvFactoryService"

    invoke-virtual {p0, p0, v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 43
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 50
    if-nez p0, :cond_0

    .line 51
    const/4 v0, 0x0

    return-object v0

    .line 53
    :cond_0
    const-string v0, "com.jmgo.middleware.tv.IJmGOTvFactoryService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 54
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    if-eqz v1, :cond_1

    .line 55
    move-object v1, v0

    check-cast v1, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    return-object v1

    .line 57
    :cond_1
    new-instance v1, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;
    .locals 1

    .line 293
    sget-object v0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;)Z
    .locals 2
    .param p0, "impl"    # Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    .line 283
    sget-object v0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    if-nez v0, :cond_1

    .line 286
    if-eqz p0, :cond_0

    .line 287
    sput-object p0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    .line 288
    const/4 v0, 0x1

    return v0

    .line 290
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 284
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 61
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 16
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 65
    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    const-string v9, "com.jmgo.middleware.tv.IJmGOTvFactoryService"

    .line 66
    .local v9, "descriptor":Ljava/lang/String;
    const/4 v10, 0x1

    sparse-switch p1, :sswitch_data_0

    .line 139
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 70
    :sswitch_0
    invoke-virtual {v8, v9}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 71
    return v10

    .line 129
    :sswitch_1
    invoke-virtual {v7, v9}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 131
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 132
    .local v0, "_arg0":I
    invoke-virtual {v6, v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->getSarAdcLevel(I)I

    move-result v1

    .line 133
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 134
    invoke-virtual {v8, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 135
    return v10

    .line 121
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :sswitch_2
    invoke-virtual {v7, v9}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 122
    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->getSpdifOutMode()I

    move-result v0

    .line 123
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 124
    invoke-virtual {v8, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 125
    return v10

    .line 111
    .end local v0    # "_result":I
    :sswitch_3
    invoke-virtual {v7, v9}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 113
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 114
    .local v0, "_arg0":I
    invoke-virtual {v6, v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->setSpdifOutMode(I)Z

    move-result v1

    .line 115
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 116
    invoke-virtual {v8, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 117
    return v10

    .line 93
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :sswitch_4
    invoke-virtual {v7, v9}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 95
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 97
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 98
    .local v1, "_arg1":I
    invoke-virtual {v6, v0, v1}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->getFaWbRGBGain(II)Lcom/jmgo/vendor/middleware/tv/ColorTempData;

    move-result-object v2

    .line 99
    .local v2, "_result":Lcom/jmgo/vendor/middleware/tv/ColorTempData;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 100
    if-eqz v2, :cond_0

    .line 101
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->writeInt(I)V

    .line 102
    invoke-virtual {v2, v8, v10}, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_0

    .line 105
    :cond_0
    const/4 v3, 0x0

    invoke-virtual {v8, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 107
    :goto_0
    return v10

    .line 75
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":Lcom/jmgo/vendor/middleware/tv/ColorTempData;
    :sswitch_5
    invoke-virtual {v7, v9}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 77
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v11

    .line 79
    .local v11, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v12

    .line 81
    .local v12, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v13

    .line 83
    .local v13, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v14

    .line 85
    .local v14, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 86
    .local v15, "_arg4":I
    move-object/from16 v0, p0

    move v1, v11

    move v2, v12

    move v3, v13

    move v4, v14

    move v5, v15

    invoke-virtual/range {v0 .. v5}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->setFaWbRGBGain(IIIII)Z

    move-result v0

    .line 87
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 88
    invoke-virtual {v8, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 89
    return v10

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_5
        0x2 -> :sswitch_4
        0x3 -> :sswitch_3
        0x4 -> :sswitch_2
        0x5 -> :sswitch_1
        0x5f4e5446 -> :sswitch_0
    .end sparse-switch
.end method
