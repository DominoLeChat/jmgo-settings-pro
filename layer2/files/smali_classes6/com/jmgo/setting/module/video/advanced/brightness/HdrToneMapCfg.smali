.class public final Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;
.super Lcom/jmgo/setting/module/ModuleView;
.source "HdrToneMapCfg.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u0000 \u00122\u00020\u0001:\u0001\u0012B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0016J\u0010\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\nH\u0016J\u0010\u0010\u0010\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0011H\u0016R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;",
        "Lcom/jmgo/setting/module/ModuleView;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "hdrDynamicMapping",
        "Lcom/jmgo/setting/widget/ConfigItem;",
        "hdrToneMapGroup",
        "Lcom/jmgo/setting/widget/ConfigLinearLayout;",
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
.field public static final Companion:Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final GROUP:Ljava/lang/String; = "harToneMap"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "HdrToneMapCfg"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# instance fields
.field private hdrDynamicMapping:Lcom/jmgo/setting/widget/ConfigItem;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private hdrToneMapGroup:Lcom/jmgo/setting/widget/ConfigLinearLayout;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;->Companion:Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg$Companion;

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

.method public static synthetic a(Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;Lcom/jmgo/setting/data/video/brightness/BrightnessBean;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;->registerObserve$lambda-1(Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;Lcom/jmgo/setting/data/video/brightness/BrightnessBean;)V

    return-void
.end method

.method private static final registerObserve$lambda-1(Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;Lcom/jmgo/setting/data/video/brightness/BrightnessBean;)V
    .locals 5

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_5

    .line 1
    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getHdrToneMapping()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    if-eq v0, v1, :cond_0

    const v0, 0x7f0a0930

    goto :goto_0

    :cond_0
    const v0, 0x7f0a092e

    goto :goto_0

    :cond_1
    const v0, 0x7f0a092f

    .line 2
    :goto_0
    iget-object v3, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;->hdrToneMapGroup:Lcom/jmgo/setting/widget/ConfigLinearLayout;

    if-eqz v3, :cond_2

    const-string v4, "harToneMap"

    invoke-virtual {v3, v4, v0}, Lcom/jmgo/setting/widget/ConfigLinearLayout;->setGroupChecked(Ljava/lang/String;I)V

    .line 3
    :cond_2
    iget-object p0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;->hdrDynamicMapping:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p0, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getHdrToneMapping()I

    move-result p1

    if-ne p1, v1, :cond_4

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {p0, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setFocusable(Z)V

    :cond_5
    :goto_2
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

    const v0, 0x7f0d01c4

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const-string v0, "inflater.inflate(R.layout.hdr_tone_map_cfg, null)"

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

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f11045c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0a092b

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.jmgo.setting.widget.ConfigLinearLayout"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigLinearLayout;

    .line 4
    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;->hdrToneMapGroup:Lcom/jmgo/setting/widget/ConfigLinearLayout;

    if-eqz v0, :cond_0

    .line 5
    new-instance v1, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg$onViewCreated$1;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg$onViewCreated$1;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;)V

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget/ConfigLinearLayout;->setOnRadioCheckListener(Lkotlin/jvm/functions/Function3;)V

    :cond_0
    const v0, 0x7f0a092d

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type com.jmgo.setting.widget.ConfigItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;->hdrDynamicMapping:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz p1, :cond_1

    .line 7
    new-instance v0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg$onViewCreated$2;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg$onViewCreated$2;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;)V

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    :cond_1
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
    sget-object v0, Lcom/jmgo/setting/data/video/brightness/BrightnessData;->Companion:Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/BrightnessData;

    move-result-object v0

    new-instance v1, Lcom/jmgo/setting/module/video/advanced/brightness/Stock_g;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/Stock_g;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;)V

    invoke-virtual {v0, p1, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method
