.class public Lcom/jmgo/systemlibrary/tv/SafeTVManagerImpl;
.super Ljava/lang/Object;
.source "SafeTVManagerImpl.java"

# interfaces
.implements Lcom/jmgo/systemlibrary/tv/ITVManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public enableHdmiAuto(Z)V
    .locals 2

    const/16 v0, 0x33

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    return-void
.end method

.method public enableHdmiAuto(ZI)V
    .locals 1

    const/16 v0, 0x33

    invoke-static {v0, p1, p2}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    return-void
.end method

.method public get3DLRSwitch()I
    .locals 2

    const/16 v0, 0x3ed

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    return v0
.end method

.method public get3DMode()Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_ENUM_3D_MODE;
    .locals 3

    const/16 v0, 0x3e9

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    if-ltz v0, :cond_0

    invoke-static {}, Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_ENUM_3D_MODE;->values()[Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_ENUM_3D_MODE;

    move-result-object v1

    array-length v2, v1

    if-ge v0, v2, :cond_0

    aget-object v0, v1, v0

    return-object v0

    :cond_0
    sget-object v0, Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_ENUM_3D_MODE;->NONE:Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_ENUM_3D_MODE;

    return-object v0
.end method

.method public get3DTo2DMode()I
    .locals 2

    const/16 v0, 0x3ec

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    return v0
.end method

.method public getAllmMode()I
    .locals 1

    invoke-static {}, Lcom/jmgo/setting/recovery/OemInputSourceBinderClient;->getAllmMode()I

    move-result v0

    if-ltz v0, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getEDIDType()I
    .locals 2

    const/16 v0, 0x3ee

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    return v0
.end method

.method public getHdmiArcOnoff()I
    .locals 2

    const/16 v0, 0x40a

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    return v0
.end method

.method public getHdmiAutoDeviceOff()I
    .locals 2

    const/16 v0, 0x42e

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    return v0
.end method

.method public getHdmiAutoWakeup()I
    .locals 2

    const/16 v0, 0x42f

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    return v0
.end method

.method public getHdmiCecOnoff()I
    .locals 2

    const/16 v0, 0x3ef

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    return v0
.end method

.method public getInputSource()Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;
    .locals 3

    const/16 v0, 0x3ea

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v1, 0x7

    if-gt v0, v1, :cond_0

    invoke-static {}, Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;->values()[Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;

    move-result-object v2

    aget-object v0, v2, v0

    return-object v0

    :cond_0
    sget-object v0, Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;->STORAGE:Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;

    return-object v0
.end method

.method public getInputState(Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;)I
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/16 v1, 0x415

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getIptsFrameRate()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getIptsRslt()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public getPowerOffTime()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getPowerOnDirectWhenOpenCover()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getSelfAdaptiveDetectMode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getSystemBootSource()Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;
    .locals 3

    const-string v0, "persist.sys.boot.source"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_0

    invoke-static {}, Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;->values()[Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;

    move-result-object v1

    array-length v2, v1

    if-ge v0, v2, :cond_0

    aget-object v0, v1, v0

    return-object v0

    :cond_0
    sget-object v0, Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;->STORAGE:Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;

    return-object v0
.end method

.method public getSystemStartUpInputSource()I
    .locals 2

    const-string v0, "persist.sys.startup.inputsource"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getThreeDVideoAutoStartMode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getVrrMode()I
    .locals 1

    invoke-static {}, Lcom/jmgo/setting/recovery/OemInputSourceBinderClient;->getVrrMode()I

    move-result v0

    if-ltz v0, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isEnableHdmiAuto()Z
    .locals 2

    const/16 v0, 0x41b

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

.method public isEnableHdmiAuto(I)Z
    .locals 2

    const/16 v0, 0x41b

    invoke-static {v0, p1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->getTvValue(II)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v1, 0x0

    return v1
.end method

.method public isGameDeviceInputSource(I)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isTrapezoidStart()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public resetHdmiArcOnoff()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public resetHdmiCecOnoff()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public restoreToDefault()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public set3DLRSwitch(I)Z
    .locals 2

    const/4 v0, 0x5

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public set3DMode(Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_ENUM_3D_MODE;)Z
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v0, 0x1

    invoke-static {v0, v1, v0}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public set3DTo2DMode(I)Z
    .locals 2

    const/4 v0, 0x4

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public setAllmMode(I)I
    .locals 1

    invoke-static {p1}, Lcom/jmgo/setting/recovery/OemInputSourceBinderClient;->setAllmMode(I)I

    move-result v0

    if-ltz v0, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setDlp3DMode(Z)V
    .locals 0

    return-void
.end method

.method public setEDIDType(I)V
    .locals 2

    const/4 v0, 0x6

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    return-void
.end method

.method public setExecAutoPc()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public setHdmiArcOnoff(I)Z
    .locals 2

    const/16 v0, 0x22

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public setHdmiAutoDeviceOff(I)Z
    .locals 2

    const/16 v0, 0x46

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public setHdmiAutoWakeup(I)Z
    .locals 2

    const/16 v0, 0x47

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public setHdmiCecOnoff(I)Z
    .locals 2

    const/4 v0, 0x7

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0
.end method

.method public setInputSource(Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;)Z
    .locals 3

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v0, 0x2

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/OemSoundBinderClient;->setTvValue(III)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setPowerOffTime(I)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setPowerOnDirectWhenOpenCover(Z)V
    .locals 0

    return-void
.end method

.method public setSelfAdaptiveDetectMode(I)Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public setSystemBootSource(Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;)V
    .locals 0

    return-void
.end method

.method public setSystemStartUpInputSource(I)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setThreeDVideoAutoStartMode(I)Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public setTvosCommonCommand(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public setVrrMode(I)I
    .locals 1

    invoke-static {p1}, Lcom/jmgo/setting/recovery/OemInputSourceBinderClient;->setVrrMode(I)I

    move-result v0

    if-ltz v0, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
