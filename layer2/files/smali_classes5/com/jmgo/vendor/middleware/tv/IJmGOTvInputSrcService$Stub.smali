.class public abstract Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;
.super Landroid/os/Binder;
.source "IJmGOTvInputSrcService.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.jmgo.middleware.tv.IJmGOTvInputSrcService"

.field static final TRANSACTION_getAllmMode:I = 0xc

.field static final TRANSACTION_getAudioDecodeType:I = 0x4

.field static final TRANSACTION_getAvCondMmpMode:I = 0x6

.field static final TRANSACTION_getDolbyAtmosType:I = 0x3

.field static final TRANSACTION_getIptsFrameRate:I = 0x7

.field static final TRANSACTION_getIptsInterlace:I = 0x8

.field static final TRANSACTION_getIptsRslt:I = 0x1

.field static final TRANSACTION_getVrrMode:I = 0xe

.field static final TRANSACTION_isDisplayADAtmos:I = 0x2

.field static final TRANSACTION_isSignalLocked:I = 0xf

.field static final TRANSACTION_muteTVAudioInternal:I = 0x9

.field static final TRANSACTION_setAllmMode:I = 0xb

.field static final TRANSACTION_setAvCondMmpMode:I = 0x5

.field static final TRANSACTION_setVrrMode:I = 0xd

.field static final TRANSACTION_unmuteTVAudioInternal:I = 0xa


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 80
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 81
    const-string v0, "com.jmgo.middleware.tv.IJmGOTvInputSrcService"

    invoke-virtual {p0, p0, v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 82
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 89
    if-nez p0, :cond_0

    .line 90
    const/4 v0, 0x0

    return-object v0

    .line 92
    :cond_0
    const-string v0, "com.jmgo.middleware.tv.IJmGOTvInputSrcService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 93
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    if-eqz v1, :cond_1

    .line 94
    move-object v1, v0

    check-cast v1, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    return-object v1

    .line 96
    :cond_1
    new-instance v1, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    .locals 1

    .line 584
    sget-object v0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;)Z
    .locals 2
    .param p0, "impl"    # Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    .line 574
    sget-object v0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    if-nez v0, :cond_1

    .line 577
    if-eqz p0, :cond_0

    .line 578
    sput-object p0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    .line 579
    const/4 v0, 0x1

    return v0

    .line 581
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 575
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 100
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

    .line 104
    const-string v0, "com.jmgo.middleware.tv.IJmGOTvInputSrcService"

    .line 105
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    sparse-switch p1, :sswitch_data_0

    .line 237
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 109
    :sswitch_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 110
    return v1

    .line 229
    :sswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 230
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->isSignalLocked()Z

    move-result v2

    .line 231
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 232
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 233
    return v1

    .line 221
    .end local v2    # "_result":Z
    :sswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 222
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->getVrrMode()I

    move-result v2

    .line 223
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 224
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 225
    return v1

    .line 211
    .end local v2    # "_result":I
    :sswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 213
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 214
    .local v2, "_arg0":I
    invoke-virtual {p0, v2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->setVrrMode(I)I

    move-result v3

    .line 215
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 216
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 217
    return v1

    .line 203
    .end local v2    # "_arg0":I
    .end local v3    # "_result":I
    :sswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 204
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->getAllmMode()I

    move-result v2

    .line 205
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 206
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 207
    return v1

    .line 193
    .end local v2    # "_result":I
    :sswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 195
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 196
    .local v2, "_arg0":I
    invoke-virtual {p0, v2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->setAllmMode(I)I

    move-result v3

    .line 197
    .restart local v3    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 198
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 199
    return v1

    .line 186
    .end local v2    # "_arg0":I
    .end local v3    # "_result":I
    :sswitch_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 187
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->unmuteTVAudioInternal()V

    .line 188
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 189
    return v1

    .line 179
    :sswitch_7
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 180
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->muteTVAudioInternal()V

    .line 181
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 182
    return v1

    .line 171
    :sswitch_8
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 172
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->getIptsInterlace()Z

    move-result v2

    .line 173
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 174
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 175
    return v1

    .line 163
    .end local v2    # "_result":Z
    :sswitch_9
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 164
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->getIptsFrameRate()I

    move-result v2

    .line 165
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 166
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 167
    return v1

    .line 155
    .end local v2    # "_result":I
    :sswitch_a
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 156
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->getAvCondMmpMode()I

    move-result v2

    .line 157
    .restart local v2    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 158
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 159
    return v1

    .line 146
    .end local v2    # "_result":I
    :sswitch_b
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 148
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 149
    .local v2, "_arg0":I
    invoke-virtual {p0, v2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->setAvCondMmpMode(I)V

    .line 150
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 151
    return v1

    .line 138
    .end local v2    # "_arg0":I
    :sswitch_c
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 139
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->getAudioDecodeType()I

    move-result v2

    .line 140
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 141
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 142
    return v1

    .line 130
    .end local v2    # "_result":I
    :sswitch_d
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 131
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->getDolbyAtmosType()I

    move-result v2

    .line 132
    .restart local v2    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 133
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 134
    return v1

    .line 122
    .end local v2    # "_result":I
    :sswitch_e
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 123
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->isDisplayADAtmos()Z

    move-result v2

    .line 124
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 125
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 126
    return v1

    .line 114
    .end local v2    # "_result":Z
    :sswitch_f
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 115
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->getIptsRslt()Ljava/lang/String;

    move-result-object v2

    .line 116
    .local v2, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 117
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 118
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_f
        0x2 -> :sswitch_e
        0x3 -> :sswitch_d
        0x4 -> :sswitch_c
        0x5 -> :sswitch_b
        0x6 -> :sswitch_a
        0x7 -> :sswitch_9
        0x8 -> :sswitch_8
        0x9 -> :sswitch_7
        0xa -> :sswitch_6
        0xb -> :sswitch_5
        0xc -> :sswitch_4
        0xd -> :sswitch_3
        0xe -> :sswitch_2
        0xf -> :sswitch_1
        0x5f4e5446 -> :sswitch_0
    .end sparse-switch
.end method
