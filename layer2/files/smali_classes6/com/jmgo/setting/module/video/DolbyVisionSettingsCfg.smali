.class public final Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;
.super Lcom/jmgo/setting/module/ModuleView;
.source "DolbyVisionSettingsCfg.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0008\u0010\u000f\u001a\u00020\u0010H\u0002J\u0010\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0016J\u0008\u0010\u0015\u001a\u00020\u0010H\u0016J\u0010\u0010\u0016\u001a\u00020\u00102\u0006\u0010\u0017\u001a\u00020\u0012H\u0016J\u0010\u0010\u0018\u001a\u00020\u00102\u0006\u0010\u0017\u001a\u00020\u0019H\u0016R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;",
        "Lcom/jmgo/setting/module/ModuleView;",
        "context",
        "Landroid/content/Context;",
        "source",
        "",
        "(Landroid/content/Context;I)V",
        "globalDinmming",
        "Lcom/jmgo/setting/widget/ConfigItem;",
        "mainScope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "screenGain",
        "screenSize",
        "titleTv",
        "Landroid/widget/TextView;",
        "checkSupport",
        "",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "onStart",
        "onViewCreated",
        "view",
        "registerObserve",
        "Landroidx/lifecycle/LifecycleOwner;",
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
.field private globalDinmming:Lcom/jmgo/setting/widget/ConfigItem;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private final mainScope:Lkotlinx/coroutines/CoroutineScope;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private screenGain:Lcom/jmgo/setting/widget/ConfigItem;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private screenSize:Lcom/jmgo/setting/widget/ConfigItem;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private final source:I

.field private titleTv:Landroid/widget/TextView;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/ModuleView;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->source:I

    .line 2
    invoke-static {}, Lkotlinx/coroutines/CoroutineScopeKt;->MainScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->mainScope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x1

    .line 3
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public static synthetic a(Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->registerObserve$lambda-0(Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V

    return-void
.end method

.method public static final synthetic access$getSource$p(Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;)I
    .locals 0

    iget p0, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->source:I

    return p0
.end method

.method private final checkSupport()V
    .locals 1

    .line 1
    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseSupportGlobalDimming()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->globalDinmming:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private static final registerObserve$lambda-0(Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V
    .locals 12

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->getScreenParam()Ljava/lang/String;

    move-result-object v0

    .line 2
    iget-object v7, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->screenSize:Lcom/jmgo/setting/widget/ConfigItem;

    const-string v8, ":"

    if-nez v7, :cond_0

    goto :goto_0

    :cond_0
    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    move-object v1, v0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v7, v1}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    .line 3
    :goto_0
    iget-object v7, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->screenGain:Lcom/jmgo/setting/widget/ConfigItem;

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-nez v7, :cond_1

    goto :goto_1

    :cond_1
    new-array v11, v10, [Ljava/lang/Object;

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    move-object v1, v0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v11, v9

    invoke-static {v11, v10}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%.1f"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "format(this, *args)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    .line 4
    :goto_1
    iget-object p0, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->globalDinmming:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->getGlobalDimming()I

    move-result p1

    if-ne p1, v10, :cond_3

    const/4 v9, 0x1

    :cond_3
    invoke-virtual {p0, v9}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    :goto_2
    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 3
    .param p1    # Landroid/view/LayoutInflater;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, "inflater"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0d0076

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string v0, "inflater.inflate(R.layou\u2026ettings_cfg, null, false)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public onStart()V
    .locals 3

    .line 1
    invoke-super {p0}, Lcom/jmgo/setting/module/ModuleView;->onStart()V

    .line 2
    iget v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->source:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 3
    iget-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->titleTv:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f11027d

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4
    :goto_0
    iget-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->screenSize:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const v1, 0x7f1104d8

    invoke-static {v0, v1}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    .line 5
    iget-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->screenGain:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const v1, 0x7f1104d7

    invoke-static {v0, v1}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    goto :goto_3

    .line 6
    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->screenGain:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f110867

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget/ConfigItem;->setMTitleString(Ljava/lang/CharSequence;)V

    .line 7
    :goto_1
    iget-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->titleTv:Landroid/widget/TextView;

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f110874

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8
    :goto_2
    iget-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->screenSize:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const v1, 0x7f110871

    invoke-static {v0, v1}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    .line 9
    iget-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->screenGain:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const v1, 0x7f110868

    invoke-static {v0, v1}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    :goto_3
    return-void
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

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->titleTv:Landroid/widget/TextView;

    const v0, 0x7f0a0302

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.jmgo.setting.widget.ConfigItem"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->screenSize:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz v0, :cond_0

    .line 3
    new-instance v2, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg$onViewCreated$1;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg$onViewCreated$1;-><init>(Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;)V

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    :cond_0
    const v0, 0x7f0a0301

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->screenGain:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz v0, :cond_1

    .line 5
    new-instance v2, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg$onViewCreated$2;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg$onViewCreated$2;-><init>(Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;)V

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    :cond_1
    const v0, 0x7f0a0932

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object p1, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->globalDinmming:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz p1, :cond_2

    .line 7
    new-instance v0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg$onViewCreated$3;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg$onViewCreated$3;-><init>(Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;)V

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setOnToggleChanged(Lkotlin/jvm/functions/Function2;)V

    .line 8
    :cond_2
    iget-object p1, p0, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->globalDinmming:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const v0, 0x7f110865

    invoke-static {p1, v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    .line 9
    invoke-direct {p0}, Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;->checkSupport()V

    return-void
.end method

.method public registerObserve(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 2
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

    move-result-object v0

    new-instance v1, Lcom/jmgo/setting/module/video/n;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/module/video/n;-><init>(Lcom/jmgo/setting/module/video/DolbyVisionSettingsCfg;)V

    invoke-virtual {v0, p1, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method
