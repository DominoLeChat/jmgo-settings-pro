.class public final Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg;
.super Lcom/jmgo/setting/module/video/advanced/PictureModuleView;
.source "HdrScreenGainCfg.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 \u00192\u00020\u0001:\u0001\u0019B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0006H\u0016J\u0008\u0010\u000b\u001a\u00020\u000cH\u0016J\u0008\u0010\r\u001a\u00020\u0006H\u0016J\u0008\u0010\u000e\u001a\u00020\u0006H\u0016J\u0008\u0010\u000f\u001a\u00020\u0006H\u0016J\u0010\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0016J\u0010\u0010\u0014\u001a\u00020\t2\u0006\u0010\u0015\u001a\u00020\u0011H\u0016J\u0010\u0010\u0016\u001a\u00020\t2\u0006\u0010\u0015\u001a\u00020\u0017H\u0016J\u0008\u0010\u0018\u001a\u00020\tH\u0016R\u0012\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0007\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg;",
        "Lcom/jmgo/setting/module/video/advanced/PictureModuleView;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "enterValue",
        "",
        "Ljava/lang/Integer;",
        "changeProgressValue",
        "",
        "progress",
        "getCurrentParamName",
        "",
        "getCurrentParamValue",
        "getMin",
        "getStep",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "onPictureViewCreated",
        "view",
        "registerObserve",
        "Landroidx/lifecycle/LifecycleOwner;",
        "restoreValue",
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
.field public static final Companion:Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "ScreenSizeCfg"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# instance fields
.field private enterValue:Ljava/lang/Integer;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg;->Companion:Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg$Companion;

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

    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/video/advanced/PictureModuleView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public changeProgressValue(I)V
    .locals 6

    .line 1
    invoke-virtual {p0}, Lcom/jmgo/setting/module/video/advanced/PictureModuleView;->getValueText()Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    int-to-float v4, p1

    const/high16 v5, 0x41200000    # 10.0f

    div-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.1f"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "format(this, *args)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2
    :goto_0
    sget-object v0, Lcom/jmgo/setting/data/video/brightness/BrightnessData;->Companion:Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/BrightnessData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/brightness/BrightnessData;->setScreenGain(I)V

    return-void
.end method

.method public getCurrentParamName()Ljava/lang/String;
    .locals 1
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, "hdrScreenGain"

    return-object v0
.end method

.method public getCurrentParamValue()I
    .locals 2

    sget-object v0, Lcom/jmgo/setting/data/video/brightness/BrightnessData;->Companion:Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/BrightnessData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getScreenGain()I

    move-result v0

    return v0
.end method

.method public getMin()I
    .locals 1

    const/4 v0, 0x5

    return v0
.end method

.method public getStep()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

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

    const v0, 0x7f0d01c6

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const-string v0, "inflater.inflate(R.layou\u2026re_screen_gain_cfg, null)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public onPictureViewCreated(Landroid/view/View;)V
    .locals 5
    .param p1    # Landroid/view/View;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getSettingViewModel()Lcom/jmgo/setting/vm/SettingViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/vm/SettingViewModel;->getMainLiveData()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/vm/MainLiveData;->getData()Lcom/jmgo/setting/vm/MainData;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/vm/MainData;->setTransparent(Z)V

    const v0, 0x7f0a0541

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.widget.SeekBar"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/SeekBar;

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/module/video/advanced/PictureModuleView;->setSeekbar(Landroid/widget/SeekBar;)V

    const v0, 0x7f0a0542

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/module/video/advanced/PictureModuleView;->setValueText(Landroid/widget/TextView;)V

    .line 4
    invoke-virtual {p0}, Lcom/jmgo/setting/module/video/advanced/PictureModuleView;->getSeekbar()Landroid/widget/SeekBar;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg;->getMin()I

    move-result v0

    rsub-int/lit8 v0, v0, 0x14

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 5
    :goto_0
    invoke-virtual {p0}, Lcom/jmgo/setting/module/video/advanced/PictureModuleView;->getSeekbar()Landroid/widget/SeekBar;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setKeyProgressIncrement(I)V

    .line 6
    :goto_1
    sget-object p1, Lcom/jmgo/setting/data/video/brightness/BrightnessData;->Companion:Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/BrightnessData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getScreenGain()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    :goto_2
    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg;->enterValue:Ljava/lang/Integer;

    .line 7
    invoke-virtual {p0}, Lcom/jmgo/setting/module/video/advanced/PictureModuleView;->getSeekbar()Landroid/widget/SeekBar;

    move-result-object p1

    if-nez p1, :cond_3

    goto :goto_3

    :cond_3
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg;->enterValue:Ljava/lang/Integer;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg;->getMin()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 8
    :goto_3
    invoke-virtual {p0}, Lcom/jmgo/setting/module/video/advanced/PictureModuleView;->getValueText()Landroid/widget/TextView;

    move-result-object p1

    if-nez p1, :cond_4

    goto :goto_4

    :cond_4
    new-array v0, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg;->enterValue:Ljava/lang/Integer;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x41200000    # 10.0f

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v0, v2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%.1f"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "format(this, *args)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_4
    return-void
.end method

.method public registerObserve(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1
    .param p1    # Landroidx/lifecycle/LifecycleOwner;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/jmgo/setting/module/ModuleView;->registerObserve(Landroidx/lifecycle/LifecycleOwner;)V

    return-void
.end method

.method public restoreValue()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg;->enterValue:Ljava/lang/Integer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 2
    sget-object v1, Lcom/jmgo/setting/data/video/brightness/BrightnessData;->Companion:Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/BrightnessData;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/jmgo/setting/data/video/brightness/BrightnessData;->setScreenGain(I)V

    .line 3
    invoke-virtual {p0}, Lcom/jmgo/setting/module/video/advanced/PictureModuleView;->getSeekbar()Landroid/widget/SeekBar;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg;->enterValue:Ljava/lang/Integer;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrScreenGainCfg;->getMin()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_1
    :goto_0
    return-void
.end method
