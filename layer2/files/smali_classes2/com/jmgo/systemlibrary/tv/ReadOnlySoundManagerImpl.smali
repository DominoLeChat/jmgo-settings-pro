.class public Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;
.super Ljava/lang/Object;
.source "ReadOnlySoundManagerImpl.java"

# interfaces
.implements Lcom/jmgo/systemlibrary/tv/ISoundManager;


# instance fields
.field private delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;


# direct methods
.method public constructor <init>(Lcom/jmgo/systemlibrary/tv/ISoundManager;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    return-void
.end method


# virtual methods
.method public disableAudioMute(I)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public enableAudioMute(I)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public enableAudioMuteUserSpeaker(Z)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAudioOutputDevice()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getAudioOutputDevice()I

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getAudioOutputDevice:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getAudioOutputDevice failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public getAudioSoundMode()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getAudioSoundMode()I

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getAudioSoundMode:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getAudioSoundMode failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public getAudioSurroundMode()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getAudioSurroundMode()I

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getAudioSurroundMode:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getAudioSurroundMode failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public getAvcMode()Z
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getAvcMode()Z

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getAvcMode:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getAvcMode failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public getBass()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getBass()I

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getBass:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getBass failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public getDrcDts()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getDrcDts()I

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getDrcDts:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getDrcDts failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public getEqBand10k()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getEqBand10k()I

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getEqBand10k:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getEqBand10k failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public getEqBand120()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getEqBand120()I

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getEqBand120:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getEqBand120 failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public getEqBand1500()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getEqBand1500()I

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getEqBand1500:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getEqBand1500 failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public getEqBand500()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getEqBand500()I

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getEqBand500:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getEqBand500 failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public getEqBand5k()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getEqBand5k()I

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getEqBand5k:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getEqBand5k failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public getId(I)I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0, p1}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getId(I)I

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getId:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getId failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public getSoundBalance()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getSoundBalance()I

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getSoundBalance:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getSoundBalance failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public getSpdifDelay()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getSpdifDelay()I

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getSpdifDelay:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getSpdifDelay failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public getSpdifOutMode()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getSpdifOutMode()I

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getSpdifOutMode:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getSpdifOutMode failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public getTreble()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/systemlibrary/tv/ReadOnlySoundManagerImpl;->delegate:Lcom/jmgo/systemlibrary/tv/ISoundManager;

    invoke-interface {v0}, Lcom/jmgo/systemlibrary/tv/ISoundManager;->getTreble()I

    move-result v0

    const-string v1, "JMGOReadOnlySound"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "getTreble:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v2

    const-string v0, "JMGOReadOnlySound"

    const-string v1, "getTreble failed"

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method public resetAudioSurroundMode()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public resetAvcMode()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public resetEqBand10k()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public resetEqBand120()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public resetEqBand1500()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public resetEqBand500()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public resetEqBand5k()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public resetSoundBalance()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setAudioOutputDevice(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setAudioSoundMode(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setAudioSurroundMode(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setAvcMode(Z)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setBass(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setDrcDts(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setEqBand10k(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setEqBand120(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setEqBand1500(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setEqBand500(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setEqBand5k(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setId(II)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setSoundBalance(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setSpdifDelay(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setSpdifOutMode(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setTreble(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
