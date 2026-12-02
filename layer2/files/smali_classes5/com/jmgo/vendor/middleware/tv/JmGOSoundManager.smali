.class public Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;
.super Ljava/lang/Object;
.source "JmGOSoundManager.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/tv/IJmGOSound;


# static fields
.field public static final AUDIO_SPEAKER_OFF:I = 0x0

.field public static final AUDIO_SPEAKER_ON:I = 0x1

.field public static final SPDIF_TYPE_BYPASS:I = 0x3

.field public static final SPDIF_TYPE_DOLBY_DIGITAL:I = 0x6

.field public static final SPDIF_TYPE_DOLBY_DIGITAL_PLUS:I = 0x5

.field public static final SPDIF_TYPE_NONPCM:I = 0x2

.field public static final SPDIF_TYPE_OFF:I = 0x1

.field public static final SPDIF_TYPE_PCM:I = 0x0

.field public static final SPDIF_TYPE_TRANSCODE:I = 0x4

.field private static final TAG:Ljava/lang/String; = "JmGOSoundManager"

.field static mInstance:Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;


# instance fields
.field private mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->mInstance:Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    return-void
.end method

.method public static getInstance()Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;
    .locals 1

    .line 20
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    const-class v0, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;

    monitor-enter v0

    .line 24
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->mInstance:Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;

    if-nez v1, :cond_0

    .line 25
    new-instance v1, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->mInstance:Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;

    .line 26
    invoke-static {p0}, Lcom/jmgo/vendor/middleware/RetryManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/RetryManager;

    move-result-object v2

    iput-object v2, v1, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    .line 28
    :cond_0
    sget-object v1, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->mInstance:Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 23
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

    .line 43
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->get(II)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 45
    :catch_0
    move-exception v0

    .line 46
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

    const-string v2, "JmGOSoundManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0, p1, p2}, Lcom/jmgo/vendor/middleware/RetryManager;->retryRemoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method private remoteServiceSet(III)Z
    .locals 3
    .param p1, "id"    # I
    .param p2, "args0"    # I
    .param p3, "args1"    # I

    .line 33
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->tvRemoteService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;->set(III)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 35
    :catch_0
    move-exception v0

    .line 36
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

    const-string v2, "JmGOSoundManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/jmgo/vendor/middleware/RetryManager;->retryRemoteServiceSet(III)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public disableAudioMute(I)I
    .locals 1
    .param p1, "muteType"    # I

    .line 293
    const/4 v0, 0x0

    return v0
.end method

.method public enableAudioMute(I)I
    .locals 1
    .param p1, "muteType"    # I

    .line 288
    const/4 v0, 0x0

    return v0
.end method

.method public enableAudioMuteUserSpeaker(Z)I
    .locals 1
    .param p1, "enable"    # Z

    .line 283
    const/4 v0, 0x0

    return v0
.end method

.method public getAudioOutputDevice()I
    .locals 3

    .line 178
    const/16 v0, 0x41d

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    .line 179
    .local v0, "device":I
    sget v1, Lcom/jmgo/vendor/middleware/utils/Log;->DEBUG:I

    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    .line 180
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAudioOutputDevice:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Caller:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOSoundManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    :cond_0
    return v0
.end method

.method public getAudioSoundMode()I
    .locals 2

    .line 98
    const/16 v0, 0x403

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getAudioSurroundMode()I
    .locals 2

    .line 269
    const/16 v0, 0x408

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getAvcMode()Z
    .locals 2

    .line 259
    const/16 v0, 0x407

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public getBass()I
    .locals 2

    .line 58
    const/16 v0, 0x401

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getDrc_Dts()I
    .locals 2

    .line 78
    const/16 v0, 0x412

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getEqBand10k()I
    .locals 2

    .line 249
    const/16 v0, 0x406

    const/16 v1, 0x2710

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getEqBand120()I
    .locals 2

    .line 209
    const/16 v0, 0x406

    const/16 v1, 0x78

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getEqBand1500()I
    .locals 2

    .line 229
    const/16 v0, 0x406

    const/16 v1, 0x5dc

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getEqBand500()I
    .locals 2

    .line 219
    const/16 v0, 0x406

    const/16 v1, 0x1f4

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getEqBand5k()I
    .locals 2

    .line 239
    const/16 v0, 0x406

    const/16 v1, 0x1388

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getId(I)I
    .locals 3
    .param p1, "key"    # I

    .line 195
    const/4 v0, -0x1

    invoke-direct {p0, p1, v0}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    .line 196
    .local v0, "value":I
    sget v1, Lcom/jmgo/vendor/middleware/utils/Log;->DEBUG:I

    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    .line 197
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-->"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Caller:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOSoundManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    :cond_0
    return v0
.end method

.method public getSoundBalance()I
    .locals 2

    .line 108
    const/16 v0, 0x404

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getSpdifDelay()I
    .locals 2

    .line 88
    const/16 v0, 0x413

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public getSpdifOutMode()I
    .locals 3

    .line 155
    const/16 v0, 0x405

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    .line 156
    .local v0, "mode":I
    sget v1, Lcom/jmgo/vendor/middleware/utils/Log;->DEBUG:I

    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    .line 157
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSpdifOutMode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Caller:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOSoundManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    :cond_0
    return v0
.end method

.method public getTreble()I
    .locals 2

    .line 68
    const/16 v0, 0x402

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceGet(II)I

    move-result v0

    return v0
.end method

.method public resetAudioSurroundMode()Z
    .locals 1

    .line 328
    const/4 v0, 0x0

    return v0
.end method

.method public resetAvcMode()Z
    .locals 1

    .line 323
    const/4 v0, 0x0

    return v0
.end method

.method public resetEqBand10k()Z
    .locals 1

    .line 318
    const/4 v0, 0x0

    return v0
.end method

.method public resetEqBand120()Z
    .locals 1

    .line 298
    const/4 v0, 0x0

    return v0
.end method

.method public resetEqBand1500()Z
    .locals 1

    .line 308
    const/4 v0, 0x0

    return v0
.end method

.method public resetEqBand500()Z
    .locals 1

    .line 303
    const/4 v0, 0x0

    return v0
.end method

.method public resetEqBand5k()Z
    .locals 1

    .line 313
    const/4 v0, 0x0

    return v0
.end method

.method public resetSoundBalance()Z
    .locals 1

    .line 278
    const/4 v0, 0x0

    return v0
.end method

.method public setAudioOutputDevice(I)Z
    .locals 2
    .param p1, "device"    # I

    .line 170
    sget v0, Lcom/jmgo/vendor/middleware/utils/Log;->DEBUG:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setAudioOutputDevice:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    const-string v1, "JmGOSoundManager"

    invoke-static {v1, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    :cond_0
    const/16 v0, 0x38

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setAudioSoundMode(I)Z
    .locals 2
    .param p1, "mode"    # I

    .line 93
    const/16 v0, 0x1b

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setAudioSurroundMode(I)Z
    .locals 2
    .param p1, "surroundMode"    # I

    .line 264
    const/16 v0, 0x20

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setAvcMode(Z)Z
    .locals 2
    .param p1, "isAvcEnable"    # Z

    .line 254
    const/4 v0, -0x1

    const/16 v1, 0x1f

    invoke-direct {p0, v1, p1, v0}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setBass(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 53
    const/16 v0, 0x19

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setDrc_Dts(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 73
    const/16 v0, 0x2a

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setEqBand10k(I)Z
    .locals 2
    .param p1, "eqValue"    # I

    .line 244
    const/16 v0, 0x1e

    const/16 v1, 0x2710

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setEqBand120(I)Z
    .locals 2
    .param p1, "eqValue"    # I

    .line 204
    const/16 v0, 0x1e

    const/16 v1, 0x78

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setEqBand1500(I)Z
    .locals 2
    .param p1, "eqValue"    # I

    .line 224
    const/16 v0, 0x1e

    const/16 v1, 0x5dc

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setEqBand500(I)Z
    .locals 2
    .param p1, "eqValue"    # I

    .line 214
    const/16 v0, 0x1e

    const/16 v1, 0x1f4

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setEqBand5k(I)Z
    .locals 2
    .param p1, "eqValue"    # I

    .line 234
    const/16 v0, 0x1e

    const/16 v1, 0x1388

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setId(II)Z
    .locals 2
    .param p1, "key"    # I
    .param p2, "value"    # I

    .line 187
    sget v0, Lcom/jmgo/vendor/middleware/utils/Log;->DEBUG:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    const-string v1, "JmGOSoundManager"

    invoke-static {v1, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    :cond_0
    const/4 v0, -0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setSoundBalance(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 103
    const/16 v0, 0x1c

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setSpdifDelay(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 83
    const/16 v0, 0x2b

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setSpdifOutMode(I)Z
    .locals 2
    .param p1, "mode"    # I

    .line 147
    sget v0, Lcom/jmgo/vendor/middleware/utils/Log;->DEBUG:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSpdifOutMode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    const-string v1, "JmGOSoundManager"

    invoke-static {v1, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    :cond_0
    const/16 v0, 0x1d

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method

.method public setTreble(I)Z
    .locals 2
    .param p1, "value"    # I

    .line 63
    const/16 v0, 0x1a

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/jmgo/vendor/middleware/tv/JmGOSoundManager;->remoteServiceSet(III)Z

    move-result v0

    return v0
.end method
