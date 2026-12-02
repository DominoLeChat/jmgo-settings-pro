.class public Lcom/jmgo/vendor/middleware/RetryManager;
.super Ljava/lang/Object;
.source "RetryManager.java"


# static fields
.field private static final RETRY_MAX:I = 0x3

.field public static final RETRY_TYPE_GET_BYTE:I = 0xf

.field public static final RETRY_TYPE_GET_INT:I = 0xa

.field public static final RETRY_TYPE_GET_INT_ARRAY:I = 0xb

.field public static final RETRY_TYPE_GET_PROJECT_CONFIG:I = 0xe

.field public static final RETRY_TYPE_GET_STR:I = 0xc

.field public static final RETRY_TYPE_READ_DATA:I = 0xd

.field public static final RETRY_TYPE_SET_INT:I = 0x0

.field public static final RETRY_TYPE_SET_INT_ARRAY:I = 0x1

.field public static final RETRY_TYPE_SET_STR:I = 0x2

.field public static final RETRY_TYPE_WRITE_DATA:I = 0x3

.field private static final TAG:Ljava/lang/String; = "RetryManager"

.field private static instance:Lcom/jmgo/vendor/middleware/RetryManager;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mIJmGODlpManagerService:Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

.field private mTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

.field private mTvService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

.field private mTvSrcService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

.field private needResetSvc:Z


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mTvService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    .line 33
    iput-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    .line 34
    iput-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mTvSrcService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    .line 35
    iput-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mIJmGODlpManagerService:Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    .line 36
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->needResetSvc:Z

    .line 40
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mContext:Landroid/content/Context;

    .line 41
    return-void
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/RetryManager;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    const-class v0, Lcom/jmgo/vendor/middleware/RetryManager;

    monitor-enter v0

    .line 44
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/RetryManager;->instance:Lcom/jmgo/vendor/middleware/RetryManager;

    if-nez v1, :cond_0

    .line 45
    new-instance v1, Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/RetryManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jmgo/vendor/middleware/RetryManager;->instance:Lcom/jmgo/vendor/middleware/RetryManager;

    .line 47
    :cond_0
    sget-object v1, Lcom/jmgo/vendor/middleware/RetryManager;->instance:Lcom/jmgo/vendor/middleware/RetryManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 43
    .end local p0    # "context":Landroid/content/Context;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private resetSvc()V
    .locals 1

    .line 87
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mTvService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    .line 88
    iput-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    .line 89
    iput-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mTvSrcService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    .line 90
    iput-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mIJmGODlpManagerService:Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    .line 91
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->needResetSvc:Z

    .line 92
    return-void
.end method


# virtual methods
.method public getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;
    .locals 3

    .line 75
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mIJmGODlpManagerService:Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    if-nez v0, :cond_1

    .line 76
    invoke-static {}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getInstance()Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    move-result-object v0

    .line 77
    .local v0, "manager":Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;
    if-eqz v0, :cond_0

    .line 78
    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getDlpManagerService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mIJmGODlpManagerService:Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    goto :goto_0

    .line 80
    :cond_0
    const-string v1, "RetryManager"

    const-string v2, "getRemoteService ERROR"

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    .end local v0    # "manager":Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mIJmGODlpManagerService:Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    return-object v0
.end method

.method public retryAddClient(Landroid/os/IBinder;)Z
    .locals 4
    .param p1, "client"    # Landroid/os/IBinder;

    .line 447
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_1

    .line 449
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 450
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v1

    .line 451
    .local v1, "svc":Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;
    if-eqz v1, :cond_0

    .line 452
    iget-object v2, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->addClient(Ljava/lang/String;Landroid/os/IBinder;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    .line 456
    .end local v1    # "svc":Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;
    :cond_0
    goto :goto_1

    .line 454
    :catch_0
    move-exception v1

    .line 455
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "retry addClient Exception:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RetryManager"

    invoke-static {v3, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 447
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 458
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public retryGet(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6
    .param p1, "type"    # I
    .param p2, "key"    # Ljava/lang/Object;
    .param p3, "def"    # Ljava/lang/Object;

    .line 416
    const-string v0, "RetryManager"

    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_1

    .line 418
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 419
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v2

    .line 420
    .local v2, "svc":Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;
    if-eqz v2, :cond_0

    .line 421
    packed-switch p1, :pswitch_data_0

    .line 435
    goto :goto_1

    .line 433
    :pswitch_0
    move-object v3, p2

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move-object v4, p3

    check-cast v4, [B

    invoke-interface {v2, v3, v4}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->getByte(I[B)[B

    move-result-object v0

    return-object v0

    .line 431
    :pswitch_1
    move-object v3, p2

    check-cast v3, Ljava/lang/String;

    move-object v4, p3

    check-cast v4, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-interface {v2, v3, v4, v5}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->getProjectConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 429
    :pswitch_2
    move-object v3, p2

    check-cast v3, Ljava/lang/String;

    move-object v4, p3

    check-cast v4, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-interface {v2, v3, v4, v5}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->readDataStorage(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 427
    :pswitch_3
    move-object v3, p2

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 425
    :pswitch_4
    move-object v3, p2

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->getArray(I)[I

    move-result-object v0

    return-object v0

    .line 423
    :pswitch_5
    move-object v3, p2

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->get(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 435
    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "error type:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 441
    .end local v2    # "svc":Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;
    :cond_0
    goto :goto_2

    .line 439
    :catch_0
    move-exception v2

    .line 440
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "retry retryGet("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") Exception:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 443
    .end local v1    # "i":I
    :cond_1
    return-object p3

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public retryGetAudioDecodeType()I
    .locals 6

    .line 286
    const-string v0, "retryGetAudioDecodeType: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 288
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 289
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v3

    .line 290
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    if-eqz v3, :cond_0

    .line 291
    invoke-interface {v3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->getAudioDecodeType()I

    move-result v0

    return v0

    .line 293
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 297
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    goto :goto_1

    .line 295
    :catch_0
    move-exception v3

    .line 296
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 299
    .end local v2    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public retryGetAvCondMmpMode()I
    .locals 6

    .line 235
    const-string v0, "retryGetAvCondMmpMode: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 237
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 238
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v3

    .line 239
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    if-eqz v3, :cond_0

    .line 240
    invoke-interface {v3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->getAvCondMmpMode()I

    move-result v0

    return v0

    .line 242
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 246
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    goto :goto_1

    .line 244
    :catch_0
    move-exception v3

    .line 245
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 248
    .end local v2    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public retryGetDolbyAtmosType()I
    .locals 6

    .line 303
    const-string v0, "retryGetDolbyAtmosType: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 305
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 306
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v3

    .line 307
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    if-eqz v3, :cond_0

    .line 308
    invoke-interface {v3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->getDolbyAtmosType()I

    move-result v0

    return v0

    .line 310
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 314
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    goto :goto_1

    .line 312
    :catch_0
    move-exception v3

    .line 313
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 316
    .end local v2    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public retryGetFaWbRGBGain(II)Lcom/jmgo/vendor/middleware/tv/ColorTempData;
    .locals 6
    .param p1, "intputSrcType"    # I
    .param p2, "ColorTemp"    # I

    .line 217
    const-string v0, "retryGetFaWbRGBGain: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 219
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 220
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvFactoryRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v3

    .line 221
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;
    if-eqz v3, :cond_0

    .line 222
    invoke-interface {v3, p1, p2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;->getFaWbRGBGain(II)Lcom/jmgo/vendor/middleware/tv/ColorTempData;

    move-result-object v0

    return-object v0

    .line 224
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 228
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;
    goto :goto_1

    .line 226
    :catch_0
    move-exception v3

    .line 227
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 230
    .end local v2    # "i":I
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public retryGetIptsFrameRate()I
    .locals 6

    .line 337
    const-string v0, "retryGetIptsFrameRate: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 339
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 340
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v3

    .line 341
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    if-eqz v3, :cond_0

    .line 342
    invoke-interface {v3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->getIptsFrameRate()I

    move-result v0

    return v0

    .line 344
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 348
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    goto :goto_1

    .line 346
    :catch_0
    move-exception v3

    .line 347
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 350
    .end local v2    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public retryGetIptsInterlace()Z
    .locals 6

    .line 354
    const-string v0, "retryGetIptsInterlace: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 356
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 357
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v3

    .line 358
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    if-eqz v3, :cond_0

    .line 359
    invoke-interface {v3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->getIptsInterlace()Z

    move-result v0

    return v0

    .line 361
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 365
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    goto :goto_1

    .line 363
    :catch_0
    move-exception v3

    .line 364
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 354
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 367
    .end local v2    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public retryGetIptsRslt()Ljava/lang/String;
    .locals 6

    .line 371
    const-string v0, "retryGetIptsRslt: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 373
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 374
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v3

    .line 375
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    if-eqz v3, :cond_0

    .line 376
    invoke-interface {v3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->getIptsRslt()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 378
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 382
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    goto :goto_1

    .line 380
    :catch_0
    move-exception v3

    .line 381
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 384
    .end local v2    # "i":I
    :cond_1
    const-string v0, ""

    return-object v0
.end method

.method public retryIsDisplayADAtmos()Z
    .locals 6

    .line 320
    const-string v0, "retryIsDisplayADAtmos: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 322
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 323
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v3

    .line 324
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    if-eqz v3, :cond_0

    .line 325
    invoke-interface {v3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->isDisplayADAtmos()Z

    move-result v0

    return v0

    .line 327
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 331
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    goto :goto_1

    .line 329
    :catch_0
    move-exception v3

    .line 330
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 333
    .end local v2    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public retryIsSignalLocked()Z
    .locals 6

    .line 269
    const-string v0, "retryIsSignalLocked: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 271
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 272
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v3

    .line 273
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    if-eqz v3, :cond_0

    .line 274
    invoke-interface {v3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->isSignalLocked()Z

    move-result v0

    return v0

    .line 276
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 280
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    goto :goto_1

    .line 278
    :catch_0
    move-exception v3

    .line 279
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 282
    .end local v2    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public retryRemoteServiceGet(II)I
    .locals 6
    .param p1, "id"    # I
    .param p2, "args"    # I

    .line 113
    const-string v0, "retryRemoteServiceGet: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 115
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 116
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v3

    .line 117
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    if-eqz v3, :cond_0

    .line 118
    invoke-interface {v3, p1, p2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->get(II)I

    move-result v0

    return v0

    .line 120
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 124
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    goto :goto_1

    .line 122
    :catch_0
    move-exception v3

    .line 123
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 126
    .end local v2    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public retryRemoteServiceGetString(I)Ljava/lang/String;
    .locals 6
    .param p1, "id"    # I

    .line 147
    const-string v0, "retryRemoteServiceSet: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 149
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 150
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v3

    .line 151
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    if-eqz v3, :cond_0

    .line 152
    invoke-interface {v3, p1}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 154
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 158
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    goto :goto_1

    .line 156
    :catch_0
    move-exception v3

    .line 157
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 160
    .end local v2    # "i":I
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public retryRemoteServiceRegisterCallback(Ljava/lang/String;Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;)I
    .locals 6
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "cb"    # Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;

    .line 181
    const-string v0, "retryRemoteServiceRegisterCallback: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 183
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 184
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v3

    .line 185
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    if-eqz v3, :cond_0

    .line 186
    invoke-interface {v3, p1, p2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->registerTvSettingCallback(Ljava/lang/String;Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;)I

    move-result v0

    return v0

    .line 188
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 192
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    goto :goto_1

    .line 190
    :catch_0
    move-exception v3

    .line 191
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    const/16 v3, 0x7d0

    invoke-static {v3}, Lcom/jmgo/vendor/middleware/utils/Utility;->mSleep(I)V

    .line 181
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 195
    .end local v2    # "i":I
    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method public retryRemoteServiceSet(III)Z
    .locals 6
    .param p1, "id"    # I
    .param p2, "args0"    # I
    .param p3, "args1"    # I

    .line 96
    const-string v0, "retryRemoteServiceSet: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 98
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 99
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v3

    .line 100
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    if-eqz v3, :cond_0

    .line 101
    invoke-interface {v3, p1, p2, p3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->set(III)Z

    move-result v0

    return v0

    .line 103
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 107
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    goto :goto_1

    .line 105
    :catch_0
    move-exception v3

    .line 106
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 109
    .end local v2    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public retryRemoteServiceSetString(ILjava/lang/String;)I
    .locals 6
    .param p1, "id"    # I
    .param p2, "value"    # Ljava/lang/String;

    .line 130
    const-string v0, "retryRemoteServiceSet: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 132
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 133
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v3

    .line 134
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    if-eqz v3, :cond_0

    .line 135
    invoke-interface {v3, p1, p2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->setString(ILjava/lang/String;)I

    move-result v0

    return v0

    .line 137
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 141
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    goto :goto_1

    .line 139
    :catch_0
    move-exception v3

    .line 140
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 143
    .end local v2    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public retryRemoteServiceSetSurface(Landroid/view/Surface;)I
    .locals 6
    .param p1, "surface"    # Landroid/view/Surface;

    .line 164
    const-string v0, "retryRemoteServiceSetSurface: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 166
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 167
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v3

    .line 168
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    if-eqz v3, :cond_0

    .line 169
    invoke-interface {v3, p1}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->setSurface(Landroid/view/Surface;)I

    move-result v0

    return v0

    .line 171
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 175
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    goto :goto_1

    .line 173
    :catch_0
    move-exception v3

    .line 174
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 177
    .end local v2    # "i":I
    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method public retryRemoveClient(Landroid/os/IBinder;)Z
    .locals 4
    .param p1, "client"    # Landroid/os/IBinder;

    .line 462
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_1

    .line 464
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 465
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v1

    .line 466
    .local v1, "svc":Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;
    if-eqz v1, :cond_0

    .line 467
    iget-object v2, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->removeClient(Ljava/lang/String;Landroid/os/IBinder;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    .line 471
    .end local v1    # "svc":Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;
    :cond_0
    goto :goto_1

    .line 469
    :catch_0
    move-exception v1

    .line 470
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "retry retryRemoveClient Exception:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RetryManager"

    invoke-static {v3, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 462
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 473
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public retrySet(ILjava/lang/Object;Ljava/lang/Object;)I
    .locals 6
    .param p1, "type"    # I
    .param p2, "key"    # Ljava/lang/Object;
    .param p3, "value"    # Ljava/lang/Object;

    .line 389
    const-string v0, "RetryManager"

    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ge v1, v2, :cond_1

    .line 391
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 392
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v2

    .line 393
    .local v2, "svc":Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;
    if-eqz v2, :cond_0

    .line 394
    packed-switch p1, :pswitch_data_0

    .line 404
    goto :goto_1

    .line 402
    :pswitch_0
    move-object v4, p2

    check-cast v4, Ljava/lang/String;

    move-object v5, p3

    check-cast v5, Ljava/lang/String;

    invoke-interface {v2, v4, v5, v3}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->writeDataStorage(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    return v0

    .line 400
    :pswitch_1
    move-object v3, p2

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move-object v4, p3

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->setString(ILjava/lang/String;)I

    move-result v0

    return v0

    .line 398
    :pswitch_2
    move-object v3, p2

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move-object v4, p3

    check-cast v4, [I

    invoke-interface {v2, v3, v4}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->setArray(I[I)I

    move-result v0

    return v0

    .line 396
    :pswitch_3
    move-object v3, p2

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move-object v4, p3

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-interface {v2, v3, v4}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->set(II)I

    move-result v0

    return v0

    .line 404
    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "error type:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 410
    .end local v2    # "svc":Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;
    :cond_0
    goto :goto_2

    .line 408
    :catch_0
    move-exception v2

    .line 409
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "retry retrySet("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") Exception:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 389
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 412
    .end local v1    # "i":I
    :cond_1
    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public retrySetAvCondMmpMode(I)V
    .locals 6
    .param p1, "mode"    # I

    .line 252
    const-string v0, "retrySetAvCondMmpMode: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 254
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 255
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v3

    .line 256
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    if-eqz v3, :cond_0

    .line 257
    invoke-interface {v3, p1}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->setAvCondMmpMode(I)V

    .line 258
    return-void

    .line 260
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 264
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    goto :goto_1

    .line 262
    :catch_0
    move-exception v3

    .line 263
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 266
    .end local v2    # "i":I
    :cond_1
    return-void
.end method

.method public retryTvFactoryRemoteService(IIIII)Z
    .locals 10
    .param p1, "intputSrcType"    # I
    .param p2, "ColorTemp"    # I
    .param p3, "RGain"    # I
    .param p4, "GGain"    # I
    .param p5, "BGain"    # I

    .line 200
    const-string v0, "retryTvFactoryRemoteService: retry fail:"

    const-string v1, "RetryManager"

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 202
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->resetSvc()V

    .line 203
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvFactoryRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v3

    .line 204
    .local v3, "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;
    if-eqz v3, :cond_0

    .line 205
    move-object v4, v3

    move v5, p1

    move v6, p2

    move v7, p3

    move v8, p4

    move v9, p5

    invoke-interface/range {v4 .. v9}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;->setFaWbRGBGain(IIIII)Z

    move-result v0

    return v0

    .line 207
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 211
    .end local v3    # "svc":Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;
    goto :goto_1

    .line 209
    :catch_0
    move-exception v3

    .line 210
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 213
    .end local v2    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public tvFactoryRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;
    .locals 2

    .line 59
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    if-nez v0, :cond_0

    .line 60
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mContext:Landroid/content/Context;

    iget-boolean v1, p0, Lcom/jmgo/vendor/middleware/RetryManager;->needResetSvc:Z

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getInstance(Landroid/content/Context;Z)Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getFactoryService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    .line 61
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->needResetSvc:Z

    .line 63
    :cond_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    return-object v0
.end method

.method public tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    .locals 2

    .line 67
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mTvSrcService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    if-nez v0, :cond_0

    .line 68
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mContext:Landroid/content/Context;

    iget-boolean v1, p0, Lcom/jmgo/vendor/middleware/RetryManager;->needResetSvc:Z

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getInstance(Landroid/content/Context;Z)Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getTvInputSrcService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mTvSrcService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    .line 69
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->needResetSvc:Z

    .line 71
    :cond_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mTvSrcService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    return-object v0
.end method

.method public tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    .locals 2

    .line 51
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mTvService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    if-nez v0, :cond_0

    .line 52
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mContext:Landroid/content/Context;

    iget-boolean v1, p0, Lcom/jmgo/vendor/middleware/RetryManager;->needResetSvc:Z

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getInstance(Landroid/content/Context;Z)Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getTvSettingService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mTvService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    .line 53
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->needResetSvc:Z

    .line 55
    :cond_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/RetryManager;->mTvService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    return-object v0
.end method
