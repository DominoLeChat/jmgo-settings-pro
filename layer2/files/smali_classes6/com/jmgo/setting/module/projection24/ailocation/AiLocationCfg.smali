.class public final Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;
.super Lcom/jmgo/setting/module/ModuleView;
.source "AiLocationCfg.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u0000 \u00122\u00020\u0001:\u0001\u0012B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\u0008\u001a\u00020\tH\u0002J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0016J\u0010\u0010\u000e\u001a\u00020\t2\u0006\u0010\u000f\u001a\u00020\u000bH\u0016J\u0010\u0010\u0010\u001a\u00020\t2\u0006\u0010\u000f\u001a\u00020\u0011H\u0016R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;",
        "Lcom/jmgo/setting/module/ModuleView;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "autoTrigger",
        "Lcom/jmgo/setting/widget/ConfigItem;",
        "locationAuto",
        "goAiLocation",
        "",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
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
.field private static final ACTION_AI_LOCATION:Ljava/lang/String; = "com.jmgo.smartalignment.vision"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static final Companion:Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final PKG_AI_LOCATION:Ljava/lang/String; = "com.jmgo.smartalignment"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "AiLocationCfg"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# instance fields
.field private autoTrigger:Lcom/jmgo/setting/widget/ConfigItem;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private locationAuto:Lcom/jmgo/setting/widget/ConfigItem;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;->Companion:Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$Companion;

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

.method public static synthetic a(Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;Lcom/jmgo/setting/data/projection/AiLocationBean;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;->registerObserve$lambda-1(Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;Lcom/jmgo/setting/data/projection/AiLocationBean;)V

    return-void
.end method

.method public static final synthetic access$goAiLocation(Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;)V
    .locals 0

    invoke-direct {p0}, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;->goAiLocation()V

    return-void
.end method

.method private final goAiLocation()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getOperator()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/vm/MainLiveData;->exit(Z)V

    .line 2
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.jmgo.smartalignment.vision"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.jmgo.smartalignment"

    .line 3
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 4
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 5
    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 6
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private static final registerObserve$lambda-1(Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;Lcom/jmgo/setting/data/projection/AiLocationBean;)V
    .locals 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;->autoTrigger:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/jmgo/setting/data/projection/AiLocationData;->Companion:Lcom/jmgo/setting/data/projection/AiLocationData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/jmgo/setting/data/projection/AiLocationData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/projection/AiLocationData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/jmgo/setting/data/projection/AiLocationBean;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/jmgo/setting/data/projection/AiLocationBean;->getAutoTrigger()I

    move-result p0

    if-ne p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    :goto_1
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

    const v0, 0x7f0d01bf

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const-string v0, "inflater.inflate(R.layout.ai_location_cfg, null)"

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

    const v2, 0x7f110378

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0a0933

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.jmgo.setting.widget.ConfigItem"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;->locationAuto:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a092c

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object p1, p0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;->autoTrigger:Lcom/jmgo/setting/widget/ConfigItem;

    .line 5
    iget-object p1, p0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;->locationAuto:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz p1, :cond_0

    new-instance v0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$1;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$1;-><init>(Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;)V

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lkotlin/jvm/functions/Function1;)V

    .line 6
    :cond_0
    iget-object p1, p0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;->locationAuto:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const v0, 0x7f110379

    invoke-static {p1, v0}, Lcom/jmgo/setting/widget/ConfigItemKt;->showPopString(Landroid/view/View;I)V

    .line 7
    iget-object p1, p0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;->autoTrigger:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz p1, :cond_1

    new-instance v0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$2;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$2;-><init>(Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;)V

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setOnToggleChanged(Lkotlin/jvm/functions/Function2;)V

    .line 8
    :cond_1
    iget-object p1, p0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;->autoTrigger:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const v0, 0x7f110873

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
    sget-object v0, Lcom/jmgo/setting/data/projection/AiLocationData;->Companion:Lcom/jmgo/setting/data/projection/AiLocationData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/projection/AiLocationData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/projection/AiLocationData;

    move-result-object v0

    new-instance v1, Lcom/jmgo/setting/module/projection24/ailocation/b;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/module/projection24/ailocation/b;-><init>(Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;)V

    invoke-virtual {v0, p1, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method
