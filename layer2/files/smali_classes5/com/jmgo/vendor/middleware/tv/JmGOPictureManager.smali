.class public Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;
.super Ljava/lang/Object;
.source "JmGOPictureManager.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/tv/IJmGOPicture;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$PICTURE_MODE;,
        Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;
    }
.end annotation


# static fields
.field public static final AUTO_COLOR_TEMP_OFF:I = 0x0

.field public static final AUTO_COLOR_TEMP_ON:I = 0x1

.field private static final TAG:Ljava/lang/String; = "JmGOPictureManager"

.field static mInstance:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;


# instance fields
.field private final callbackMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 65
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mInstance:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->callbackMap:Ljava/util/Map;

    .line 111
    return-void
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    const-class v0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;

    monitor-enter v0

    .line 114
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mInstance:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;

    if-nez v1, :cond_0

    .line 115
    new-instance v1, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mInstance:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;

    .line 116
    invoke-static {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/RetryManager;

    move-result-object v2

    iput-object v2, v1, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    .line 118
    :cond_0
    sget-object v1, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mInstance:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 113
    .end local p0    # "context":Landroid/content/Context;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private remoteServiceGet(II)I
    .locals 3
    .param p1, "id"    # I
    .param p2, "args"    # I

    .line 134
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->get(II)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 136
    :catch_0
    move-exception v0

    .line 137
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "remoteServiceGet:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " args:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " e:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOPictureManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0, p1, p2}, Lcom/jmgo/vendor/middleware/RetryManager;->retryRemoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method private remoteServiceSet(III)Z
    .locals 3
    .param p1, "id"    # I
    .param p2, "args0"    # I
    .param p3, "args1"    # I

    .line 123
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->set(III)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 125
    :catch_0
    move-exception v0

    .line 126
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "remoteServiceSet:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " args0:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " args1:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " e:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOPictureManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/jmgo/vendor/middleware/RetryManager;->retryRemoteServiceSet(III)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public binderDied()V
    .locals 4

    .line 1047
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1048
    .local v0, "handler":Landroid/os/Handler;
    new-instance v1, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;)V

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1056
    return-void
.end method

.method public enableDynamicContrastEnhance(Z)V
    .locals 2
    .param p1, "enable"    # Z

    .line 520
    const-string v0, "JmGOPictureManager"

    const-string v1, "enableDynamicContrastEnhance: NO IMPL."

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 521
    return-void
.end method

.method public enableReproductionRatio(Z)V
    .locals 2
    .param p1, "enable"    # Z

    .line 509
    const-string v0, "JmGOPictureManager"

    const-string v1, "enableReproductionRatio: NO IMPL."

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 510
    return-void
.end method

.method public getAIContrastMode()I
    .locals 2

    .line 1009
    const/16 v0, 0x581

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getArcType()I
    .locals 2

    .line 414
    const/16 v0, 0x40b

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getAutoHighRefreshRate()I
    .locals 2

    .line 603
    const/16 v0, 0x428

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getAutoLowLatencyLevel()I
    .locals 2

    .line 484
    const/16 v0, 0x541

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getAutoLowLatencyMode()I
    .locals 2

    .line 474
    const/16 v0, 0x540

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getBriBlue()I
    .locals 2

    .line 909
    const/16 v0, 0x54a

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getBriCyan()I
    .locals 2

    .line 919
    const/16 v0, 0x54b

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getBriFlesh()I
    .locals 2

    .line 949
    const/16 v0, 0x54e

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getBriGreen()I
    .locals 2

    .line 899
    const/16 v0, 0x549

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getBriMagenta()I
    .locals 2

    .line 939
    const/16 v0, 0x54d

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getBriRed()I
    .locals 2

    .line 889
    const/16 v0, 0x548

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getBriYellow()I
    .locals 2

    .line 929
    const/16 v0, 0x54c

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getBright()I
    .locals 2

    .line 189
    const/16 v0, 0x3f0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getColorBooster()I
    .locals 2

    .line 858
    const/16 v0, 0x546

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getColorRange()I
    .locals 2

    .line 399
    const/16 v0, 0x400

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getColorTemp()I
    .locals 2

    .line 239
    const/16 v0, 0x3f5

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getColorTempAuto()I
    .locals 2

    .line 434
    const/16 v0, 0x411

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getColorTunerEnable()I
    .locals 2

    .line 878
    const/16 v0, 0x424

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getContrast()I
    .locals 2

    .line 199
    const/16 v0, 0x3f1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getCurrentGameMode()I
    .locals 2

    .line 984
    const/16 v0, 0x572

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getDRC()I
    .locals 2

    .line 424
    const/16 v0, 0x40c

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getDarkEnhancement()I
    .locals 2

    .line 994
    const/16 v0, 0x580

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getDeContour()I
    .locals 2

    .line 843
    const/16 v0, 0x504

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getDynamicContrast()I
    .locals 2

    .line 573
    const/16 v0, 0x419

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getFaWbRGBGain(II)Lcom/jmgo/vendor/middleware/tv/ColorTempData;
    .locals 3
    .param p1, "intputSrcType"    # I
    .param p2, "ColorTemp"    # I

    .line 324
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvFactoryRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;->getFaWbRGBGain(II)Lcom/jmgo/vendor/middleware/tv/ColorTempData;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 326
    :catch_0
    move-exception v0

    .line 327
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getFaWbRGBGain Exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOPictureManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0, p1, p2}, Lcom/jmgo/vendor/middleware/RetryManager;->retryGetFaWbRGBGain(II)Lcom/jmgo/vendor/middleware/tv/ColorTempData;

    move-result-object v0

    return-object v0
.end method

.method public getGameAppLowLatencyLevel()I
    .locals 2

    .line 504
    const/16 v0, 0x544

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getGameAppLowLatencyMode()I
    .locals 2

    .line 494
    const/16 v0, 0x543

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getGameMode()I
    .locals 2

    .line 464
    const/16 v0, 0x40f

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getGameModeGamePicType()I
    .locals 2

    .line 974
    const/16 v0, 0x571

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getGameModeLowLatency()I
    .locals 2

    .line 964
    const/16 v0, 0x570

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getGammaValue()I
    .locals 2

    .line 558
    const/16 v0, 0x418

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getHDMIRGBRange()I
    .locals 2

    .line 868
    const/16 v0, 0x547

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getHdrStatus()I
    .locals 2

    .line 302
    const/16 v0, 0x3f9

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getHdrTmoLevel()I
    .locals 2

    .line 643
    const/16 v0, 0x502

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getHue()I
    .locals 2

    .line 209
    const/16 v0, 0x3f2

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getHueBlue()I
    .locals 2

    .line 743
    const/16 v0, 0x523

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getHueCyan()I
    .locals 2

    .line 753
    const/16 v0, 0x524

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getHueFlesh()I
    .locals 2

    .line 783
    const/16 v0, 0x527

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getHueGreen()I
    .locals 2

    .line 733
    const/16 v0, 0x522

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getHueMagenta()I
    .locals 2

    .line 773
    const/16 v0, 0x526

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getHueRed()I
    .locals 2

    .line 723
    const/16 v0, 0x521

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getHueYellow()I
    .locals 2

    .line 763
    const/16 v0, 0x525

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getInt(II)I
    .locals 2
    .param p1, "id"    # I
    .param p2, "args"    # I

    .line 150
    sget v0, Lcom/jmgo/vendor/middleware/utils/Log;->DEBUG:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setInt("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") Caller:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JmGOPictureManager"

    invoke-static {v1, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getLocalContrast()I
    .locals 2

    .line 633
    const/16 v0, 0x501

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getLuma()I
    .locals 2

    .line 959
    const/16 v0, 0x560

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getMEMCLevel()I
    .locals 2

    .line 267
    const/16 v0, 0x3f7

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getMpegNoiseReduction()I
    .locals 2

    .line 287
    const/16 v0, 0x3f8

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getNoiseReduction()I
    .locals 2

    .line 277
    const/16 v0, 0x3f8

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getPCMode()I
    .locals 2

    .line 454
    const/16 v0, 0x40e

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getPictureMode()Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$PICTURE_MODE;
    .locals 2

    .line 253
    const/16 v0, 0x3f6

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    .line 254
    .local v0, "result":I
    if-ltz v0, :cond_0

    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$PICTURE_MODE;->values()[Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$PICTURE_MODE;

    move-result-object v1

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 255
    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$PICTURE_MODE;->values()[Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$PICTURE_MODE;

    move-result-object v1

    aget-object v1, v1, v0

    return-object v1

    .line 257
    :cond_0
    sget-object v1, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$PICTURE_MODE;->STANDARD:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$PICTURE_MODE;

    return-object v1
.end method

.method public getSaturation()I
    .locals 2

    .line 229
    const/16 v0, 0x3f4

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getSaturationBlue()I
    .locals 2

    .line 673
    const/16 v0, 0x513

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getSaturationCyan()I
    .locals 2

    .line 683
    const/16 v0, 0x514

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getSaturationFlesh()I
    .locals 2

    .line 713
    const/16 v0, 0x517

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getSaturationGreen()I
    .locals 2

    .line 663
    const/16 v0, 0x512

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getSaturationMagenta()I
    .locals 2

    .line 703
    const/16 v0, 0x516

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getSaturationRed()I
    .locals 2

    .line 653
    const/16 v0, 0x511

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getSaturationYellow()I
    .locals 2

    .line 693
    const/16 v0, 0x515

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getSharpness()I
    .locals 2

    .line 219
    const/16 v0, 0x3f3

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getString(I)Ljava/lang/String;
    .locals 4
    .param p1, "key"    # I

    .line 171
    sget v0, Lcom/jmgo/vendor/middleware/utils/Log;->DEBUG:I

    const/4 v1, 0x4

    const-string v2, "JmGOPictureManager"

    if-lt v0, v1, :cond_0

    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getString("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") Caller:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 176
    :catch_0
    move-exception v0

    .line 177
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "remoteServiceGet:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " e:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/vendor/middleware/RetryManager;->retryRemoteServiceGetString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSuperFrame()I
    .locals 2

    .line 613
    const/16 v0, 0x508

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getVideoAisr()I
    .locals 2

    .line 583
    const/16 v0, 0x423

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getVideoColorSpace()I
    .locals 2

    .line 623
    const/16 v0, 0x429

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getWbBlueGain()I
    .locals 2

    .line 359
    const/16 v0, 0x3fc

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getWbBlueOffset()I
    .locals 2

    .line 389
    const/16 v0, 0x3ff

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getWbGreenGain()I
    .locals 2

    .line 349
    const/16 v0, 0x3fb

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getWbGreenOffset()I
    .locals 2

    .line 379
    const/16 v0, 0x3fe

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getWbRedGain()I
    .locals 2

    .line 339
    const/16 v0, 0x3fa

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getWbRedOffset()I
    .locals 2

    .line 369
    const/16 v0, 0x3fd

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getWhiteBalance11Blue()I
    .locals 2

    .line 833
    const/16 v0, 0x534

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getWhiteBalance11Enable()I
    .locals 2

    .line 793
    const/16 v0, 0x530

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getWhiteBalance11Gain()I
    .locals 2

    .line 803
    const/16 v0, 0x531

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getWhiteBalance11Green()I
    .locals 2

    .line 823
    const/16 v0, 0x533

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getWhiteBalance11Red()I
    .locals 2

    .line 813
    const/16 v0, 0x532

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public isDlcEnabled()Z
    .locals 2

    .line 444
    const/16 v0, 0x40d

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isEnableDynamicContrastEnhance()Z
    .locals 2

    .line 525
    const-string v0, "JmGOPictureManager"

    const-string v1, "isEnableDynamicContrastEnhance: NO IMPL."

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 526
    const/4 v0, 0x0

    return v0
.end method

.method public isHdrModeEnable()Z
    .locals 2

    .line 297
    const/16 v0, 0x410

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isHighRreshRateOutputTiming()Z
    .locals 2

    .line 592
    const/16 v0, 0x427

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceGet(II)I

    move-result v0

    .line 593
    .local v0, "res":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isReproductionRatioEnable()Z
    .locals 2

    .line 514
    const-string v0, "JmGOPictureManager"

    const-string v1, "isReproductionRatioEnable: NO IMPL."

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 515
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$binderDied$0$com-jmgo-middleware-tv-JmGOPictureManager()V
    .locals 5

    .line 1049
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->callbackMap:Ljava/util/Map;

    monitor-enter v0

    .line 1050
    :try_start_0
    iget-object v1, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->callbackMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1051
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;

    invoke-virtual {p0, v3, v4}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->registerCallbackToTvSettingsService(Ljava/lang/String;Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;)I

    .line 1052
    const-string v3, "JmGOPictureManager"

    const-string v4, "register callback again"

    invoke-static {v3, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1053
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;>;"
    goto :goto_0

    .line 1054
    :cond_0
    monitor-exit v0

    .line 1055
    return-void

    .line 1054
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public registerCallbackToTvSettingsService(Ljava/lang/String;Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;)I
    .locals 3
    .param p1, "cbName"    # Ljava/lang/String;
    .param p2, "cb"    # Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;

    .line 1035
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->callbackMap:Ljava/util/Map;

    monitor-enter v0

    .line 1036
    :try_start_0
    iget-object v1, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->callbackMap:Ljava/util/Map;

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1037
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1039
    :try_start_1
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->registerTvSettingCallback(Ljava/lang/String;Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return v0

    .line 1040
    :catch_0
    move-exception v0

    .line 1041
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "JmGOPictureManager"

    const-string v2, "register callback to hippo: Exception"

    invoke-static {v1, v2, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 1043
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0, p1, p2}, Lcom/jmgo/vendor/middleware/RetryManager;->retryRemoteServiceRegisterCallback(Ljava/lang/String;Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;)I

    move-result v0

    return v0

    .line 1037
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public resetColorRange()Z
    .locals 2

    .line 531
    const-string v0, "JmGOPictureManager"

    const-string v1, "resetColorRange: NO IMPL."

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 532
    const/4 v0, 0x0

    return v0
.end method

.method public resetCurrentPictureModeConfig(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 838
    const/16 v0, 0x503

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public resetUserMode()Z
    .locals 3

    .line 307
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/16 v2, 0x34

    invoke-direct {p0, v2, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public resetWbGainOffset()Z
    .locals 1

    .line 537
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->setWbRedGain(I)Z

    .line 538
    invoke-virtual {p0, v0}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->setWbBlueGain(I)Z

    .line 539
    invoke-virtual {p0, v0}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->setWbGreenGain(I)Z

    .line 540
    invoke-virtual {p0, v0}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->setWbRedOffset(I)Z

    .line 541
    invoke-virtual {p0, v0}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->setWbBlueOffset(I)Z

    .line 542
    invoke-virtual {p0, v0}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->setWbGreenOffset(I)Z

    .line 543
    const/4 v0, 0x1

    return v0
.end method

.method public setAIContrastMode(I)Z
    .locals 2
    .param p1, "contrastMode"    # I

    .line 1014
    const/16 v0, 0x581

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setArcType(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 409
    const/16 v0, 0x23

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setAutoHighRefreshRate(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 598
    const/16 v0, 0x40

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setAutoLowLatencyLevel(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 479
    const/16 v0, 0x541

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setAutoLowLatencyMode(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 469
    const/16 v0, 0x540

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setBriBlue(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 904
    const/16 v0, 0x54a

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setBriCyan(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 914
    const/16 v0, 0x54b

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setBriFlesh(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 944
    const/16 v0, 0x54e

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setBriGreen(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 894
    const/16 v0, 0x549

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setBriMagenta(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 934
    const/16 v0, 0x54d

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setBriRed(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 884
    const/16 v0, 0x548

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setBriYellow(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 924
    const/16 v0, 0x54c

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setBright(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 184
    const/16 v0, 0x8

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setColorBooster(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 853
    const/16 v0, 0x546

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setColorMatrix(I)V
    .locals 2
    .param p1, "val"    # I

    .line 588
    const/16 v0, 0x3d

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    .line 589
    return-void
.end method

.method public setColorRange(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 394
    const/16 v0, 0x18

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setColorTemp(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 234
    const/16 v0, 0xd

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setColorTempAuto(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 429
    const/16 v0, 0x29

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setColorTunerEnable(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 873
    const/16 v0, 0x3c

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setContrast(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 194
    const/16 v0, 0x9

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setDLCOnOff(Z)Z
    .locals 2
    .param p1, "enable"    # Z

    .line 439
    const/4 v0, -0x1

    const/16 v1, 0x25

    invoke-direct {p0, v1, p1, v0}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setDRC(I)V
    .locals 2
    .param p1, "val"    # I

    .line 419
    const/16 v0, 0x24

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    .line 420
    return-void
.end method

.method public setDarkEnhancement(I)Z
    .locals 2
    .param p1, "darkEnhancement"    # I

    .line 999
    const/16 v0, 0x580

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setDeContour(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 848
    const/16 v0, 0x504

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setDynamicContrast(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 568
    const/16 v0, 0x31

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setFaWbRGBGain(IIIII)Z
    .locals 9
    .param p1, "intputSrcType"    # I
    .param p2, "ColorTemp"    # I
    .param p3, "RGain"    # I
    .param p4, "GGain"    # I
    .param p5, "BGain"    # I

    .line 313
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvFactoryRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v1

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-interface/range {v1 .. v6}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;->setFaWbRGBGain(IIIII)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 315
    :catch_0
    move-exception v0

    .line 316
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setFaWbRGBGain Exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOPictureManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 318
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v3, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    move v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    move v8, p5

    invoke-virtual/range {v3 .. v8}, Lcom/jmgo/vendor/middleware/RetryManager;->retryTvFactoryRemoteService(IIIII)Z

    move-result v0

    return v0
.end method

.method public setGameAppLowLatencyLevel(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 499
    const/16 v0, 0x544

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setGameAppLowLatencyMode(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 489
    const/16 v0, 0x543

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setGameMode(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 459
    const/16 v0, 0x27

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setGameModeGamePicType(I)Z
    .locals 2
    .param p1, "gamePicType"    # I

    .line 979
    const/16 v0, 0x571

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setGameModeLowLatency(I)Z
    .locals 2
    .param p1, "lowLatency"    # I

    .line 969
    const/16 v0, 0x570

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setGammaValue(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 553
    const/16 v0, 0x30

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setHDMIRGBRange(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 863
    const/16 v0, 0x547

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setHdrMode(I)V
    .locals 2
    .param p1, "level"    # I

    .line 292
    const/16 v0, 0x11

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    .line 293
    return-void
.end method

.method public setHdrTmoLevel(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 638
    const/16 v0, 0x502

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setHue(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 204
    const/16 v0, 0xa

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setHueBlue(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 738
    const/16 v0, 0x523

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setHueCyan(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 748
    const/16 v0, 0x524

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setHueFlesh(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 778
    const/16 v0, 0x527

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setHueGreen(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 728
    const/16 v0, 0x522

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setHueMagenta(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 768
    const/16 v0, 0x526

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setHueRed(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 718
    const/16 v0, 0x521

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setHueYellow(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 758
    const/16 v0, 0x525

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setInt(III)Z
    .locals 2
    .param p1, "id"    # I
    .param p2, "args0"    # I
    .param p3, "args1"    # I

    .line 143
    sget v0, Lcom/jmgo/vendor/middleware/utils/Log;->DEBUG:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setInt("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") Caller:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JmGOPictureManager"

    invoke-static {v1, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setLocalContrast(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 628
    const/16 v0, 0x501

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setLuma(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 954
    const/16 v0, 0x560

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setMEMCLevel(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 262
    const/16 v0, 0xf

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setMpegNoiseReduction(I)Z
    .locals 2
    .param p1, "mnr"    # I

    .line 282
    const/16 v0, 0x10

    const/4 v1, 0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setNoiseReduction(I)Z
    .locals 2
    .param p1, "nr"    # I

    .line 272
    const/16 v0, 0x10

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setPCMode(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 449
    const/16 v0, 0x26

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setPictureMode(Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$PICTURE_MODE;)Z
    .locals 3
    .param p1, "standard"    # Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$PICTURE_MODE;

    .line 248
    invoke-virtual {p1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$PICTURE_MODE;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0xe

    invoke-direct {p0, v2, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setSaturation(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 224
    const/16 v0, 0xc

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setSaturationBlue(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 668
    const/16 v0, 0x513

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setSaturationCyan(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 678
    const/16 v0, 0x514

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setSaturationFlesh(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 708
    const/16 v0, 0x517

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setSaturationGreen(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 658
    const/16 v0, 0x512

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setSaturationMagenta(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 698
    const/16 v0, 0x516

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setSaturationRed(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 648
    const/16 v0, 0x511

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setSaturationYellow(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 688
    const/16 v0, 0x515

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setSharpness(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 214
    const/16 v0, 0xb

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setString(ILjava/lang/String;)I
    .locals 4
    .param p1, "key"    # I
    .param p2, "value"    # Ljava/lang/String;

    .line 158
    sget v0, Lcom/jmgo/vendor/middleware/utils/Log;->DEBUG:I

    const/4 v1, 0x4

    const-string v2, "JmGOPictureManager"

    if-lt v0, v1, :cond_0

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setString("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") Caller:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->setString(ILjava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 163
    :catch_0
    move-exception v0

    .line 164
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "remoteServiceSet:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " args0:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " e:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0, p1, p2}, Lcom/jmgo/vendor/middleware/RetryManager;->retryRemoteServiceSetString(ILjava/lang/String;)I

    move-result v0

    return v0
.end method

.method public setSuperFrame(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 608
    const/16 v0, 0x508

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setSurface(Landroid/view/Surface;)I
    .locals 3
    .param p1, "surface"    # Landroid/view/Surface;

    .line 1023
    sget v0, Lcom/jmgo/vendor/middleware/utils/Log;->DEBUG:I

    const/4 v1, 0x4

    const-string v2, "JmGOPictureManager"

    if-lt v0, v1, :cond_0

    .line 1024
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSurface: surface="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Caller:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1027
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->setSurface(Landroid/view/Surface;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 1028
    :catch_0
    move-exception v0

    .line 1029
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "setSurface: Exception"

    invoke-static {v2, v1, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 1031
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/vendor/middleware/RetryManager;->retryRemoteServiceSetSurface(Landroid/view/Surface;)I

    move-result v0

    return v0
.end method

.method public setVideoAisr(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 578
    const/16 v0, 0x3b

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setVideoColorSpace(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 618
    const/16 v0, 0x41

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setWbBlueGain(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 354
    const/16 v0, 0x14

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setWbBlueOffset(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 384
    const/16 v0, 0x17

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setWbGreenGain(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 344
    const/16 v0, 0x13

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setWbGreenOffset(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 374
    const/16 v0, 0x16

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setWbRedGain(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 334
    const/16 v0, 0x12

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setWbRedOffset(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 364
    const/16 v0, 0x15

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setWhiteBalance11Blue(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 828
    const/16 v0, 0x534

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setWhiteBalance11Enable(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 788
    const/16 v0, 0x530

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setWhiteBalance11Gain(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 798
    const/16 v0, 0x531

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setWhiteBalance11Green(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 818
    const/16 v0, 0x533

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setWhiteBalance11Red(I)Z
    .locals 2
    .param p1, "val"    # I

    .line 808
    const/16 v0, 0x532

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public showGameAppMenu(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 989
    const/16 v0, 0x573

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public syncColorTemp()V
    .locals 1

    .line 244
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->getColorTemp()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->setColorTemp(I)Z

    .line 245
    return-void
.end method
