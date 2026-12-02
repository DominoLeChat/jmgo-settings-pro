.class public final Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;
.super Lcom/jmgo/setting/module/ModuleView;
.source "ColorTemperatureAdjust.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\u0018\u0000 \u001e2\u00020\u0001:\u0001\u001eB\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u0017\u001a\u00020\u0018H\u0016J\u0010\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u000eH\u0016J\u0008\u0010\u001c\u001a\u00020\u001aH\u0002J\u0008\u0010\u001d\u001a\u00020\u001aH\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\n0\u0014X\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;",
        "Lcom/jmgo/setting/module/ModuleView;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "enterBlue",
        "",
        "enterGreen",
        "enterRed",
        "gain_blue",
        "Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;",
        "gain_green",
        "gain_red",
        "okLine",
        "Landroid/view/View;",
        "okTv",
        "Landroid/widget/TextView;",
        "scrollMixView",
        "Lcom/jmgo/setting/widget7/ScrollMixView;",
        "seekbars",
        "",
        "title",
        "onCreateView",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "onViewCreated",
        "",
        "view",
        "resetView",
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
.field public static final Companion:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static final TYPE_GAIN_BLUE:Ljava/lang/String; = "GAIN_BLUE"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static final TYPE_GAIN_GREEN:Ljava/lang/String; = "GAIN_GREEN"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static final TYPE_GAIN_RED:Ljava/lang/String; = "GAIN_RED"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static isResetting:Z

.field private static final option:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# instance fields
.field private enterBlue:I

.field private enterGreen:I

.field private enterRed:I

.field private gain_blue:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private gain_green:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private gain_red:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private okLine:Landroid/view/View;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private okTv:Landroid/widget/TextView;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private scrollMixView:Lcom/jmgo/setting/widget7/ScrollMixView;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private seekbars:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;",
            ">;"
        }
    .end annotation
.end field

.field private title:Landroid/widget/TextView;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->Companion:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$Companion;

    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseColorTem()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->option:Ljava/lang/String;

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
    sget-object p1, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->getBlueGain()I

    move-result v0

    iput v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->enterBlue:I

    .line 3
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->getRedGain()I

    move-result v0

    iput v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->enterRed:I

    .line 4
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->getGreenGain()I

    move-result p1

    iput p1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->enterGreen:I

    return-void
.end method

.method public static synthetic a(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;)V
    .locals 0

    invoke-static {p0}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->resetView$lambda-6(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;)V

    return-void
.end method

.method public static final synthetic access$getScrollMixView$p(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;)Lcom/jmgo/setting/widget7/ScrollMixView;
    .locals 0

    iget-object p0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->scrollMixView:Lcom/jmgo/setting/widget7/ScrollMixView;

    return-object p0
.end method

.method public static final synthetic access$isResetting$cp()Z
    .locals 1

    sget-boolean v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->isResetting:Z

    return v0
.end method

.method public static final synthetic access$restoreValue(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;)V
    .locals 0

    invoke-direct {p0}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->restoreValue()V

    return-void
.end method

.method public static final synthetic access$setResetting$cp(Z)V
    .locals 0

    sput-boolean p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->isResetting:Z

    return-void
.end method

.method private final resetView()V
    .locals 4

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/jmgo/setting/module/video/advanced/color/c;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/module/video/advanced/color/c;-><init>(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static final resetView$lambda-6(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;)V
    .locals 4

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->scrollMixView:Lcom/jmgo/setting/widget7/ScrollMixView;

    if-eqz v0, :cond_0

    const/4 v1, 0x3

    new-array v1, v1, [I

    const/4 v2, 0x0

    .line 2
    iget v3, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->enterBlue:I

    aput v3, v1, v2

    const/4 v2, 0x1

    .line 3
    iget v3, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->enterRed:I

    aput v3, v1, v2

    const/4 v2, 0x2

    .line 4
    iget p0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->enterGreen:I

    aput p0, v1, v2

    .line 5
    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget7/ScrollMixView;->refreshSeekBar([I)V

    :cond_0
    return-void
.end method

.method private final restoreValue()V
    .locals 3

    .line 1
    iget v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->enterBlue:I

    sget-object v1, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v2, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    invoke-virtual {v2, v0}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->setBlueGain(I)V

    .line 2
    iget v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->enterRed:I

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v2, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    invoke-virtual {v2, v0}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->setRedGain(I)V

    .line 3
    iget v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->enterGreen:I

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    invoke-virtual {v1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->setGreenGain(I)V

    .line 4
    invoke-direct {p0}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->resetView()V

    const/4 v0, 0x0

    .line 5
    sput-boolean v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->isResetting:Z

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

    const v0, 0x7f0d005a

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string v0, "inflater.inflate(R.layou\u2026rature_adjust,null,false)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;)V
    .locals 9
    .param p1    # Landroid/view/View;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1
    sput-boolean v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->isResetting:Z

    const v1, 0x7f0a0132

    .line 2
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.jmgo.setting.widget7.ScrollMixView"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/jmgo/setting/widget7/ScrollMixView;

    iput-object v1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->scrollMixView:Lcom/jmgo/setting/widget7/ScrollMixView;

    const v1, 0x7f0a044d

    .line 3
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->okTv:Landroid/widget/TextView;

    const v1, 0x7f0a0448

    .line 4
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v3, "null cannot be cast to non-null type android.view.View"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->okLine:Landroid/view/View;

    const v1, 0x7f0a03a8

    .line 5
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->title:Landroid/widget/TextView;

    .line 6
    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->okTv:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    invoke-static {v1}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    .line 7
    :cond_0
    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->okLine:Landroid/view/View;

    if-eqz v1, :cond_1

    invoke-static {v1}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    .line 8
    :cond_1
    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->scrollMixView:Lcom/jmgo/setting/widget7/ScrollMixView;

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v1, v0}, Lcom/jmgo/setting/widget7/ScrollMixView;->setSelectIndex(I)V

    .line 9
    :goto_0
    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->title:Landroid/widget/TextView;

    const/4 v2, 0x0

    if-nez v1, :cond_3

    goto :goto_2

    :cond_3
    sget-object v3, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->option:Ljava/lang/String;

    const/4 v4, 0x2

    const-string v5, "advanced"

    invoke-static {v3, v5, v0, v4, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 10
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f110861

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 11
    :cond_4
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f11020f

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 12
    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 13
    :goto_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->seekbars:Ljava/util/List;

    .line 14
    new-instance v0, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-direct {v0}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->gain_red:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    .line 15
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f110214

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "resources.getString(R.st\u2026.color_white_balance_red)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setTitle(Ljava/lang/String;)V

    .line 16
    sget-object v1, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    invoke-virtual {v1}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->getRedGain()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    const/4 v1, 0x1

    .line 17
    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setAdjust(Z)V

    const/16 v3, -0x64

    .line 18
    invoke-virtual {v0, v3}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setMinV(I)V

    const/16 v4, 0x64

    .line 19
    invoke-virtual {v0, v4}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setMaxV(I)V

    const-string v5, "GAIN_RED"

    .line 20
    invoke-virtual {v0, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setType(Ljava/lang/String;)V

    const-string v5, "seekbar"

    .line 21
    invoke-virtual {v0, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setUiType(Ljava/lang/String;)V

    .line 22
    iget-object v6, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->seekbars:Ljava/util/List;

    const-string v7, "seekbars"

    if-nez v6, :cond_5

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v2

    :cond_5
    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    new-instance v0, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-direct {v0}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->gain_green:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    .line 24
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v8, 0x7f110213

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v8, "resources.getString(R.st\u2026olor_white_balance_green)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setTitle(Ljava/lang/String;)V

    .line 25
    sget-object v6, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object v6

    invoke-virtual {v6}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v6, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    invoke-virtual {v6}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->getGreenGain()I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    .line 26
    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setAdjust(Z)V

    .line 27
    invoke-virtual {v0, v3}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setMinV(I)V

    .line 28
    invoke-virtual {v0, v4}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setMaxV(I)V

    const-string v6, "GAIN_GREEN"

    .line 29
    invoke-virtual {v0, v6}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setType(Ljava/lang/String;)V

    .line 30
    invoke-virtual {v0, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setUiType(Ljava/lang/String;)V

    .line 31
    iget-object v6, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->seekbars:Ljava/util/List;

    if-nez v6, :cond_6

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v2

    :cond_6
    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 32
    new-instance v0, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-direct {v0}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->gain_blue:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    .line 33
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v8, 0x7f110211

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v8, "resources.getString(R.st\u2026color_white_balance_blue)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setTitle(Ljava/lang/String;)V

    .line 34
    sget-object v6, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object v6

    invoke-virtual {v6}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v6, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    invoke-virtual {v6}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->getBlueGain()I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    .line 35
    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setAdjust(Z)V

    .line 36
    invoke-virtual {v0, v3}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setMinV(I)V

    .line 37
    invoke-virtual {v0, v4}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setMaxV(I)V

    const-string v1, "GAIN_BLUE"

    .line 38
    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setType(Ljava/lang/String;)V

    .line 39
    invoke-virtual {v0, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setUiType(Ljava/lang/String;)V

    .line 40
    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->seekbars:Ljava/util/List;

    if-nez v1, :cond_7

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v2

    :cond_7
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 41
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->scrollMixView:Lcom/jmgo/setting/widget7/ScrollMixView;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->seekbars:Ljava/util/List;

    if-nez v1, :cond_8

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_3

    :cond_8
    move-object v2, v1

    :goto_3
    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget7/ScrollMixView;->setItems(Ljava/util/List;)V

    .line 42
    :cond_9
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->scrollMixView:Lcom/jmgo/setting/widget7/ScrollMixView;

    if-eqz v0, :cond_a

    new-instance v1, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$4;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$4;-><init>(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;)V

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget7/ScrollMixView;->setOnSeekbarChangeListener(Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;)V

    .line 43
    :cond_a
    new-instance v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$5;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$5;-><init>(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;)V

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/module/ModuleView;->setOnKeyCodeListener(Lkotlin/jvm/functions/Function1;)V

    .line 44
    check-cast p1, Lcom/jmgo/setting/widget/ConfigLinearLayout;

    new-instance v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$6;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$6;-><init>(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;)V

    invoke-static {p1, v0}, Lcom/jmgo/setting/utils/ViewExtKt;->refocusAfterTouch(Lcom/jmgo/setting/widget/ConfigLinearLayout;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method
