.class public final Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;
.super Ljava/lang/Object;
.source "WhiteBalanceData.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0012\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR&\u0010\u000c\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\t\"\u0004\u0008\u000e\u0010\u000bR&\u0010\u000f\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\t\"\u0004\u0008\u0011\u0010\u000bR&\u0010\u0012\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\t\"\u0004\u0008\u0014\u0010\u000bR&\u0010\u0015\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\t\"\u0004\u0008\u0017\u0010\u000b\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;",
        "",
        "pictureManager",
        "Lcom/jmgo/systemlibrary/tv/ApiPictureManager;",
        "(Lcom/jmgo/systemlibrary/tv/ApiPictureManager;)V",
        "value",
        "",
        "whiteBalanceBlue",
        "getWhiteBalanceBlue",
        "()I",
        "setWhiteBalanceBlue",
        "(I)V",
        "whiteBalanceGain",
        "getWhiteBalanceGain",
        "setWhiteBalanceGain",
        "whiteBalanceGreen",
        "getWhiteBalanceGreen",
        "setWhiteBalanceGreen",
        "whiteBalanceRed",
        "getWhiteBalanceRed",
        "setWhiteBalanceRed",
        "whiteBalanceToggle",
        "getWhiteBalanceToggle",
        "setWhiteBalanceToggle",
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

.field private whiteBalanceBlue:I

.field private whiteBalanceGain:I

.field private whiteBalanceGreen:I

.field private whiteBalanceRed:I

.field private whiteBalanceToggle:I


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

    iput-object p1, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    return-void
.end method


# virtual methods
.method public final getWhiteBalanceBlue()I
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getWhiteBalance11Blue()I

    move-result v0

    return v0
.end method

.method public final getWhiteBalanceGain()I
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getWhiteBalance11Gain()I

    move-result v0

    return v0
.end method

.method public final getWhiteBalanceGreen()I
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getWhiteBalance11Green()I

    move-result v0

    return v0
.end method

.method public final getWhiteBalanceRed()I
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getWhiteBalance11Red()I

    move-result v0

    return v0
.end method

.method public final getWhiteBalanceToggle()I
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getWhiteBalance11Enable()I

    move-result v0

    return v0
.end method

.method public final setWhiteBalanceBlue(I)V
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setWhiteBalance11Blue(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->whiteBalanceBlue:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string p1, "please add interface"

    .line 3
    invoke-static {p1}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final setWhiteBalanceGain(I)V
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setWhiteBalance11Gain(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->whiteBalanceGain:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string p1, "please add interface"

    .line 3
    invoke-static {p1}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final setWhiteBalanceGreen(I)V
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setWhiteBalance11Green(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->whiteBalanceGreen:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string p1, "please add interface"

    .line 3
    invoke-static {p1}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final setWhiteBalanceRed(I)V
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setWhiteBalance11Red(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->whiteBalanceRed:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string p1, "please add interface"

    .line 3
    invoke-static {p1}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final setWhiteBalanceToggle(I)V
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setWhiteBalance11Enable(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/WhiteBalanceBean;->whiteBalanceToggle:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string p1, "please add interface"

    .line 3
    invoke-static {p1}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
