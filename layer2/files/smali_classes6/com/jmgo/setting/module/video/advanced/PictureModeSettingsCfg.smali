.class public final Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;
.super Lcom/jmgo/setting/module/ModuleView;
.source "PictureModeSettingsCfg.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016J\u0010\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\rH\u0016J\u0010\u0010\u0013\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0014H\u0016J\u0008\u0010\u0015\u001a\u00020\u0011H\u0002J\u0008\u0010\u0016\u001a\u00020\u0011H\u0002J\u0008\u0010\u0017\u001a\u00020\u0011H\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;",
        "Lcom/jmgo/setting/module/ModuleView;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "antiRainbowMoire",
        "Lcom/jmgo/setting/widget/ConfigItem;",
        "antiRainbowMoire120Hz",
        "picture_brightness",
        "picture_color",
        "picture_reset",
        "picture_sharpness",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "onViewCreated",
        "",
        "view",
        "registerObserve",
        "Landroidx/lifecycle/LifecycleOwner;",
        "setAntiRainbowMoireFocusable",
        "setBrightnessPopString",
        "setSharpnessPopString",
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
.field private antiRainbowMoire:Lcom/jmgo/setting/widget/ConfigItem;

.field private antiRainbowMoire120Hz:Lcom/jmgo/setting/widget/ConfigItem;

.field private picture_brightness:Lcom/jmgo/setting/widget/ConfigItem;

.field private picture_color:Lcom/jmgo/setting/widget/ConfigItem;

.field private picture_reset:Lcom/jmgo/setting/widget/ConfigItem;

.field private picture_sharpness:Lcom/jmgo/setting/widget/ConfigItem;


# direct methods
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

.method public static synthetic a(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->registerObserve$lambda-1(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V

    return-void
.end method

.method public static synthetic b(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->registerObserve$lambda-0(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V

    return-void
.end method

.method private static final registerObserve$lambda-0(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V
    .locals 4

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->getPictureMode()Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    move-result-object v0

    sget-object v1, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;->USER1:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    const-string v2, "picture_reset"

    const/4 v3, 0x0

    if-ne v0, v1, :cond_1

    .line 2
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->picture_reset:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_0
    invoke-static {v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    goto :goto_0

    .line 3
    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->picture_reset:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_2
    invoke-static {v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->show(Landroid/view/View;)V

    .line 4
    :goto_0
    iget-object p0, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->picture_sharpness:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p0, :cond_3

    const-string p0, "picture_sharpness"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    move-object v3, p0

    :goto_1
    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->getPictureMode()Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    move-result-object p0

    sget-object p1, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;->OFFICE:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    if-eq p0, p1, :cond_4

    const/4 p0, 0x1

    goto :goto_2

    :cond_4
    const/4 p0, 0x0

    :goto_2
    invoke-virtual {v3, p0}, Lcom/jmgo/setting/widget/ConfigItem;->setFocusable(Z)V

    return-void
.end method

.method private static final registerObserve$lambda-1(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->antiRainbowMoire:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_0

    const-string v0, "antiRainbowMoire"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->getAntiRainbowMoire()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    .line 2
    invoke-direct {p0}, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->setAntiRainbowMoireFocusable()V

    return-void
.end method

.method private final setAntiRainbowMoireFocusable()V
    .locals 8

    .line 1
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getPictureMode()Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    move-result-object v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setAntiRainbowMoireFocusable currentPictureMode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VideoPage"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    sget-object v1, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;->OFFICEOVERLAP:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v0, v1, :cond_0

    .line 4
    sget-object v1, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;->STANDARDOVERLAP:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 5
    :goto_0
    sget-object v1, Lcom/jmgo/setting/module/video/VideoPage;->Companion:Lcom/jmgo/setting/module/video/VideoPage$Companion;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/video/VideoPage$Companion;->getHasAIBlack2()Z

    move-result v1

    const/4 v5, 0x0

    if-eqz v1, :cond_4

    .line 6
    sget-object v1, Lcom/jmgo/setting/data/video/brightness/BrightnessData;->Companion:Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/BrightnessData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getDynamicBlack()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v5

    .line 7
    :goto_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "setAntiRainbowMoireFocusable aiBlack2 = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_3

    if-nez v1, :cond_2

    goto :goto_2

    .line 8
    :cond_2
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, v4, :cond_3

    :goto_2
    const/4 v3, 0x1

    :cond_3
    move v0, v3

    .line 9
    :cond_4
    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->antiRainbowMoire:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v1, :cond_5

    const-string v1, "antiRainbowMoire"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v5

    :cond_5
    invoke-virtual {v1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setFocusable(Z)V

    .line 10
    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->antiRainbowMoire120Hz:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v1, :cond_6

    const-string v1, "antiRainbowMoire120Hz"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_3

    :cond_6
    move-object v5, v1

    :goto_3
    invoke-virtual {v5, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setFocusable(Z)V

    return-void
.end method

.method private final setBrightnessPopString()V
    .locals 9

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2
    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseBrightnessSettingsOptions()Ljava/lang/String;

    move-result-object v1

    const-string v2, "aiBlack"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    .line 3
    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    const-string v6, "\n"

    const-string v7, "\u2022 "

    if-eqz v2, :cond_0

    sget-object v2, Lcom/jmgo/setting/module/video/VideoPage;->Companion:Lcom/jmgo/setting/module/video/VideoPage$Companion;

    invoke-virtual {v2}, Lcom/jmgo/setting/module/video/VideoPage$Companion;->getHasAIBlack2()Z

    move-result v2

    if-nez v2, :cond_0

    .line 4
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    const v8, 0x7f110457

    invoke-virtual {v2, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    const-string v2, "darkEnhance"

    .line 7
    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 8
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    const v8, 0x7f110456

    invoke-virtual {v2, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 10
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    :cond_1
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    const v8, 0x7f110454

    invoke-virtual {v2, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "aiContrast"

    .line 14
    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 15
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f110453

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    :cond_2
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f1104a7

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    sget-object v1, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->Companion:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$Companion;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$Companion;->getSupportScreenParams()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 20
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f110874

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    :cond_3
    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->picture_brightness:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v1, :cond_4

    const-string v1, "picture_brightness"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    move-object v5, v1

    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "popString.toString()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method private final setSharpnessPopString()V
    .locals 7

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2
    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parsePictureSharpness()Ljava/lang/String;

    move-result-object v1

    const-string v2, "sharpness"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    .line 3
    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 4
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    const v6, 0x7f1104b1

    invoke-virtual {v2, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    const-string v2, "rnr"

    .line 5
    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 6
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    const v6, 0x7f1104b0

    invoke-virtual {v2, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const-string v2, "mepg"

    .line 7
    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 8
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    const v6, 0x7f1104af

    invoke-virtual {v2, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const-string v2, "decontour"

    .line 9
    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 10
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f1104ae

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    const-string v1, "\n"

    .line 11
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_4

    .line 12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "this.deleteCharAt(index)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    :cond_4
    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->picture_sharpness:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v1, :cond_5

    const-string v1, "picture_sharpness"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    move-object v5, v1

    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "popString.toString()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;Ljava/lang/String;)V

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

    const v0, 0x7f0d011f

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const-string v0, "inflater.inflate(R.layout.picture_setting, null)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;)V
    .locals 4
    .param p1    # Landroid/view/View;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0a045b

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f110490

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0a046d

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.jmgo.setting.widget.ConfigItem"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->picture_brightness:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0478

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->picture_color:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0493

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->picture_sharpness:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0491

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->picture_reset:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a046c

    .line 7
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->antiRainbowMoire:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0935

    .line 8
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->antiRainbowMoire120Hz:Lcom/jmgo/setting/widget/ConfigItem;

    .line 9
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->picture_color:Lcom/jmgo/setting/widget/ConfigItem;

    const-string v0, "picture_color"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_0
    const v2, 0x7f1104a9

    invoke-static {p1, v2}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    .line 10
    invoke-direct {p0}, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->setBrightnessPopString()V

    .line 11
    invoke-direct {p0}, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->setSharpnessPopString()V

    .line 12
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->picture_brightness:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_1

    const-string p1, "picture_brightness"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_1
    new-instance v2, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$1;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$1;-><init>(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;)V

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 13
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->picture_color:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_2

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_2
    new-instance v0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$2;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$2;-><init>(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;)V

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 14
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->picture_sharpness:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_3

    const-string p1, "picture_sharpness"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_3
    new-instance v0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$3;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$3;-><init>(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;)V

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 15
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->picture_reset:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_4

    const-string p1, "picture_reset"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_4
    new-instance v0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4;-><init>(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;)V

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 16
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->antiRainbowMoire:Lcom/jmgo/setting/widget/ConfigItem;

    const-string v0, "antiRainbowMoire"

    if-nez p1, :cond_5

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_5
    new-instance v2, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$5;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$5;-><init>(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;)V

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setOnToggleChanged(Lkotlin/jvm/functions/Function2;)V

    .line 17
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->antiRainbowMoire120Hz:Lcom/jmgo/setting/widget/ConfigItem;

    const-string v2, "antiRainbowMoire120Hz"

    if-nez p1, :cond_6

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_6
    new-instance v3, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$6;

    invoke-direct {v3, p0}, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$6;-><init>(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;)V

    invoke-virtual {p1, v3}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 18
    sget-object p1, Lcom/jmgo/setting/module/video/VideoPage;->Companion:Lcom/jmgo/setting/module/video/VideoPage$Companion;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/video/VideoPage$Companion;->getHasAntiRainbowMoire()Z

    move-result p1

    if-eqz p1, :cond_c

    .line 19
    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseAntiRainbowMoireUse120hz()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 20
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->antiRainbowMoire:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_7

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_7
    invoke-static {p1}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    .line 21
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->antiRainbowMoire120Hz:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_8

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_8
    move-object v1, p1

    :goto_0
    invoke-static {v1}, Lcom/jmgo/setting/widget/ConfigItemKt;->show(Landroid/view/View;)V

    goto :goto_3

    .line 22
    :cond_9
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->antiRainbowMoire:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_a

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_a
    invoke-static {p1}, Lcom/jmgo/setting/widget/ConfigItemKt;->show(Landroid/view/View;)V

    .line 23
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->antiRainbowMoire120Hz:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_b

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_b
    move-object v1, p1

    :goto_1
    invoke-static {v1}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    goto :goto_3

    .line 24
    :cond_c
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->antiRainbowMoire:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_d

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_d
    invoke-static {p1}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    .line 25
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->antiRainbowMoire120Hz:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_e

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_e
    move-object v1, p1

    :goto_2
    invoke-static {v1}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    :goto_3
    return-void
.end method

.method public registerObserve(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 3
    .param p1    # Landroidx/lifecycle/LifecycleOwner;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-super {p0, p1}, Lcom/jmgo/setting/module/ModuleView;->registerObserve(Landroidx/lifecycle/LifecycleOwner;)V

    .line 2
    sget-object v0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object v1

    new-instance v2, Lcom/jmgo/setting/module/video/advanced/c;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/module/video/advanced/c;-><init>(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;)V

    invoke-virtual {v1, p1, v2}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 3
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object v0

    new-instance v1, Lcom/jmgo/setting/module/video/advanced/Stock_b;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/module/video/advanced/Stock_b;-><init>(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;)V

    invoke-virtual {v0, p1, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method
