.class public final Lcom/jmgo/setting/data/video/brightness/SharpnessBean;
.super Ljava/lang/Object;
.source "SharpnessData.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u000f\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR&\u0010\u000c\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\t\"\u0004\u0008\u000e\u0010\u000bR&\u0010\u000f\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\t\"\u0004\u0008\u0011\u0010\u000bR&\u0010\u0012\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\t\"\u0004\u0008\u0014\u0010\u000b\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/jmgo/setting/data/video/brightness/SharpnessBean;",
        "",
        "pictureManager",
        "Lcom/jmgo/systemlibrary/tv/ApiPictureManager;",
        "(Lcom/jmgo/systemlibrary/tv/ApiPictureManager;)V",
        "value",
        "",
        "randomDeContour",
        "getRandomDeContour",
        "()I",
        "setRandomDeContour",
        "(I)V",
        "randomNr",
        "getRandomNr",
        "setRandomNr",
        "randomNrNon",
        "getRandomNrNon",
        "setRandomNrNon",
        "sharpness",
        "getSharpness",
        "setSharpness",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x7,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field private final pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private randomDeContour:I

.field private randomNr:I

.field private randomNrNon:I

.field private sharpness:I


# direct methods
.method public constructor <init>(Lcom/jmgo/systemlibrary/tv/ApiPictureManager;)V
    .locals 1
    .param p1    # Lcom/jmgo/systemlibrary/tv/ApiPictureManager;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "pictureManager"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/data/video/brightness/SharpnessBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    return-void
.end method


# virtual methods
.method public final getRandomDeContour()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/SharpnessBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getDeContour()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "randomDeContour = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getRandomNr()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/SharpnessBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getNoiseReduction()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "randomNr = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getRandomNrNon()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/SharpnessBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getMpegNoiseReduction()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "randomNrNon = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getSharpness()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/SharpnessBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getSharpness()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sharpness = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final setRandomDeContour(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/SharpnessBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setDeContour(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/SharpnessBean;->randomDeContour:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "randomDeContour = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setRandomNr(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/SharpnessBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setNoiseReduction(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/SharpnessBean;->randomNr:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "randomNr = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setRandomNrNon(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/SharpnessBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setMpegNoiseReduction(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/SharpnessBean;->randomNrNon:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "randomNrNon = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setSharpness(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/SharpnessBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setSharpness(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/SharpnessBean;->sharpness:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sharpness = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
