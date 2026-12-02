.class public final Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;
.super Lcom/jmgo/setting/module/ModuleView;
.source "DolbyVisionModeCfg.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$Companion;,
        Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u0000 \u00182\u00020\u0001:\u0001\u0018B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\u000c\u001a\u00020\rH\u0002J\u0010\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\u0008\u0010\u0012\u001a\u00020\rH\u0016J\u0008\u0010\u0013\u001a\u00020\rH\u0016J\u0010\u0010\u0014\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\u000fH\u0016J\u0010\u0010\u0016\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\u0017H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;",
        "Lcom/jmgo/setting/module/ModuleView;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "colorful",
        "Lcom/jmgo/setting/widget/ConfigItem;",
        "dolbyVisionModeGroup",
        "Lcom/jmgo/setting/widget/ConfigLinearLayout;",
        "game",
        "light",
        "soft",
        "checkSupport",
        "",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "onDestroy",
        "onResume",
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
.field public static final Companion:Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static final GROUP:Ljava/lang/String; = "dolby_vision_mode"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# instance fields
.field private colorful:Lcom/jmgo/setting/widget/ConfigItem;

.field private dolbyVisionModeGroup:Lcom/jmgo/setting/widget/ConfigLinearLayout;

.field private game:Lcom/jmgo/setting/widget/ConfigItem;

.field private light:Lcom/jmgo/setting/widget/ConfigItem;

.field private soft:Lcom/jmgo/setting/widget/ConfigItem;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;->Companion:Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$Companion;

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

.method public static synthetic a(Landroidx/lifecycle/LifecycleOwner;Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;->registerObserve$lambda-1(Landroidx/lifecycle/LifecycleOwner;Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V

    return-void
.end method

.method private final checkSupport()V
    .locals 4

    .line 1
    sget-object v0, Lcom/jmgo/setting/data/signal/HdmiData;->Companion:Lcom/jmgo/setting/data/signal/HdmiData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/signal/HdmiData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/signal/HdmiData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmgo/setting/data/signal/HdmiBean;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/jmgo/setting/data/signal/HdmiBean;->getCurrentSignal()Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    sget-object v3, Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;->HDMI:Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;

    if-eq v1, v3, :cond_3

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/signal/HdmiData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/signal/HdmiData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/data/signal/HdmiBean;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/jmgo/setting/data/signal/HdmiBean;->getCurrentSignal()Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;

    move-result-object v0

    goto :goto_1

    :cond_1
    move-object v0, v2

    :goto_1
    sget-object v1, Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;->HDMI2:Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_TV_SOURCE;

    if-ne v0, v1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v0, 0x1

    .line 3
    :goto_3
    sget-object v1, Lcom/jmgo/setting/utils/ConfigReadUtils;->INSTANCE:Lcom/jmgo/setting/utils/ConfigReadUtils;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/jmgo/setting/utils/ConfigReadUtils;->isSupport120Hz(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_4

    if-nez v0, :cond_6

    .line 4
    :cond_4
    iget-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;->game:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_5

    const-string v0, "game"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_4

    :cond_5
    move-object v2, v0

    :goto_4
    invoke-static {v2}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    :cond_6
    return-void
.end method

.method private static final registerObserve$lambda-1(Landroidx/lifecycle/LifecycleOwner;Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V
    .locals 1

    const-string v0, "$view"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    instance-of v0, p0, Lcom/jmgo/setting/widget/ConfigLinearLayout;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/jmgo/setting/widget/ConfigLinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_6

    .line 2
    iget-object p0, p1, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;->dolbyVisionModeGroup:Lcom/jmgo/setting/widget/ConfigLinearLayout;

    if-nez p0, :cond_1

    const-string p0, "dolbyVisionModeGroup"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 3
    :cond_1
    invoke-virtual {p2}, Lcom/jmgo/setting/data/video/PictureModeBean;->getPictureMode()Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    move-result-object p1

    sget-object p2, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, p2, p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_5

    const/4 p2, 0x2

    if-eq p1, p2, :cond_4

    const/4 p2, 0x3

    if-eq p1, p2, :cond_3

    const/4 p2, 0x4

    if-eq p1, p2, :cond_2

    return-void

    :cond_2
    const p1, 0x7f0a0931

    goto :goto_0

    :cond_3
    const p1, 0x7f0a02bb

    goto :goto_0

    :cond_4
    const p1, 0x7f0a02bd

    goto :goto_0

    :cond_5
    const p1, 0x7f0a02be

    :goto_0
    const-string p2, "dolby_vision_mode"

    .line 4
    invoke-virtual {p0, p2, p1}, Lcom/jmgo/setting/widget/ConfigLinearLayout;->setGroupChecked(Ljava/lang/String;I)V

    :cond_6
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

    const v0, 0x7f0d0075

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string v0, "inflater.inflate(R.layou\u2026on_mode_cfg, null, false)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 1
    invoke-super {p0}, Lcom/jmgo/setting/module/ModuleView;->onDestroy()V

    .line 2
    sget-object v0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->updateUI()V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 1
    invoke-super {p0}, Lcom/jmgo/setting/module/ModuleView;->onResume()V

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getSettingViewModel()Lcom/jmgo/setting/vm/SettingViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/vm/SettingViewModel;->getMainLiveData()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/vm/MainLiveData;->getData()Lcom/jmgo/setting/vm/MainData;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/vm/MainData;->setTransparent(Z)V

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

    const v0, 0x7f0a02be

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.jmgo.setting.widget.ConfigItem"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;->soft:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a02bd

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;->light:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a02bb

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;->colorful:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0931

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;->game:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a02bc

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type com.jmgo.setting.widget.ConfigLinearLayout"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/jmgo/setting/widget/ConfigLinearLayout;

    iput-object p1, p0, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;->dolbyVisionModeGroup:Lcom/jmgo/setting/widget/ConfigLinearLayout;

    const/4 v0, 0x0

    const-string v1, "dolbyVisionModeGroup"

    if-nez p1, :cond_0

    .line 6
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_0
    new-instance v2, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$onViewCreated$1;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$onViewCreated$1;-><init>(Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;)V

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget/ConfigLinearLayout;->setOnRadioCheckListener(Lkotlin/jvm/functions/Function3;)V

    .line 7
    iget-object p1, p0, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;->dolbyVisionModeGroup:Lcom/jmgo/setting/widget/ConfigLinearLayout;

    if-nez p1, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v0, p1

    :goto_0
    const-string p1, "dolby_vision_mode"

    invoke-static {p0, p1, v0}, Lcom/jmgo/setting/utils/ViewExtKt;->refocusAfterDirectionKey(Lcom/jmgo/setting/module/ModuleView;Ljava/lang/String;Lcom/jmgo/setting/widget/ConfigLinearLayout;)V

    .line 8
    invoke-direct {p0}, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;->checkSupport()V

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

    sget-object v0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object v0

    new-instance v1, Lcom/jmgo/setting/module/video/m;

    invoke-direct {v1, p1, p0}, Lcom/jmgo/setting/module/video/m;-><init>(Landroidx/lifecycle/LifecycleOwner;Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;)V

    invoke-virtual {v0, p1, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method
