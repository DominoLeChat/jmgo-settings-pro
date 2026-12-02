.class public Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;
.super Ljava/lang/Object;
.source "JmGOTVManager.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/tv/IJmGOTV;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;,
        Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;
    }
.end annotation


# static fields
.field public static final ACTION_SWITCH_TO_TV:Ljava/lang/String; = "com.jmgo.tv.switch2tv"

.field public static final DISPLAY_SIZE:Ljava/lang/String; = "dlpDisplaySize"

.field public static final DISPLAY_SIZE_DEFAULT_VAL:Ljava/lang/String; = "1920 1080"

.field public static final DLP_ENABLE3D:Ljava/lang/String; = "sys.jmgo.enable3d"

.field public static final DLP_LOOK3D_BEFORE:Ljava/lang/String; = "sys.jmgo.look3dbefore"

.field public static final DLP_MODE3D:Ljava/lang/String; = "sys.jmgo.mode3d"

.field public static final HDMI_DD:I = 0x1

.field public static final HDMI_DDP:I = 0x2

.field public static final HDMI_DTS:I = 0x3

.field public static final HDMI_PCM:I = 0x0

.field public static IMAGESCALE:Ljava/lang/String; = null

.field public static IMAGESCALE_DEFAULT_VAL:Ljava/lang/String; = null

.field public static final LIVE_SETTING_SELECT_SOURCE:Ljava/lang/String; = "com.mediatek.select.source"

.field public static final LIVE_SETTING_SELECT_SOURCE_NAME:Ljava/lang/String; = "com.mediatek.select.sourcename"

.field public static final MANUFACTURER:Ljava/lang/String; = "Mstar"

.field private static final SWITCH_SOURCE_LOCKED_PROP:Ljava/lang/String; = "sys.jmgo.switchsource.locked"

.field private static final TAG:Ljava/lang/String; = "JmGOTVManager"

.field public static final TRAPEZOID:Ljava/lang/String; = "trapezoid"

.field public static final TRAPEZOID_DEFAULT:Ljava/lang/String; = "0-0-1920-0-0-1080-1920-1080-"

.field public static final TV_PACKAGE_NAME:Ljava/lang/String; = "com.mediatek.wwtv.tvcenter"

.field static mInstance:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;


# instance fields
.field private mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-string v0, "dlpImageScale"

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->IMAGESCALE:Ljava/lang/String;

    .line 26
    const-string v0, "100"

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->IMAGESCALE_DEFAULT_VAL:Ljava/lang/String;

    .line 38
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mInstance:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    return-void
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    const-class v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;

    monitor-enter v0

    .line 60
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mInstance:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;

    if-nez v1, :cond_0

    .line 61
    new-instance v1, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mInstance:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;

    .line 62
    invoke-static {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/RetryManager;

    move-result-object v2

    iput-object v2, v1, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    .line 64
    :cond_0
    sget-object v1, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mInstance:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 59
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

    .line 82
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->get(II)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 84
    :catch_0
    move-exception v0

    .line 85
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

    const-string v2, "JmGOTVManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0, p1, p2}, Lcom/jmgo/vendor/middleware/RetryManager;->retryRemoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method private remoteServiceSet(III)Z
    .locals 3
    .param p1, "id"    # I
    .param p2, "args0"    # I
    .param p3, "args1"    # I

    .line 72
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->set(III)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 74
    :catch_0
    move-exception v0

    .line 75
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

    const-string v2, "JmGOTVManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/jmgo/vendor/middleware/RetryManager;->retryRemoteServiceSet(III)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public IsTrapezoidStart()Z
    .locals 2

    .line 341
    const-string v0, "JmGOTVManager"

    const-string v1, "IsTrapezoidStart: NO IMPL."

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    const/4 v0, 0x0

    return v0
.end method

.method public enableHdmiAuto(Z)V
    .locals 3
    .param p1, "enable"    # Z

    .line 359
    nop

    .line 360
    nop

    .line 359
    const/16 v0, 0x33

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceSet(III)Z

    move-result v0

    .line 361
    .local v0, "ret":Z
    if-nez v0, :cond_0

    .line 362
    const-string v1, "JmGOTVManager"

    const-string v2, "enableHdmiAuto fail."

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 364
    :cond_0
    return-void
.end method

.method public enableHdmiAuto(ZI)V
    .locals 3
    .param p1, "enable"    # Z
    .param p2, "source"    # I

    .line 368
    nop

    .line 369
    nop

    .line 368
    const/16 v0, 0x33

    invoke-direct {p0, v0, p1, p2}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceSet(III)Z

    move-result v0

    .line 370
    .local v0, "ret":Z
    if-nez v0, :cond_0

    .line 371
    const-string v1, "JmGOTVManager"

    const-string v2, "enableHdmiAuto1 fail."

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 373
    :cond_0
    return-void
.end method

.method public get3DLRSwitch()I
    .locals 2

    .line 143
    const/16 v0, 0x3ed

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public get3DMode()Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;
    .locals 2

    .line 115
    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;->values()[Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    move-result-object v0

    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->get3DModeInt()I

    move-result v1

    aget-object v0, v0, v1

    return-object v0
.end method

.method public get3DModeInt()I
    .locals 2

    .line 123
    const/16 v0, 0x3e9

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public get3DTo2DMode()I
    .locals 2

    .line 133
    const/16 v0, 0x3ec

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getAllmMode()I
    .locals 3

    .line 164
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->getAllmMode()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 165
    :catch_0
    move-exception v0

    .line 166
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAllmMode: e:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOTVManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    .end local v0    # "e":Landroid/os/RemoteException;
    const/4 v0, 0x0

    return v0
.end method

.method public getAudioDecodeType()I
    .locals 3

    .line 287
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->getAudioDecodeType()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 289
    :catch_0
    move-exception v0

    .line 290
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAudioDecodeType Exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOTVManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->retryGetAudioDecodeType()I

    move-result v0

    return v0
.end method

.method public getAvCondMmpMode()I
    .locals 3

    .line 310
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->getAvCondMmpMode()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 312
    :catch_0
    move-exception v0

    .line 313
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAvCondMmpMode Exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOTVManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 315
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->retryGetAvCondMmpMode()I

    move-result v0

    return v0
.end method

.method public getDolbyAtmosType()I
    .locals 3

    .line 276
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->getDolbyAtmosType()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 278
    :catch_0
    move-exception v0

    .line 279
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getDolbyAtmosType Exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOTVManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 281
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->retryGetDolbyAtmosType()I

    move-result v0

    return v0
.end method

.method public getEDIDType()I
    .locals 2

    .line 203
    const/16 v0, 0x3ee

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getHdmiArcOnoff()I
    .locals 2

    .line 243
    const/16 v0, 0x40a

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getHdmiAudioMode()I
    .locals 1

    .line 456
    const/4 v0, -0x1

    return v0
.end method

.method public getHdmiAutoDeviceOff()I
    .locals 2

    .line 223
    const/16 v0, 0x42e

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getHdmiAutoWakeup()I
    .locals 2

    .line 233
    const/16 v0, 0x42f

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getHdmiCecOnoff()I
    .locals 2

    .line 213
    const/16 v0, 0x3ef

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getInputSource()Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;
    .locals 2

    .line 95
    const/16 v0, 0x3ea

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    .line 96
    .local v0, "source":I
    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->values()[Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    move-result-object v1

    aget-object v1, v1, v0

    return-object v1
.end method

.method public getInputState(Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;)I
    .locals 2
    .param p1, "source"    # Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    .line 435
    const/16 v0, 0x415

    invoke-virtual {p1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->ordinal()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getIptsFrameRate()I
    .locals 3

    .line 479
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->getIptsFrameRate()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 481
    :catch_0
    move-exception v0

    .line 482
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getIptsFrameRate Exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOTVManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 484
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->retryGetIptsFrameRate()I

    move-result v0

    return v0
.end method

.method public getIptsInterlace()Z
    .locals 3

    .line 490
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->getIptsInterlace()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 492
    :catch_0
    move-exception v0

    .line 493
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getIptsInterlace Exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOTVManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 495
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->retryGetIptsInterlace()Z

    move-result v0

    return v0
.end method

.method public getIptsRslt()Ljava/lang/String;
    .locals 3

    .line 254
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->getIptsRslt()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 256
    :catch_0
    move-exception v0

    .line 257
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getIptsRslt Exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOTVManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->retryGetIptsRslt()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPowerOffTime()I
    .locals 1

    .line 425
    const/4 v0, 0x0

    return v0
.end method

.method public getSelfAdaptiveDetectMode()I
    .locals 1

    .line 410
    const/4 v0, 0x0

    return v0
.end method

.method public getStartLiveTvIntent(Ljava/lang/String;Landroid/content/Intent;)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 336
    const-string v0, "JmGOTVManager"

    const-string v1, "getStartLiveTvIntent: NO IMPL."

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    return-void
.end method

.method public getSystemBootSource()Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;
    .locals 2

    .line 104
    const-string v0, "persist.sys.boot.source"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 105
    .local v0, "source":I
    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->values()[Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    move-result-object v1

    aget-object v1, v1, v0

    return-object v1
.end method

.method public getSystemStartUpInputSource()I
    .locals 2

    .line 248
    const-string v0, "persist.sys.startup.inputsource"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getThreeDVideoAutoStartMode()I
    .locals 1

    .line 400
    const/4 v0, 0x0

    return v0
.end method

.method public getVrrFreq()I
    .locals 2

    .line 193
    const/16 v0, 0x555

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getVrrMode()I
    .locals 3

    .line 184
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->getVrrMode()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 185
    :catch_0
    move-exception v0

    .line 186
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getVrrMode: e:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOTVManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    .end local v0    # "e":Landroid/os/RemoteException;
    const/4 v0, 0x0

    return v0
.end method

.method public getWakeUpSource()I
    .locals 2

    .line 473
    const/16 v0, 0x41a

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public isDisplayADAtmos()Z
    .locals 3

    .line 265
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->isDisplayADAtmos()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 267
    :catch_0
    move-exception v0

    .line 268
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isDisplayADAtmos Exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOTVManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->retryIsDisplayADAtmos()Z

    move-result v0

    return v0
.end method

.method public isEnableHdmiAuto()Z
    .locals 2

    .line 377
    const/16 v0, 0x41b

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    .line 378
    .local v0, "value":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isEnableHdmiAuto(I)Z
    .locals 2
    .param p1, "source"    # I

    .line 383
    const/16 v0, 0x41b

    invoke-direct {p0, v0, p1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    .line 384
    .local v0, "value":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isFramePackingFormat()I
    .locals 2

    .line 148
    const/16 v0, 0x550

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public isGameDeviceInputSource(I)I
    .locals 1
    .param p1, "source"    # I

    .line 518
    const/16 v0, 0x505

    invoke-direct {p0, v0, p1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public isSignalLocked()Z
    .locals 3

    .line 441
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->isSignalLocked()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 443
    :catch_0
    move-exception v0

    .line 444
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isSignalLocked Exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOTVManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 446
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->retryIsSignalLocked()Z

    move-result v0

    return v0
.end method

.method public muteTVAudioInternal()V
    .locals 1

    .line 501
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->muteTVAudioInternal()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 504
    goto :goto_0

    .line 502
    :catch_0
    move-exception v0

    .line 503
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 505
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public resetHdmiArcOnoff()Z
    .locals 2

    .line 353
    const-string v0, "JmGOTVManager"

    const-string v1, "resetHdmiArcOnoff: NO IMPL."

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 354
    const/4 v0, 0x0

    return v0
.end method

.method public resetHdmiCecOnoff()Z
    .locals 2

    .line 347
    const-string v0, "JmGOTVManager"

    const-string v1, "resetHdmiCecOnoff: NO IMPL."

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 348
    const/4 v0, 0x0

    return v0
.end method

.method public restoreToDefault()I
    .locals 1

    .line 430
    const/4 v0, 0x0

    return v0
.end method

.method public set3DLRSwitch(I)Z
    .locals 2
    .param p1, "mode"    # I

    .line 138
    const/4 v0, 0x5

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public set3DMode(Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;)Z
    .locals 2
    .param p1, "type"    # Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    .line 110
    invoke-virtual {p1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;->ordinal()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->set3DModeInt(IZ)Z

    move-result v0

    return v0
.end method

.method public set3DModeInt(IZ)Z
    .locals 1
    .param p1, "mode"    # I
    .param p2, "isCallTv"    # Z

    .line 119
    const/4 v0, 0x1

    invoke-direct {p0, v0, p1, p2}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public set3DTo2DMode(I)Z
    .locals 2
    .param p1, "mode"    # I

    .line 128
    const/4 v0, 0x4

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setAllmMode(I)I
    .locals 3
    .param p1, "enable"    # I

    .line 154
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->setAllmMode(I)I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 155
    :catch_0
    move-exception v0

    .line 156
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setAllmMode: e:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOTVManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    .end local v0    # "e":Landroid/os/RemoteException;
    const/4 v0, -0x1

    return v0
.end method

.method public setAvCondMmpMode(I)V
    .locals 3
    .param p1, "mode"    # I

    .line 298
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->setAvCondMmpMode(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 299
    return-void

    .line 301
    :catch_0
    move-exception v0

    .line 302
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setAvCondMmpMode Exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOTVManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/vendor/middleware/RetryManager;->retrySetAvCondMmpMode(I)V

    .line 305
    return-void
.end method

.method public setDlp3DMode(Z)V
    .locals 0
    .param p1, "enable"    # Z

    .line 416
    return-void
.end method

.method public setEDIDType(I)V
    .locals 2
    .param p1, "type"    # I

    .line 198
    const/4 v0, 0x6

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceSet(III)Z

    .line 199
    return-void
.end method

.method public setExecAutoPc()Z
    .locals 2

    .line 467
    const-string v0, "JmGOTVManager"

    const-string v1, "setExecAutoPc: NO IMPL."

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    const/4 v0, 0x0

    return v0
.end method

.method public setHdmiArcOnoff(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 238
    const/16 v0, 0x22

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setHdmiAudioMode(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 460
    const-string v0, "JmGOTVManager"

    const-string v1, "setHdmiAudioMode: NO IMPL."

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 461
    const/4 v0, 0x0

    return v0
.end method

.method public setHdmiAutoDeviceOff(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 218
    const/16 v0, 0x46

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setHdmiAutoWakeup(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 228
    const/16 v0, 0x47

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setHdmiCecOnoff(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 208
    const/4 v0, 0x7

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setInputSource(Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;)Z
    .locals 3
    .param p1, "source"    # Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    .line 91
    invoke-virtual {p1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->ordinal()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x2

    invoke-direct {p0, v2, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setPowerOffTime(I)I
    .locals 1
    .param p1, "minute"    # I

    .line 420
    const/4 v0, 0x0

    return v0
.end method

.method public setSelfAdaptiveDetectMode(I)Z
    .locals 1
    .param p1, "mode"    # I

    .line 405
    const/4 v0, 0x0

    return v0
.end method

.method public setSystemBootSource(Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;)V
    .locals 2
    .param p1, "source"    # Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    .line 100
    invoke-virtual {p1}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->ordinal()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "persist.sys.boot.source"

    invoke-static {v1, v0}, Lcom/jmgo/vendor/middleware/utils/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    return-void
.end method

.method public setSystemStartUpInputSource(I)I
    .locals 2
    .param p1, "source"    # I

    .line 389
    const-string v0, "JmGOTVManager"

    const-string v1, "setSystemStartUpInputSource: NO IMPL."

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 390
    const/4 v0, 0x0

    return v0
.end method

.method public setThreeDVideoAutoStartMode(I)Z
    .locals 1
    .param p1, "mode"    # I

    .line 395
    const/4 v0, 0x0

    return v0
.end method

.method public setTvosCommonCommand(Ljava/lang/String;)V
    .locals 2
    .param p1, "command"    # Ljava/lang/String;

    .line 325
    const-string v0, "JmGOTVManager"

    const-string v1, "setTvosCommonCommand: NO IMPL."

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 326
    return-void
.end method

.method public setVrrMode(I)I
    .locals 3
    .param p1, "enable"    # I

    .line 174
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->setVrrMode(I)I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 175
    :catch_0
    move-exception v0

    .line 176
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setVrrMode: e:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOTVManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    .end local v0    # "e":Landroid/os/RemoteException;
    const/4 v0, -0x1

    return v0
.end method

.method public startLiveTV(Ljava/lang/String;)Z
    .locals 2
    .param p1, "name"    # Ljava/lang/String;

    .line 330
    const-string v0, "JmGOTVManager"

    const-string v1, "startLiveTV: NO IMPL."

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    const/4 v0, 0x0

    return v0
.end method

.method public unmuteTVAudioInternal()V
    .locals 1

    .line 510
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvInputSrcRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v0

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;->unmuteTVAudioInternal()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 513
    goto :goto_0

    .line 511
    :catch_0
    move-exception v0

    .line 512
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 514
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method
