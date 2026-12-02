.class public final Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;
.super Lcom/jmgo/setting/module/ModuleView;
.source "HdrDynamicMapCfg.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0016J\u0008\u0010\u000e\u001a\u00020\u000fH\u0016J\u0010\u0010\u0010\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u000bH\u0016J\u0010\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u0013H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;",
        "Lcom/jmgo/setting/module/ModuleView;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "mainScope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "screenGain",
        "Lcom/jmgo/setting/widget/ConfigItem;",
        "screenSize",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "onStart",
        "",
        "onViewCreated",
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
.field public static final Companion:Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "DynamicMapCfg"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# instance fields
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


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;->Companion:Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$Companion;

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

    .line 1
    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/ModuleView;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-static {}, Lkotlinx/coroutines/CoroutineScopeKt;->MainScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;->mainScope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method public static synthetic a(Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;Lcom/jmgo/setting/data/video/brightness/BrightnessBean;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;->registerObserve$lambda-0(Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;Lcom/jmgo/setting/data/video/brightness/BrightnessBean;)V

    return-void
.end method

.method public static final synthetic access$getScreenGain$p(Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;)Lcom/jmgo/setting/widget/ConfigItem;
    .locals 0

    iget-object p0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;->screenGain:Lcom/jmgo/setting/widget/ConfigItem;

    return-object p0
.end method

.method public static final synthetic access$getScreenSize$p(Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;)Lcom/jmgo/setting/widget/ConfigItem;
    .locals 0

    iget-object p0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;->screenSize:Lcom/jmgo/setting/widget/ConfigItem;

    return-object p0
.end method

.method private static final registerObserve$lambda-0(Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;Lcom/jmgo/setting/data/video/brightness/BrightnessBean;)V
    .locals 7

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;->mainScope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    new-instance v4, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;Lcom/jmgo/setting/data/video/brightness/BrightnessBean;Lkotlin/coroutines/Continuation;)V

    const/4 v3, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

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

    const v0, 0x7f0d01c3

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const-string v0, "inflater.inflate(R.layou\u2026ynamic_mapping_cfg, null)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public onStart()V
    .locals 0

    invoke-super {p0}, Lcom/jmgo/setting/module/ModuleView;->onStart()V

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

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f11086d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0a0302

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.jmgo.setting.widget.ConfigItem"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;->screenSize:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0301

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;->screenGain:Lcom/jmgo/setting/widget/ConfigItem;

    .line 5
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;->screenSize:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz p1, :cond_0

    new-instance v0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$onViewCreated$1;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$onViewCreated$1;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;)V

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 6
    :cond_0
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;->screenSize:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const v0, 0x7f110871

    invoke-static {p1, v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    .line 7
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;->screenGain:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz p1, :cond_1

    new-instance v0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$onViewCreated$2;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$onViewCreated$2;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;)V

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 8
    :cond_1
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;->screenGain:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const v0, 0x7f11086f

    invoke-static {p1, v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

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

    new-instance v1, Lcom/jmgo/setting/module/video/advanced/brightness/Stock_f;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/module/video/advanced/brightness/Stock_f;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;)V

    invoke-virtual {v0, p1, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method
