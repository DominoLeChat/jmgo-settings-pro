.class public final Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;
.super Lcom/jmgo/setting/module/ModuleView;
.source "PictureBrightSettingsCfg.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u0000 \u00192\u00020\u0001:\u0001\u0019B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0016J\u0010\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0011H\u0016J\u0010\u0010\u0017\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0018H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;",
        "Lcom/jmgo/setting/module/ModuleView;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "aiDynamicBlack",
        "Lcom/jmgo/setting/widget/ConfigItem;",
        "aiPartitionContrast",
        "black_level",
        "darkDetailEnhance",
        "dolby",
        "dynamic_contrast",
        "gamma",
        "hdr_map",
        "local_contrast",
        "static_contrast",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "onViewCreated",
        "",
        "view",
        "registerObserve",
        "Landroidx/lifecycle/LifecycleOwner;",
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
.field public static final Companion:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final options:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final supportScreenParams:Z


# instance fields
.field private aiDynamicBlack:Lcom/jmgo/setting/widget/ConfigItem;

.field private aiPartitionContrast:Lcom/jmgo/setting/widget/ConfigItem;

.field private black_level:Lcom/jmgo/setting/widget/ConfigItem;

.field private darkDetailEnhance:Lcom/jmgo/setting/widget/ConfigItem;

.field private dolby:Lcom/jmgo/setting/widget/ConfigItem;

.field private dynamic_contrast:Lcom/jmgo/setting/widget/ConfigItem;

.field private gamma:Lcom/jmgo/setting/widget/ConfigItem;

.field private hdr_map:Lcom/jmgo/setting/widget/ConfigItem;

.field private local_contrast:Lcom/jmgo/setting/widget/ConfigItem;

.field private static_contrast:Lcom/jmgo/setting/widget/ConfigItem;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->Companion:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$Companion;

    .line 1
    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseBrightnessSettingsOptions()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->options:Ljava/lang/String;

    const-string v2, "sp"

    const/4 v3, 0x0

    const/4 v4, 0x2

    .line 2
    invoke-static {v0, v2, v3, v4, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->supportScreenParams:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/ModuleView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic a(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->registerObserve$lambda-1(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V

    return-void
.end method

.method public static final synthetic access$getAiDynamicBlack$p(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)Lcom/jmgo/setting/widget/ConfigItem;
    .locals 0

    iget-object p0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->aiDynamicBlack:Lcom/jmgo/setting/widget/ConfigItem;

    return-object p0
.end method

.method public static final synthetic access$getOptions$cp()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->options:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getSupportScreenParams$cp()Z
    .locals 1

    sget-boolean v0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->supportScreenParams:Z

    return v0
.end method

.method public static synthetic b(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;Lcom/jmgo/setting/data/video/brightness/BrightnessBean;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->registerObserve$lambda-0(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;Lcom/jmgo/setting/data/video/brightness/BrightnessBean;)V

    return-void
.end method

.method private static final registerObserve$lambda-0(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;Lcom/jmgo/setting/data/video/brightness/BrightnessBean;)V
    .locals 11

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->black_level:Lcom/jmgo/setting/widget/ConfigItem;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "black_level"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getBlackLevel()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->static_contrast:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_1

    const-string v0, "static_contrast"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getStaticContrast()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->dynamic_contrast:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_2

    const-string v0, "dynamic_contrast"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_2
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getDynamicContrast()I

    move-result v3

    const v4, 0x7f11077d

    const v5, 0x7f11077f

    const v6, 0x7f11077e

    const v7, 0x7f110780

    const/4 v8, 0x3

    const/4 v9, 0x2

    const/4 v10, 0x1

    if-eqz v3, :cond_6

    if-eq v3, v10, :cond_5

    if-eq v3, v9, :cond_4

    if-eq v3, v8, :cond_3

    goto :goto_0

    :cond_3
    const v3, 0x7f11077d

    goto :goto_1

    :cond_4
    const v3, 0x7f11077f

    goto :goto_1

    :cond_5
    const v3, 0x7f11077e

    goto :goto_1

    :cond_6
    :goto_0
    const v3, 0x7f110780

    :goto_1
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    .line 4
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->local_contrast:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_7

    const-string v0, "local_contrast"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_7
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getLocalContrast()I

    move-result v3

    if-eqz v3, :cond_a

    if-eq v3, v10, :cond_9

    if-eq v3, v9, :cond_8

    if-eq v3, v8, :cond_b

    goto :goto_2

    :cond_8
    const v4, 0x7f11077f

    goto :goto_3

    :cond_9
    const v4, 0x7f11077e

    goto :goto_3

    :cond_a
    :goto_2
    const v4, 0x7f110780

    :cond_b
    :goto_3
    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    .line 5
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->gamma:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_c

    const-string v0, "gamma"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_c
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getGamma()I

    move-result v3

    const v4, 0x7f11076e

    if-eq v3, v10, :cond_e

    if-eq v3, v9, :cond_f

    if-eq v3, v8, :cond_d

    goto :goto_4

    :cond_d
    const v4, 0x7f11076c

    goto :goto_4

    :cond_e
    const v4, 0x7f11076d

    :cond_f
    :goto_4
    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    .line 6
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->hdr_map:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_10

    const-string v0, "hdr_map"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_10
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getHdrToneMapping()I

    move-result v3

    if-eq v3, v10, :cond_13

    if-eq v3, v9, :cond_11

    const v3, 0x7f1101a0

    goto :goto_5

    .line 7
    :cond_11
    sget-object v3, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMappingCfg;->Companion:Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMappingCfg$Companion;

    invoke-virtual {v3}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMappingCfg$Companion;->getHDR_TMO()Z

    move-result v3

    if-eqz v3, :cond_12

    const v3, 0x7f11019d

    goto :goto_5

    :cond_12
    const v3, 0x7f11019e

    goto :goto_5

    :cond_13
    const v3, 0x7f11019f

    .line 8
    :goto_5
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    .line 9
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->aiDynamicBlack:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_14

    const-string v0, "aiDynamicBlack"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_14
    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getDynamicBlack()I

    move-result v2

    if-ne v2, v10, :cond_15

    const/4 v2, 0x1

    goto :goto_6

    :cond_15
    const/4 v2, 0x0

    :goto_6
    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    .line 10
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->darkDetailEnhance:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_16

    const-string v0, "darkDetailEnhance"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_16
    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getDarkDetailEnhance()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    .line 11
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->aiPartitionContrast:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_17

    const-string v0, "aiPartitionContrast"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_7

    :cond_17
    move-object v1, v0

    :goto_7
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getAiPartitionContrast()I

    move-result p1

    const v0, 0x7f110053

    if-eqz p1, :cond_1b

    if-eq p1, v10, :cond_1a

    if-eq p1, v9, :cond_19

    if-eq p1, v8, :cond_18

    goto :goto_8

    :cond_18
    const v0, 0x7f110050

    goto :goto_8

    :cond_19
    const v0, 0x7f110052

    goto :goto_8

    :cond_1a
    const v0, 0x7f110051

    :cond_1b
    :goto_8
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    return-void
.end method

.method private static final registerObserve$lambda-1(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V
    .locals 4

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->getPictureMode()Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    move-result-object p1

    sget-object v0, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;->OFFICE:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 2
    :goto_0
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->local_contrast:Lcom/jmgo/setting/widget/ConfigItem;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    const-string v0, "local_contrast"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_1
    xor-int/lit8 v3, p1, 0x1

    invoke-virtual {v0, v3}, Lcom/jmgo/setting/widget/ConfigItem;->setFocusable(Z)V

    .line 3
    iget-object p0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->dynamic_contrast:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p0, :cond_2

    const-string p0, "dynamic_contrast"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    move-object v2, p0

    :goto_1
    xor-int/lit8 p0, p1, 0x1

    invoke-virtual {v2, p0}, Lcom/jmgo/setting/widget/ConfigItem;->setFocusable(Z)V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 2
    .param p1    # Landroid/view/LayoutInflater;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, "inflater"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0d011a

    const/4 v1, 0x0

    .line 1
    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0a046e

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.jmgo.setting.widget.ConfigItem"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->aiDynamicBlack:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0471

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->darkDetailEnhance:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0470

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->black_level:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a046f

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->aiPartitionContrast:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0477

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->static_contrast:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0472

    .line 7
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->dynamic_contrast:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0475

    .line 8
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->local_contrast:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0473

    .line 9
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->gamma:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0474

    .line 10
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->hdr_map:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0936

    .line 11
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->dolby:Lcom/jmgo/setting/widget/ConfigItem;

    const-string v0, "view"

    .line 12
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;)V
    .locals 3
    .param p1    # Landroid/view/View;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0a045b

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1104a6

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->aiDynamicBlack:Lcom/jmgo/setting/widget/ConfigItem;

    const-string v0, "aiDynamicBlack"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_0
    new-instance v2, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$1;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$1;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)V

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setOnToggleChanged(Lkotlin/jvm/functions/Function2;)V

    .line 4
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->aiDynamicBlack:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_1

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_1
    const v0, 0x7f1104cf

    invoke-static {p1, v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    .line 5
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->darkDetailEnhance:Lcom/jmgo/setting/widget/ConfigItem;

    const-string v0, "darkDetailEnhance"

    if-nez p1, :cond_2

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_2
    new-instance v2, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$2;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$2;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)V

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 6
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->darkDetailEnhance:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_3

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_3
    const v0, 0x7f1104cb

    invoke-static {p1, v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    .line 7
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->black_level:Lcom/jmgo/setting/widget/ConfigItem;

    const-string v0, "black_level"

    if-nez p1, :cond_4

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_4
    new-instance v2, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$3;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$3;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)V

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 8
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->black_level:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_5

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_5
    const v0, 0x7f110455

    invoke-static {p1, v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    .line 9
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->aiPartitionContrast:Lcom/jmgo/setting/widget/ConfigItem;

    const-string v0, "aiPartitionContrast"

    if-nez p1, :cond_6

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_6
    new-instance v2, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$4;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$4;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)V

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 10
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->aiPartitionContrast:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_7

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_7
    const v0, 0x7f1104c9

    invoke-static {p1, v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    .line 11
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->static_contrast:Lcom/jmgo/setting/widget/ConfigItem;

    const-string v0, "static_contrast"

    if-nez p1, :cond_8

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_8
    new-instance v2, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$5;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$5;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)V

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 12
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->static_contrast:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_9

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_9
    const v0, 0x7f110461

    invoke-static {p1, v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    .line 13
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->dynamic_contrast:Lcom/jmgo/setting/widget/ConfigItem;

    const-string v0, "dynamic_contrast"

    if-nez p1, :cond_a

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_a
    new-instance v2, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$6;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$6;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)V

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 14
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->dynamic_contrast:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_b

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_b
    const v0, 0x7f110459

    invoke-static {p1, v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    .line 15
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->local_contrast:Lcom/jmgo/setting/widget/ConfigItem;

    const-string v0, "local_contrast"

    if-nez p1, :cond_c

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_c
    new-instance v2, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$7;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$7;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)V

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 16
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->local_contrast:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_d

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_d
    const v0, 0x7f11045f

    invoke-static {p1, v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    .line 17
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->gamma:Lcom/jmgo/setting/widget/ConfigItem;

    const-string v0, "gamma"

    if-nez p1, :cond_e

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_e
    new-instance v2, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$8;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$8;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)V

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 18
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->gamma:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_f

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_f
    const v0, 0x7f11045b

    invoke-static {p1, v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    .line 19
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->hdr_map:Lcom/jmgo/setting/widget/ConfigItem;

    const-string v0, "hdr_map"

    if-nez p1, :cond_10

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_10
    new-instance v2, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$9;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$9;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)V

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 20
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->hdr_map:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_11

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_11
    const v0, 0x7f11045d

    invoke-static {p1, v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    .line 21
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->dolby:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_12

    const-string p1, "dolby"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_12
    move-object v1, p1

    :goto_0
    new-instance p1, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$10;

    invoke-direct {p1, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$10;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)V

    invoke-virtual {v1, p1}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public registerObserve(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 5
    .param p1    # Landroidx/lifecycle/LifecycleOwner;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-super {p0, p1}, Lcom/jmgo/setting/module/ModuleView;->registerObserve(Landroidx/lifecycle/LifecycleOwner;)V

    .line 2
    sget-object v0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->options:Ljava/lang/String;

    const-string v1, "aiBlack"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/module/video/VideoPage;->Companion:Lcom/jmgo/setting/module/video/VideoPage$Companion;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/video/VideoPage$Companion;->getHasAIBlack2()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 3
    :cond_0
    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->aiDynamicBlack:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v1, :cond_1

    const-string v1, "aiDynamicBlack"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v4

    :cond_1
    invoke-static {v1}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    :cond_2
    const-string v1, "darkEnhance"

    .line 4
    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 5
    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->darkDetailEnhance:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v1, :cond_3

    const-string v1, "darkDetailEnhance"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v4

    :cond_3
    invoke-static {v1}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    :cond_4
    const-string v1, "aiContrast"

    .line 6
    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 7
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->aiPartitionContrast:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_5

    const-string v0, "aiPartitionContrast"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v4

    :cond_5
    invoke-static {v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    .line 8
    :cond_6
    sget-boolean v0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->supportScreenParams:Z

    if-nez v0, :cond_8

    .line 9
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->dolby:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_7

    const-string v0, "dolby"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_7
    move-object v4, v0

    :goto_0
    invoke-static {v4}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    .line 10
    :cond_8
    sget-object v0, Lcom/jmgo/setting/data/video/brightness/BrightnessData;->Companion:Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/BrightnessData;

    move-result-object v0

    new-instance v1, Lcom/jmgo/setting/module/video/advanced/brightness/k;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/k;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)V

    invoke-virtual {v0, p1, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 11
    sget-object v0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object v0

    new-instance v1, Lcom/jmgo/setting/module/video/advanced/brightness/Stock_j;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/Stock_j;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)V

    invoke-virtual {v0, p1, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method
