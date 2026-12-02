.class public final Lcom/jmgo/setting/data/video/brightness/ColorBean;
.super Ljava/lang/Object;
.source "ColorData.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/data/video/brightness/ColorBean$Companion;,
        Lcom/jmgo/setting/data/video/brightness/ColorBean$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010\u000e\n\u0002\u0008F\u0018\u0000 T2\u00020\u0001:\u0001TB\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004R&\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR&\u0010\u000c\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\t\"\u0004\u0008\u000e\u0010\u000bR&\u0010\u0010\u001a\u00020\u000f2\u0006\u0010\u0005\u001a\u00020\u000f8F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\"\u0004\u0008\u0013\u0010\u0014R&\u0010\u0015\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\t\"\u0004\u0008\u0017\u0010\u000bR&\u0010\u0018\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0019\u0010\t\"\u0004\u0008\u001a\u0010\u000bR&\u0010\u001b\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\t\"\u0004\u0008\u001d\u0010\u000bR&\u0010\u001e\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001f\u0010\t\"\u0004\u0008 \u0010\u000bR&\u0010!\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\"\u0010\t\"\u0004\u0008#\u0010\u000bR&\u0010$\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008%\u0010\t\"\u0004\u0008&\u0010\u000bR&\u0010\'\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008(\u0010\t\"\u0004\u0008)\u0010\u000bR&\u0010*\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008+\u0010\t\"\u0004\u0008,\u0010\u000bR&\u0010-\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008.\u0010\t\"\u0004\u0008/\u0010\u000bR&\u00100\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00081\u0010\t\"\u0004\u00082\u0010\u000bR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u00103\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00084\u0010\t\"\u0004\u00085\u0010\u000bR&\u00106\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00087\u0010\t\"\u0004\u00088\u0010\u000bR&\u00109\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008:\u0010\t\"\u0004\u0008;\u0010\u000bR&\u0010<\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008=\u0010\t\"\u0004\u0008>\u0010\u000bR&\u0010?\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008@\u0010\t\"\u0004\u0008A\u0010\u000bR&\u0010B\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008C\u0010\t\"\u0004\u0008D\u0010\u000bR&\u0010E\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008F\u0010\t\"\u0004\u0008G\u0010\u000bR&\u0010H\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008I\u0010\t\"\u0004\u0008J\u0010\u000bR&\u0010K\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008L\u0010\t\"\u0004\u0008M\u0010\u000bR&\u0010N\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008O\u0010\t\"\u0004\u0008P\u0010\u000bR&\u0010Q\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008R\u0010\t\"\u0004\u0008S\u0010\u000b\u00a8\u0006U"
    }
    d2 = {
        "Lcom/jmgo/setting/data/video/brightness/ColorBean;",
        "",
        "pictureManager",
        "Lcom/jmgo/systemlibrary/tv/ApiPictureManager;",
        "(Lcom/jmgo/systemlibrary/tv/ApiPictureManager;)V",
        "value",
        "",
        "blueGain",
        "getBlueGain",
        "()I",
        "setBlueGain",
        "(I)V",
        "cct",
        "getCct",
        "setCct",
        "",
        "duv",
        "getDuv",
        "()Ljava/lang/String;",
        "setDuv",
        "(Ljava/lang/String;)V",
        "gamut",
        "getGamut",
        "setGamut",
        "greenGain",
        "getGreenGain",
        "setGreenGain",
        "hue",
        "getHue",
        "setHue",
        "hueBlue",
        "getHueBlue",
        "setHueBlue",
        "hueCyan",
        "getHueCyan",
        "setHueCyan",
        "hueGreen",
        "getHueGreen",
        "setHueGreen",
        "hueMagenta",
        "getHueMagenta",
        "setHueMagenta",
        "hueRed",
        "getHueRed",
        "setHueRed",
        "hueSkin",
        "getHueSkin",
        "setHueSkin",
        "hueYellow",
        "getHueYellow",
        "setHueYellow",
        "redGain",
        "getRedGain",
        "setRedGain",
        "saturation",
        "getSaturation",
        "setSaturation",
        "saturationBlue",
        "getSaturationBlue",
        "setSaturationBlue",
        "saturationCyan",
        "getSaturationCyan",
        "setSaturationCyan",
        "saturationGreen",
        "getSaturationGreen",
        "setSaturationGreen",
        "saturationMagenta",
        "getSaturationMagenta",
        "setSaturationMagenta",
        "saturationRed",
        "getSaturationRed",
        "setSaturationRed",
        "saturationSkin",
        "getSaturationSkin",
        "setSaturationSkin",
        "saturationYellow",
        "getSaturationYellow",
        "setSaturationYellow",
        "temperature",
        "getTemperature",
        "setTemperature",
        "white_balance",
        "getWhite_balance",
        "setWhite_balance",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/jmgo/setting/data/video/brightness/ColorBean$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static final D_CUSTOM_CCT:I = 0x584

.field public static final ID_CUSTOM_DUV:I = 0x585


# instance fields
.field private blueGain:I

.field private cct:I

.field private duv:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private gamut:I

.field private greenGain:I

.field private hue:I

.field private hueBlue:I

.field private hueCyan:I

.field private hueGreen:I

.field private hueMagenta:I

.field private hueRed:I

.field private hueSkin:I

.field private hueYellow:I

.field private final pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private redGain:I

.field private saturation:I

.field private saturationBlue:I

.field private saturationCyan:I

.field private saturationGreen:I

.field private saturationMagenta:I

.field private saturationRed:I

.field private saturationSkin:I

.field private saturationYellow:I

.field private temperature:I

.field private white_balance:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/data/video/brightness/ColorBean$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/data/video/brightness/ColorBean$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorBean$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/jmgo/systemlibrary/tv/ApiPictureManager;)V
    .locals 1
    .param p1    # Lcom/jmgo/systemlibrary/tv/ApiPictureManager;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "pictureManager"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    const-string p1, "0"

    .line 2
    iput-object p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->duv:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getBlueGain()I
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getWbBlueGain()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string v0, "please add interface"

    .line 2
    invoke-static {v0}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final getCct()I
    .locals 4

    const/4 v0, 0x0

    .line 1
    :try_start_0
    iget-object v1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    const/16 v2, 0x584

    invoke-virtual {v1, v2, v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getInt(II)I

    move-result v1

    .line 2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cct value = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v0, v1

    goto :goto_0

    :catchall_0
    const-string v1, "please add interface"

    .line 3
    invoke-static {v1}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    :goto_0
    return v0
.end method

.method public final getDuv()Ljava/lang/String;
    .locals 3
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    const/16 v1, 0x585

    invoke-virtual {v0, v1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "duv value = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    const-string v1, "{\n                val va\u2026      value\n            }"

    .line 3
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string v0, "please add interface"

    .line 4
    invoke-static {v0}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    const-string v0, "0"

    :goto_0
    return-object v0
.end method

.method public final getGamut()I
    .locals 3

    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    const/16 v1, 0x429

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getInt(II)I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v2, 0x6

    if-eq v0, v2, :cond_1

    const/4 v2, 0x7

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    :goto_0
    return v1
.end method

.method public final getGreenGain()I
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getWbGreenGain()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string v0, "please add interface"

    .line 2
    invoke-static {v0}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final getHue()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getHue()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hue = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getHueBlue()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getHueBlue()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hueBlue = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getHueCyan()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getHueCyan()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hueCyan = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getHueGreen()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getHueGreen()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hueGreen = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getHueMagenta()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getHueMagenta()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hueMagenta = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getHueRed()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getHueRed()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hueRed = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getHueSkin()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getHueFlesh()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hueSkin = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getHueYellow()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getHueYellow()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hueYellow = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getRedGain()I
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getWbRedGain()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string v0, "please add interface"

    .line 2
    invoke-static {v0}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final getSaturation()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getSaturation()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "saturation = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getSaturationBlue()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getSaturationBlue()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "saturationBlue = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getSaturationCyan()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getSaturationCyan()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "saturationCyan = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getSaturationGreen()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getSaturationGreen()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "saturationGreen = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getSaturationMagenta()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getSaturationMagenta()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "saturationMagenta = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getSaturationRed()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getSaturationRed()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "saturationRed = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getSaturationSkin()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getSaturationFlesh()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "saturationSkin = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getSaturationYellow()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getSaturationYellow()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "saturationYellow = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final getTemperature()I
    .locals 4

    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getColorTemp()Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/jmgo/setting/data/video/brightness/ColorBean$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    :goto_0
    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v0, v3, :cond_3

    if-eq v0, v2, :cond_2

    if-eq v0, v1, :cond_1

    const/4 v2, 0x4

    if-eq v0, v2, :cond_4

    goto :goto_1

    :cond_1
    const/4 v1, 0x2

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v1, 0x1

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :cond_4
    :goto_2
    return v1
.end method

.method public final getWhite_balance()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getWhiteBalance11Enable()I

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "white_balance = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BrightnessBean"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final setBlueGain(I)V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-static {v0}, Lcom/jmgo/setting/plus/Plus;->ensureManualColorTemp(Ljava/lang/Object;)V

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setWbBlueGain(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->blueGain:I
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

.method public final setCct(I)V
    .locals 3

    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-static {v0}, Lcom/jmgo/setting/plus/Plus;->ensureManualColorTemp(Ljava/lang/Object;)V

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    const/16 v1, 0x584

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setInt(III)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->cct:I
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

.method public final setDuv(Ljava/lang/String;)V
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-static {v0}, Lcom/jmgo/setting/plus/Plus;->ensureManualColorTemp(Ljava/lang/Object;)V

    const-string v0, "value"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    const/16 v1, 0x585

    invoke-virtual {v0, v1, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setString(ILjava/lang/String;)I

    .line 2
    iput-object p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->duv:Ljava/lang/String;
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

.method public final setGamut(I)V
    .locals 5

    const/4 v0, -0x1

    const/16 v1, 0x41

    if-eqz p1, :cond_3

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-eq p1, v3, :cond_2

    const/4 v4, 0x2

    if-eq p1, v4, :cond_1

    if-eq p1, v2, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    iget-object v2, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v2, v1, v3, v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setInt(III)Z

    goto :goto_0

    .line 2
    :cond_1
    iget-object v2, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    const/4 v3, 0x6

    invoke-virtual {v2, v1, v3, v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setInt(III)Z

    goto :goto_0

    .line 3
    :cond_2
    iget-object v3, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v3, v1, v2, v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setInt(III)Z

    goto :goto_0

    .line 4
    :cond_3
    iget-object v2, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    const/4 v3, 0x7

    invoke-virtual {v2, v1, v3, v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setInt(III)Z

    .line 5
    :goto_0
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->gamut:I

    return-void
.end method

.method public final setGreenGain(I)V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-static {v0}, Lcom/jmgo/setting/plus/Plus;->ensureManualColorTemp(Ljava/lang/Object;)V

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setWbGreenGain(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->greenGain:I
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

.method public final setHue(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setHue(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->hue:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hue = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setHueBlue(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setHueBlue(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->hueBlue:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hueBlue = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setHueCyan(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setHueCyan(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->hueCyan:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hueCyan = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setHueGreen(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setHueGreen(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->hueGreen:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hueGreen = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setHueMagenta(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setHueMagenta(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->hueMagenta:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hueMagenta = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setHueRed(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setHueRed(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->hueRed:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hueRed = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setHueSkin(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setHueFlesh(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->hueSkin:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hueSkin = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setHueYellow(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setHueYellow(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->hueYellow:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hueYellow = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setRedGain(I)V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-static {v0}, Lcom/jmgo/setting/plus/Plus;->ensureManualColorTemp(Ljava/lang/Object;)V

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setWbRedGain(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->redGain:I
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

.method public final setSaturation(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setSaturation(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->saturation:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saturation = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setSaturationBlue(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setSaturationBlue(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->saturationBlue:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saturationBlue = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setSaturationCyan(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setSaturationCyan(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->saturationCyan:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saturationCyan = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setSaturationGreen(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setSaturationGreen(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->saturationGreen:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saturationGreen = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setSaturationMagenta(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setSaturationMagenta(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->saturationMagenta:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saturationMagenta = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setSaturationRed(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setSaturationRed(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->saturationRed:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saturationRed = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setSaturationSkin(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setSaturationFlesh(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->saturationSkin:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saturationSkin = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setSaturationYellow(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setSaturationYellow(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->saturationYellow:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saturationYellow = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setTemperature(I)V
    .locals 2

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-static {v0}, Lcom/jmgo/setting/plus/Plus;->ensureManualColorTemp(Ljava/lang/Object;)V

    .line 1
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    if-eqz p1, :cond_4

    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    .line 2
    sget-object v1, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;->NATURE:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;

    goto :goto_0

    .line 3
    :cond_1
    sget-object v1, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;->USER:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;

    goto :goto_0

    .line 4
    :cond_2
    sget-object v1, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;->WARM:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;

    goto :goto_0

    .line 5
    :cond_3
    sget-object v1, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;->NATURE:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;

    goto :goto_0

    .line 6
    :cond_4
    sget-object v1, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;->COOL:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;

    .line 7
    :goto_0
    invoke-virtual {v0, v1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setColorTemp(Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;)Z

    .line 8
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->temperature:I

    return-void
.end method

.method public final setWhite_balance(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->pictureManager:Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->setWhiteBalance11Enable(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->white_balance:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "white_balance = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BrightnessBean"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
