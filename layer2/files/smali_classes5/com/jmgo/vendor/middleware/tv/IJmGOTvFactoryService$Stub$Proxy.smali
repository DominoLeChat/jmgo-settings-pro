.class Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub$Proxy;
.super Ljava/lang/Object;
.source "IJmGOTvFactoryService.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .locals 0
    .param p1, "remote"    # Landroid/os/IBinder;

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    .line 149
    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public getFaWbRGBGain(II)Lcom/jmgo/vendor/middleware/tv/ColorTempData;
    .locals 5
    .param p1, "intputSrcType"    # I
    .param p2, "ColorTemp"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 185
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 186
    .local v0, "_data":Landroid/os/Parcel;
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 189
    .local v1, "_reply":Landroid/os/Parcel;
    :try_start_0
    const-string v2, "com.jmgo.middleware.tv.IJmGOTvFactoryService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 190
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 191
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 192
    iget-object v2, p0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    .line 193
    .local v2, "_status":Z
    if-nez v2, :cond_0

    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->getDefaultImpl()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 194
    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->getDefaultImpl()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v3

    invoke-interface {v3, p1, p2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;->getFaWbRGBGain(II)Lcom/jmgo/vendor/middleware/tv/ColorTempData;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 206
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 194
    return-object v3

    .line 196
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 197
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_1

    .line 198
    sget-object v3, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v3, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/jmgo/vendor/middleware/tv/ColorTempData;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .local v3, "_result":Lcom/jmgo/vendor/middleware/tv/ColorTempData;
    goto :goto_0

    .line 201
    .end local v3    # "_result":Lcom/jmgo/vendor/middleware/tv/ColorTempData;
    :cond_1
    const/4 v3, 0x0

    .line 205
    .end local v2    # "_status":Z
    .restart local v3    # "_result":Lcom/jmgo/vendor/middleware/tv/ColorTempData;
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 206
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 207
    nop

    .line 208
    return-object v3

    .line 205
    .end local v3    # "_result":Lcom/jmgo/vendor/middleware/tv/ColorTempData;
    :catchall_0
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 206
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 207
    throw v2
.end method

.method public getInterfaceDescriptor()Ljava/lang/String;
    .locals 1

    .line 156
    const-string v0, "com.jmgo.middleware.tv.IJmGOTvFactoryService"

    return-object v0
.end method

.method public getSarAdcLevel(I)I
    .locals 5
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 253
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 254
    .local v0, "_data":Landroid/os/Parcel;
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 257
    .local v1, "_reply":Landroid/os/Parcel;
    :try_start_0
    const-string v2, "com.jmgo.middleware.tv.IJmGOTvFactoryService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 258
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 259
    iget-object v2, p0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x5

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    .line 260
    .local v2, "_status":Z
    if-nez v2, :cond_0

    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->getDefaultImpl()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 261
    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->getDefaultImpl()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v3

    invoke-interface {v3, p1}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;->getSarAdcLevel(I)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 267
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 268
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 261
    return v3

    .line 263
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 264
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v2, v3

    .line 267
    .local v2, "_result":I
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 268
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 269
    nop

    .line 270
    return v2

    .line 267
    .end local v2    # "_result":I
    :catchall_0
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 268
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 269
    throw v2
.end method

.method public getSpdifOutMode()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 233
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 234
    .local v0, "_data":Landroid/os/Parcel;
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 237
    .local v1, "_reply":Landroid/os/Parcel;
    :try_start_0
    const-string v2, "com.jmgo.middleware.tv.IJmGOTvFactoryService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 238
    iget-object v2, p0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    .line 239
    .local v2, "_status":Z
    if-nez v2, :cond_0

    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->getDefaultImpl()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 240
    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->getDefaultImpl()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v3

    invoke-interface {v3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;->getSpdifOutMode()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 246
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 247
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 240
    return v3

    .line 242
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 243
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v2, v3

    .line 246
    .local v2, "_result":I
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 247
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 248
    nop

    .line 249
    return v2

    .line 246
    .end local v2    # "_result":I
    :catchall_0
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 247
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 248
    throw v2
.end method

.method public setFaWbRGBGain(IIIII)Z
    .locals 15
    .param p1, "intputSrcType"    # I
    .param p2, "ColorTemp"    # I
    .param p3, "RGain"    # I
    .param p4, "GGain"    # I
    .param p5, "BGain"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 160
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 161
    .local v1, "_data":Landroid/os/Parcel;
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 164
    .local v2, "_reply":Landroid/os/Parcel;
    :try_start_0
    const-string v0, "com.jmgo.middleware.tv.IJmGOTvFactoryService"

    invoke-virtual {v1, v0}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 165
    move/from16 v9, p1

    :try_start_1
    invoke-virtual {v1, v9}, Landroid/os/Parcel;->writeInt(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 166
    move/from16 v10, p2

    :try_start_2
    invoke-virtual {v1, v10}, Landroid/os/Parcel;->writeInt(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 167
    move/from16 v11, p3

    :try_start_3
    invoke-virtual {v1, v11}, Landroid/os/Parcel;->writeInt(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 168
    move/from16 v12, p4

    :try_start_4
    invoke-virtual {v1, v12}, Landroid/os/Parcel;->writeInt(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 169
    move/from16 v13, p5

    :try_start_5
    invoke-virtual {v1, v13}, Landroid/os/Parcel;->writeInt(I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 170
    move-object v14, p0

    :try_start_6
    iget-object v0, v14, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-interface {v0, v4, v1, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    .line 171
    .local v0, "_status":Z
    if-nez v0, :cond_0

    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->getDefaultImpl()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 172
    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->getDefaultImpl()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v3

    move/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    invoke-interface/range {v3 .. v8}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;->setFaWbRGBGain(IIIII)Z

    move-result v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 178
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 179
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 172
    return v3

    .line 174
    :cond_0
    :try_start_7
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    .line 175
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    move-result v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-eqz v5, :cond_1

    move v3, v4

    :cond_1
    move v0, v3

    .line 178
    .local v0, "_result":Z
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 179
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 180
    nop

    .line 181
    return v0

    .line 178
    .end local v0    # "_result":Z
    :catchall_0
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object v14, p0

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object v14, p0

    goto :goto_3

    :catchall_3
    move-exception v0

    move-object v14, p0

    goto :goto_2

    :catchall_4
    move-exception v0

    move-object v14, p0

    goto :goto_1

    :catchall_5
    move-exception v0

    move-object v14, p0

    goto :goto_0

    :catchall_6
    move-exception v0

    move-object v14, p0

    move/from16 v9, p1

    :goto_0
    move/from16 v10, p2

    :goto_1
    move/from16 v11, p3

    :goto_2
    move/from16 v12, p4

    :goto_3
    move/from16 v13, p5

    :goto_4
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 179
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 180
    throw v0
.end method

.method public setSpdifOutMode(I)Z
    .locals 5
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 212
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 213
    .local v0, "_data":Landroid/os/Parcel;
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 216
    .local v1, "_reply":Landroid/os/Parcel;
    :try_start_0
    const-string v2, "com.jmgo.middleware.tv.IJmGOTvFactoryService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 217
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 218
    iget-object v2, p0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    .line 219
    .local v2, "_status":Z
    if-nez v2, :cond_0

    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->getDefaultImpl()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 220
    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->getDefaultImpl()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v3

    invoke-interface {v3, p1}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;->setSpdifOutMode(I)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 226
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 227
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 220
    return v3

    .line 222
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 223
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_1

    const/4 v4, 0x1

    :cond_1
    move v2, v4

    .line 226
    .local v2, "_result":Z
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 227
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 228
    nop

    .line 229
    return v2

    .line 226
    .end local v2    # "_result":Z
    :catchall_0
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 227
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 228
    throw v2
.end method
