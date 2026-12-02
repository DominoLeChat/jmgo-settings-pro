.class public Lcom/jmgo/systemlibrary/tv/SafePictureManagerImpl;
.super Ljava/lang/Object;
.source "SafePictureManagerImpl.java"

# interfaces
.implements Lcom/jmgo/systemlibrary/tv/IPictureManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public enableDynamicContrastEnhance(Z)V
    .locals 0

    return-void
.end method

.method public enableReproductionRatio(Z)V
    .locals 0

    return-void
.end method

.method public getAIContrastMode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getArcType()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAutoHighRefreshRate()I
    .locals 2

    const/16 v0, 0x428

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    if-ltz v0, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getAutoLowLatencyLevel()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAutoLowLatencyMode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getBright()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getColorRange()I
    .locals 2

    const/16 v0, 0x400

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    return v0
.end method

.method public getColorTemp()Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;
    .locals 1

    sget-object v0, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;->NATURE:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;

    return-object v0
.end method

.method public getColorTempAuto()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getContrast()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getDRC()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getDarkEnhancement()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getDeContour()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getDynamicContrast()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getGameAppLowLatencyLevel()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getGameAppLowLatencyMode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getGameMode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getGameModeGamePicType()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getGameModeLowLatency()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getGammaValue()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getHdrStatus()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getHdrTmoLevel()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getHue()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getHueBlue()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getHueCyan()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getHueFlesh()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getHueGreen()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getHueMagenta()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getHueRed()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getHueYellow()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getInt(II)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getLocalContrast()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getMEMCLevel()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getMpegNoiseReduction()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getNoiseReduction()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getPCMode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getPictureMode()Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;
    .locals 1

    sget-object v0, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;->STANDARD:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    return-object v0
.end method

.method public getSaturation()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getSaturationBlue()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getSaturationCyan()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getSaturationFlesh()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getSaturationGreen()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getSaturationMagenta()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getSaturationRed()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getSaturationYellow()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getSharpness()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getString(I)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public getVideoAisr()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getWbBlueGain()I
    .locals 2

    const/16 v0, 0x3fc

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    return v0
.end method

.method public getWbBlueOffset()I
    .locals 2

    const/16 v0, 0x3ff

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    return v0
.end method

.method public getWbGreenGain()I
    .locals 2

    const/16 v0, 0x3fb

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    return v0
.end method

.method public getWbGreenOffset()I
    .locals 2

    const/16 v0, 0x3fe

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    return v0
.end method

.method public getWbRedGain()I
    .locals 2

    const/16 v0, 0x3fa

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    return v0
.end method

.method public getWbRedOffset()I
    .locals 2

    const/16 v0, 0x3fd

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    return v0
.end method

.method public getWhiteBalance11Blue()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getWhiteBalance11Enable()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getWhiteBalance11Gain()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getWhiteBalance11Green()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getWhiteBalance11Red()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isDlcEnabled()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isEnableDynamicContrastEnhance()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isHdrModeEnable()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isHighRreshRateOutputTiming()Z
    .locals 2

    const/16 v0, 0x427

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v1, 0x0

    return v1
.end method

.method public isReproductionRatioEnable()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public resetColorRange()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public resetCurrentPictureModeConfig(I)Z
    .locals 2

    const/16 v0, 0x503

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public resetUserMode()Z
    .locals 3

    const/16 v0, 0x34

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public resetWbGainOffset()Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jmgo/systemlibrary/tv/SafePictureManagerImpl;->setWbRedGain(I)Z

    invoke-virtual {p0, v0}, Lcom/jmgo/systemlibrary/tv/SafePictureManagerImpl;->setWbBlueGain(I)Z

    invoke-virtual {p0, v0}, Lcom/jmgo/systemlibrary/tv/SafePictureManagerImpl;->setWbGreenGain(I)Z

    invoke-virtual {p0, v0}, Lcom/jmgo/systemlibrary/tv/SafePictureManagerImpl;->setWbRedOffset(I)Z

    invoke-virtual {p0, v0}, Lcom/jmgo/systemlibrary/tv/SafePictureManagerImpl;->setWbBlueOffset(I)Z

    invoke-virtual {p0, v0}, Lcom/jmgo/systemlibrary/tv/SafePictureManagerImpl;->setWbGreenOffset(I)Z

    const/4 v0, 0x1

    return v0
.end method

.method public setAIContrastMode(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setArcType(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setAutoHighRefreshRate(I)Z
    .locals 2

    const/16 v0, 0x40

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public setAutoLowLatencyLevel(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setAutoLowLatencyMode(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setBright(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setColorMatrix(I)V
    .locals 0

    return-void
.end method

.method public setColorRange(I)Z
    .locals 2

    const/16 v0, 0x18

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public setColorTemp(Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setColorTempAuto(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setContrast(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setDLCOnOff(Z)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setDRC(I)V
    .locals 0

    return-void
.end method

.method public setDarkEnhancement(I)V
    .locals 0

    return-void
.end method

.method public setDeContour(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setDynamicContrast(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setGameAppLowLatencyLevel(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setGameAppLowLatencyMode(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setGameMode(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setGameModeGamePicType(I)V
    .locals 0

    return-void
.end method

.method public setGameModeLowLatency(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setGammaValue(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setHdrMode(I)V
    .locals 0

    return-void
.end method

.method public setHdrTmoLevel(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setHue(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setHueBlue(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setHueCyan(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setHueFlesh(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setHueGreen(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setHueMagenta(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setHueRed(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setHueYellow(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setInt(III)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setLocalContrast(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setMEMCLevel(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setMpegNoiseReduction(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setNoiseReduction(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setPCMode(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setPictureMode(Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setSaturation(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setSaturationBlue(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setSaturationCyan(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setSaturationFlesh(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setSaturationGreen(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setSaturationMagenta(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setSaturationRed(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setSaturationYellow(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setSharpness(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setString(ILjava/lang/String;)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setVideoAisr(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setWbBlueGain(I)Z
    .locals 2

    const/16 v0, 0x14

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public setWbBlueOffset(I)Z
    .locals 2

    const/16 v0, 0x17

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public setWbGreenGain(I)Z
    .locals 2

    const/16 v0, 0x13

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public setWbGreenOffset(I)Z
    .locals 2

    const/16 v0, 0x16

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public setWbRedGain(I)Z
    .locals 2

    const/16 v0, 0x12

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public setWbRedOffset(I)Z
    .locals 2

    const/16 v0, 0x15

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public setWhiteBalance11Blue(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setWhiteBalance11Enable(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setWhiteBalance11Gain(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setWhiteBalance11Green(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setWhiteBalance11Red(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public showGameAppMenu(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
