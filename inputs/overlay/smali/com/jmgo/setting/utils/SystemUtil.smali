.class public final Lcom/jmgo/setting/utils/SystemUtil;
.super Ljava/lang/Object;
.source "SystemUtil.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0011\n\u0002\u0010\u0013\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cJ\u0016\u0010\r\u001a\u00020\u00042\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u000e\u001a\u00020\u0004J\u000e\u0010\u000f\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cJ\u000e\u0010\u0010\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cJ\u000e\u0010\u0011\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cJ\u0019\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u00132\u0006\u0010\u0015\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0016J*\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u000b\u001a\u00020\u000c2\u000c\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u001a2\u000c\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u001aJ*\u0010\u001c\u001a\u00020\u00182\u0006\u0010\u000b\u001a\u00020\u000c2\u000c\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u001a2\u000c\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u001aR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/jmgo/setting/utils/SystemUtil;",
        "",
        "()V",
        "APERTURE_BRIGHTNESS_LIMIT_CONFIG",
        "",
        "APERTURE_BRIGHTNESS_LIMIT_CONFIG_DEFAULT",
        "APERTURE_BRIGHTNESS_LIMIT_CONFIG_TYPE",
        "KEYSTONE_PACKAGE_NAME",
        "TAG",
        "checkCurrentAperIsLimit",
        "",
        "context",
        "Landroid/content/Context;",
        "getAppVersionName",
        "packageName",
        "isMutualFunctions",
        "isSoftCodec",
        "isVrr2ThreeDDelay",
        "parseDeepToStringTo2DArray",
        "",
        "",
        "input",
        "(Ljava/lang/String;)[[D",
        "showKeystoneCloseDewarpingDialog",
        "",
        "onOkClick",
        "Lkotlin/Function0;",
        "onCancelClick",
        "showVrr2ThreeDTipsDialog",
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
.field private static final DISPLAY_APERTURE_GEARS:I = 0x212

.field private static final APERTURE_BRIGHTNESS_LIMIT_CONFIG:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final APERTURE_BRIGHTNESS_LIMIT_CONFIG_DEFAULT:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final APERTURE_BRIGHTNESS_LIMIT_CONFIG_TYPE:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static final INSTANCE:Lcom/jmgo/setting/utils/SystemUtil;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static final KEYSTONE_PACKAGE_NAME:Ljava/lang/String; = "com.jmgo.autokeystone"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "SystemUtil"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/jmgo/setting/utils/SystemUtil;

    invoke-direct {v0}, Lcom/jmgo/setting/utils/SystemUtil;-><init>()V

    sput-object v0, Lcom/jmgo/setting/utils/SystemUtil;->INSTANCE:Lcom/jmgo/setting/utils/SystemUtil;

    const-string v0, "APERTURE_BRIGHTNESS_LIMIT_CONFIG"

    .line 1
    sput-object v0, Lcom/jmgo/setting/utils/SystemUtil;->APERTURE_BRIGHTNESS_LIMIT_CONFIG:Ljava/lang/String;

    const-string v0, "null"

    .line 2
    sput-object v0, Lcom/jmgo/setting/utils/SystemUtil;->APERTURE_BRIGHTNESS_LIMIT_CONFIG_DEFAULT:Ljava/lang/String;

    const-string v0, "float[][]"

    .line 3
    sput-object v0, Lcom/jmgo/setting/utils/SystemUtil;->APERTURE_BRIGHTNESS_LIMIT_CONFIG_TYPE:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getLimitAperIndex(Landroid/content/Context;)I
    .locals 9
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "apertures"

    const-string v1, "SystemUtil"

    const-string v2, "context"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-static {p1}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/projector/ApiDlpManager;

    move-result-object v2

    .line 2
    sget-object v3, Lcom/jmgo/setting/utils/SystemUtil;->APERTURE_BRIGHTNESS_LIMIT_CONFIG:Ljava/lang/String;

    .line 3
    sget-object v4, Lcom/jmgo/setting/utils/SystemUtil;->APERTURE_BRIGHTNESS_LIMIT_CONFIG_DEFAULT:Ljava/lang/String;

    .line 4
    sget-object v5, Lcom/jmgo/setting/utils/SystemUtil;->APERTURE_BRIGHTNESS_LIMIT_CONFIG_TYPE:Ljava/lang/String;

    .line 5
    invoke-virtual {v2, v3, v4, v5}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getProjectConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "projectConfig"

    .line 6
    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-lez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_8

    .line 7
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "projectConfig = "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v3, "[]"

    .line 8
    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v6, -0x1

    if-eqz v3, :cond_1

    return v6

    .line 9
    :cond_1
    invoke-static {p1}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/projector/ApiDlpManager;

    move-result-object p1

    sget v3, Lcom/jmgo/setting/utils/SystemUtil;->DISPLAY_APERTURE_GEARS:I

    invoke-virtual {p1, v3}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getArray(I)[I

    move-result-object p1

    .line 10
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v3, p1

    if-nez v3, :cond_2

    const/4 v3, 0x1

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_3

    new-array p1, v4, [I

    aput v5, p1, v5

    .line 11
    :cond_3
    invoke-virtual {p0, v2}, Lcom/jmgo/setting/utils/SystemUtil;->parseDeepToStringTo2DArray(Ljava/lang/String;)[[D

    move-result-object v2

    .line 12
    aget-object v2, v2, v5

    aget-wide v7, v2, v5

    double-to-float v2, v7

    .line 13
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    array-length v0, p1

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v0, :cond_6

    .line 15
    aget v7, p1, v3

    int-to-float v7, v7

    const/16 v8, 0x64

    int-to-float v8, v8

    mul-float v8, v8, v2

    cmpl-float v7, v7, v8

    if-lez v7, :cond_4

    const/4 v7, 0x1

    goto :goto_3

    :cond_4
    const/4 v7, 0x0

    :goto_3
    if-eqz v7, :cond_5

    goto :goto_4

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_6
    const/4 v3, -0x1

    :goto_4
    if-ne v3, v6, :cond_7

    .line 16
    array-length v3, p1

    .line 17
    :cond_7
    array-length p1, p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    sub-int/2addr p1, v3

    return p1

    :catch_0
    move-exception p1

    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get defaultLight e = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    const/4 p1, 0x3

    return p1
.end method

.method public final checkCurrentAperIsLimit(Landroid/content/Context;)Z
    .locals 10
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-static {p1}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/projector/ApiDlpManager;

    move-result-object v0

    .line 2
    sget-object v1, Lcom/jmgo/setting/utils/SystemUtil;->APERTURE_BRIGHTNESS_LIMIT_CONFIG:Ljava/lang/String;

    .line 3
    sget-object v2, Lcom/jmgo/setting/utils/SystemUtil;->APERTURE_BRIGHTNESS_LIMIT_CONFIG_DEFAULT:Ljava/lang/String;

    .line 4
    sget-object v3, Lcom/jmgo/setting/utils/SystemUtil;->APERTURE_BRIGHTNESS_LIMIT_CONFIG_TYPE:Ljava/lang/String;

    .line 5
    invoke-virtual {v0, v1, v2, v3}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getProjectConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "projectConfig"

    .line 6
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const-string v4, "SystemUtil"

    if-eqz v1, :cond_1

    .line 7
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "projectConfig = "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    invoke-virtual {p0, v0}, Lcom/jmgo/setting/utils/SystemUtil;->parseDeepToStringTo2DArray(Ljava/lang/String;)[[D

    move-result-object v0

    .line 9
    aget-object v0, v0, v3

    aget-wide v5, v0, v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    double-to-float v0, v5

    goto :goto_1

    :catch_0
    move-exception v0

    .line 10
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "get projectConfig e = "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const v0, 0x40bfae14    # 5.99f

    .line 11
    :goto_1
    invoke-static {p1}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/projector/ApiDlpManager;

    move-result-object v1

    const/16 v5, 0x212

    invoke-virtual {v1, v5}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getArray(I)[I

    move-result-object v1

    const-string v5, "apertures"

    .line 12
    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v6, v1

    if-nez v6, :cond_2

    const/4 v6, 0x1

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    :goto_2
    if-eqz v6, :cond_3

    new-array v1, v2, [I

    aput v3, v1, v3

    .line 13
    :cond_3
    sget-object v6, Lcom/jmgo/setting/data/video/ApertureAdjustData;->Companion:Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;

    invoke-virtual {v6, p1}, Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/ApertureAdjustData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/ApertureAdjustData;->getApertureAdjust()Lcom/jmgo/setting/data/video/ApertureAdjustBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/ApertureAdjustBean;->getApertureGear()I

    move-result p1

    .line 14
    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, p1}, Lkotlin/collections/ArraysKt;->indexOf([II)I

    move-result p1

    .line 15
    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    array-length v5, v1

    const/4 v6, 0x0

    :goto_3
    const/4 v7, -0x1

    if-ge v6, v5, :cond_6

    .line 17
    aget v8, v1, v6

    int-to-float v8, v8

    const/16 v9, 0x64

    int-to-float v9, v9

    mul-float v9, v9, v0

    cmpl-float v8, v8, v9

    if-lez v8, :cond_4

    const/4 v8, 0x1

    goto :goto_4

    :cond_4
    const/4 v8, 0x0

    :goto_4
    if-eqz v8, :cond_5

    goto :goto_5

    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_6
    const/4 v6, -0x1

    :goto_5
    if-ne v6, v7, :cond_7

    .line 18
    array-length v6, v1

    .line 19
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "index = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "   limit = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-lt p1, v6, :cond_8

    goto :goto_6

    :cond_8
    const/4 v2, 0x0

    :goto_6
    return v2
.end method

.method public final getAppVersionName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, ""

    const-string v1, "context"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "packageName"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const/4 v1, 0x0

    .line 2
    invoke-virtual {p1, p2, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 3
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getAppVersionName: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SystemUtil"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-object v0
.end method

.method public final isMutualFunctions(Landroid/content/Context;)Z
    .locals 8
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lcom/jmgo/setting/module/video/VideoPage;->Companion:Lcom/jmgo/setting/module/video/VideoPage$Companion;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/video/VideoPage$Companion;->getHasGameMode()Z

    move-result v0

    const-string v1, "SystemUtil"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_5

    .line 2
    invoke-static {p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getGameModeLowLatency()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 3
    :goto_0
    invoke-static {p1}, Lcom/jmgo/systemlibrary/tv/ApiTVManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/tv/ApiTVManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/jmgo/systemlibrary/tv/ApiTVManager;->getVrrMode()I

    move-result v4

    if-ne v4, v3, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    .line 4
    :goto_1
    invoke-static {p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getAutoHighRefreshRate()I

    move-result v5

    if-eqz v5, :cond_2

    const/4 v5, 0x1

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    .line 5
    :goto_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "gameModeLowLatency = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, "   vrrMode = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, "   autoHighRefreshRate = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_4

    if-nez v4, :cond_4

    if-eqz v5, :cond_3

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    goto/16 :goto_7

    :cond_4
    :goto_3
    const/4 v0, 0x1

    goto/16 :goto_7

    .line 6
    :cond_5
    sget-object v0, Lcom/jmgo/setting/data/video/LowLatencyData;->Companion:Lcom/jmgo/setting/data/video/LowLatencyData$Companion;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/LowLatencyData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/LowLatencyData;

    move-result-object v4

    invoke-virtual {v4}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jmgo/setting/data/video/LowLatencyBean;

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Lcom/jmgo/setting/data/video/LowLatencyBean;->getStreamLowLatencyStatus()I

    move-result v4

    if-ne v4, v3, :cond_6

    const/4 v4, 0x1

    goto :goto_4

    :cond_6
    const/4 v4, 0x0

    .line 7
    :goto_4
    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/LowLatencyData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/LowLatencyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/data/video/LowLatencyBean;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/LowLatencyBean;->getAutoLowLatencyMode()I

    move-result v0

    if-nez v0, :cond_7

    const/4 v0, 0x1

    goto :goto_5

    :cond_7
    const/4 v0, 0x0

    :goto_5
    xor-int/2addr v0, v3

    .line 8
    sget-object v5, Lcom/jmgo/setting/data/video/AisrData;->Companion:Lcom/jmgo/setting/data/video/AisrData$Companion;

    invoke-virtual {v5, p1}, Lcom/jmgo/setting/data/video/AisrData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/AisrData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/jmgo/setting/data/video/AisrBean;

    if-eqz v5, :cond_8

    invoke-virtual {v5}, Lcom/jmgo/setting/data/video/AisrBean;->getAutoRate()Z

    move-result v5

    if-ne v5, v3, :cond_8

    const/4 v5, 0x1

    goto :goto_6

    :cond_8
    const/4 v5, 0x0

    .line 9
    :goto_6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "streamLowLatencyStatus = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, "   autoLowLatencyMode = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, "   autoRate = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v4, :cond_4

    if-nez v0, :cond_4

    if-eqz v5, :cond_3

    goto :goto_3

    .line 10
    :goto_7
    sget-object v4, Lcom/jmgo/setting/data/video/VideoCompData;->Companion:Lcom/jmgo/setting/data/video/VideoCompData$Companion;

    invoke-virtual {v4, p1}, Lcom/jmgo/setting/data/video/VideoCompData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/VideoCompData;

    move-result-object v4

    invoke-virtual {v4}, Lcom/jmgo/setting/data/video/VideoCompData;->getNoiseData()Lcom/jmgo/setting/data/video/NoiseBean;

    move-result-object v4

    invoke-virtual {v4}, Lcom/jmgo/setting/data/video/NoiseBean;->getMcdi()I

    move-result v4

    if-eqz v4, :cond_9

    const/4 v4, 0x1

    goto :goto_8

    :cond_9
    const/4 v4, 0x0

    .line 11
    :goto_8
    sget-object v5, Lcom/jmgo/setting/data/video/AisrData;->Companion:Lcom/jmgo/setting/data/video/AisrData$Companion;

    invoke-virtual {v5, p1}, Lcom/jmgo/setting/data/video/AisrData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/AisrData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/jmgo/setting/data/video/AisrBean;

    if-eqz v5, :cond_a

    invoke-virtual {v5}, Lcom/jmgo/setting/data/video/AisrBean;->getAisr()I

    move-result v5

    if-nez v5, :cond_a

    const/4 v5, 0x1

    goto :goto_9

    :cond_a
    const/4 v5, 0x0

    :goto_9
    xor-int/2addr v5, v3

    .line 12
    sget-object v6, Lcom/jmgo/setting/data/video/HdrData;->Companion:Lcom/jmgo/setting/data/video/HdrData$Companion;

    invoke-virtual {v6, p1}, Lcom/jmgo/setting/data/video/HdrData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/HdrData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jmgo/setting/data/video/HdrBean;

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/HdrBean;->getColorfulTemp()I

    move-result p1

    if-ne p1, v3, :cond_b

    const/4 p1, 0x1

    goto :goto_a

    :cond_b
    const/4 p1, 0x0

    .line 13
    :goto_a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mcdi = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, "   aisr = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, "   colorFulAT = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_c

    if-nez v4, :cond_c

    if-nez v5, :cond_c

    if-eqz p1, :cond_d

    :cond_c
    const/4 v2, 0x1

    :cond_d
    return v2
.end method

.method public final isSoftCodec(Landroid/content/Context;)Z
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "jmgo_local_player_type"

    invoke-static {p1, v0}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "playerType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUtil"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "SOFT_CODEC"

    .line 3
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    return p1
.end method

.method public final isVrr2ThreeDDelay(Landroid/content/Context;)Z
    .locals 7
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lcom/jmgo/setting/data/signal/HdmiData;->Companion:Lcom/jmgo/setting/data/signal/HdmiData$Companion;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/signal/HdmiData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/signal/HdmiData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/data/signal/HdmiBean;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/signal/HdmiBean;->getCurrentSignal()Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;->STORAGE:Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 2
    :goto_1
    invoke-static {p1}, Lcom/jmgo/systemlibrary/tv/ApiTVManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/tv/ApiTVManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jmgo/systemlibrary/tv/ApiTVManager;->getVrrMode()I

    move-result v1

    if-ne v1, v3, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    .line 3
    :goto_2
    invoke-static {p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getGameModeLowLatency()I

    move-result v4

    if-eqz v4, :cond_3

    const/4 v4, 0x1

    goto :goto_3

    :cond_3
    const/4 v4, 0x0

    .line 4
    :goto_3
    invoke-static {p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getAutoHighRefreshRate()I

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    goto :goto_4

    :cond_4
    const/4 p1, 0x0

    .line 5
    :goto_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "hdmiSource = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, "   vrrMode = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, "   gameModeLowLatency = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, "   autoHighRefreshRate = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "VideoPage"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v4, :cond_5

    if-nez p1, :cond_5

    if-eqz v1, :cond_6

    :cond_5
    if-eqz v0, :cond_6

    const/4 v2, 0x1

    :cond_6
    return v2
.end method

.method public final parseDeepToStringTo2DArray(Ljava/lang/String;)[[D
    .locals 10
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p1

    new-array v1, p1, [[D

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p1, :cond_1

    .line 3
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v4

    .line 4
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    new-array v6, v5, [D

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v5, :cond_0

    .line 5
    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v8

    aput-wide v8, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 6
    :cond_0
    aput-object v6, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public final showKeystoneCloseDewarpingDialog(Landroid/content/Context;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V
    .locals 4
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Lkotlin/jvm/functions/Function0;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3    # Lkotlin/jvm/functions/Function0;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onOkClick"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onCancelClick"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Lcom/jmgo/setting/widget/CommonDialog;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-direct {v0, p1, v1, v2, v3}, Lcom/jmgo/setting/widget/CommonDialog;-><init>(Landroid/content/Context;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 2
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f11070a

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "context.resources.getStr\u2026.tips_in_dewarping_reset)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/widget/CommonDialog;->setMessage(Ljava/lang/String;)V

    .line 3
    new-instance p1, Lcom/jmgo/setting/utils/SystemUtil$showKeystoneCloseDewarpingDialog$1;

    invoke-direct {p1, v0, p2, p3}, Lcom/jmgo/setting/utils/SystemUtil$showKeystoneCloseDewarpingDialog$1;-><init>(Lcom/jmgo/setting/widget/CommonDialog;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/widget/CommonDialog;->setDialogClickListen(Lcom/jmgo/setting/widget/CommonDialog$DialogClickListen;)Lcom/jmgo/setting/widget/CommonDialog;

    .line 4
    invoke-virtual {v0}, Lcom/jmgo/setting/widget/CommonDialog;->show()V

    return-void
.end method

.method public final showVrr2ThreeDTipsDialog(Landroid/content/Context;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V
    .locals 21
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Lkotlin/jvm/functions/Function0;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3    # Lkotlin/jvm/functions/Function0;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const-string v3, "context"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "onOkClick"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "onCancelClick"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v3, Lcom/jmgo/setting/widget/CommonDialog;

    const/4 v4, 0x1

    invoke-direct {v3, v0, v4}, Lcom/jmgo/setting/widget/CommonDialog;-><init>(Landroid/content/Context;Z)V

    .line 2
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f1106b5

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 3
    sget-object v6, Lcom/jmgo/setting/module/video/VideoPage;->Companion:Lcom/jmgo/setting/module/video/VideoPage$Companion;

    invoke-virtual {v6}, Lcom/jmgo/setting/module/video/VideoPage$Companion;->getHasGameMode()Z

    move-result v6

    if-eqz v6, :cond_d

    .line 4
    invoke-static/range {p1 .. p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    move-result-object v6

    invoke-virtual {v6}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getGameModeLowLatency()I

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    .line 5
    :goto_0
    sget-object v8, Lcom/jmgo/setting/data/video/VideoCompData;->Companion:Lcom/jmgo/setting/data/video/VideoCompData$Companion;

    invoke-virtual {v8, v0}, Lcom/jmgo/setting/data/video/VideoCompData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/VideoCompData;

    move-result-object v8

    invoke-virtual {v8}, Lcom/jmgo/setting/data/video/VideoCompData;->getNoiseData()Lcom/jmgo/setting/data/video/NoiseBean;

    move-result-object v8

    invoke-virtual {v8}, Lcom/jmgo/setting/data/video/NoiseBean;->getMcdi()I

    move-result v8

    if-eqz v8, :cond_1

    const/4 v8, 0x1

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    .line 6
    :goto_1
    invoke-static/range {p1 .. p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    move-result-object v9

    invoke-virtual {v9}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getAutoHighRefreshRate()I

    move-result v9

    if-eqz v9, :cond_2

    const/4 v9, 0x1

    goto :goto_2

    :cond_2
    const/4 v9, 0x0

    .line 7
    :goto_2
    sget-object v10, Lcom/jmgo/setting/data/video/AisrData;->Companion:Lcom/jmgo/setting/data/video/AisrData$Companion;

    invoke-virtual {v10, v0}, Lcom/jmgo/setting/data/video/AisrData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/AisrData;

    move-result-object v10

    invoke-virtual {v10}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/jmgo/setting/data/video/AisrBean;

    if-eqz v10, :cond_3

    invoke-virtual {v10}, Lcom/jmgo/setting/data/video/AisrBean;->getAisr()I

    move-result v10

    if-nez v10, :cond_3

    const/4 v10, 0x1

    goto :goto_3

    :cond_3
    const/4 v10, 0x0

    :goto_3
    xor-int/2addr v10, v4

    .line 8
    sget-object v11, Lcom/jmgo/setting/data/video/HdrData;->Companion:Lcom/jmgo/setting/data/video/HdrData$Companion;

    invoke-virtual {v11, v0}, Lcom/jmgo/setting/data/video/HdrData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/HdrData;

    move-result-object v11

    invoke-virtual {v11}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/jmgo/setting/data/video/HdrBean;

    if-eqz v11, :cond_4

    invoke-virtual {v11}, Lcom/jmgo/setting/data/video/HdrBean;->getColorfulTemp()I

    move-result v11

    if-ne v11, v4, :cond_4

    const/4 v11, 0x1

    goto :goto_4

    :cond_4
    const/4 v11, 0x0

    :goto_4
    if-nez v6, :cond_6

    if-nez v8, :cond_6

    if-nez v9, :cond_6

    if-nez v10, :cond_6

    if-eqz v11, :cond_5

    goto :goto_5

    :cond_5
    const/4 v4, 0x0

    :cond_6
    :goto_5
    if-eqz v4, :cond_d

    .line 9
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v7, 0x7f1106bc

    invoke-virtual {v4, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 10
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v12, 0x7f1106b8

    invoke-virtual {v7, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 11
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    if-eqz v6, :cond_7

    .line 12
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v13, 0x7f1106ba

    invoke-virtual {v6, v13}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v13, "context.resources.getStr\u2026rm_to_enable_low_latency)"

    invoke-static {v6, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v12, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    if-eqz v8, :cond_8

    .line 13
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v8, 0x7f1106bb

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v8, "context.resources.getStr\u2026e_confirm_to_enable_memc)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v12, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    if-eqz v9, :cond_9

    .line 14
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v8, 0x7f1106b9

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v8, "context.resources.getStr\u2026m_to_enable_high_refresh)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v12, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    if-eqz v10, :cond_a

    .line 15
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v8, 0x7f1106b6

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v8, "context.resources.getStr\u2026e_confirm_to_enable_aisr)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v12, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    if-eqz v11, :cond_b

    .line 16
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v8, 0x7f1106b7

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v8, "context.resources.getStr\u2026rm_to_enable_colorful_at)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v12, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 17
    :cond_b
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_c

    goto :goto_6

    :cond_c
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x3e

    const/16 v20, 0x0

    const-string v13, ", "

    invoke-static/range {v12 .. v20}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_d
    :goto_6
    const-string v4, "msg"

    .line 18
    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Lcom/jmgo/setting/widget/CommonDialog;->setMessage(Ljava/lang/String;)V

    .line 19
    new-instance v4, Lcom/jmgo/setting/utils/SystemUtil$showVrr2ThreeDTipsDialog$1$1;

    invoke-direct {v4, v1, v0, v3, v2}, Lcom/jmgo/setting/utils/SystemUtil$showVrr2ThreeDTipsDialog$1$1;-><init>(Lkotlin/jvm/functions/Function0;Landroid/content/Context;Lcom/jmgo/setting/widget/CommonDialog;Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {v3, v4}, Lcom/jmgo/setting/widget/CommonDialog;->setDialogClickListen(Lcom/jmgo/setting/widget/CommonDialog$DialogClickListen;)Lcom/jmgo/setting/widget/CommonDialog;

    .line 20
    invoke-virtual {v3}, Lcom/jmgo/setting/widget/CommonDialog;->show()V

    return-void
.end method
