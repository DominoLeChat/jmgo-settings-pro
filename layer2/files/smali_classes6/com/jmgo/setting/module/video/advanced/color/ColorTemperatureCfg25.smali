.class public final Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;
.super Lcom/jmgo/setting/module/video/advanced/PictureModuleView;
.source "ColorTemperatureCfg25.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000P\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 \'2\u00020\u0001:\u0001\'B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\u0018\u001a\u00020\u0019H\u0002J\u0010\u0010\u001a\u001a\u00020\u00192\u0006\u0010\u001b\u001a\u00020\rH\u0002J\u0008\u0010\u001c\u001a\u00020\u001dH\u0016J\u0008\u0010\u001e\u001a\u00020\rH\u0016J\u0010\u0010\u001f\u001a\u00020\u00162\u0006\u0010 \u001a\u00020!H\u0016J\u0010\u0010\"\u001a\u00020\u00192\u0006\u0010#\u001a\u00020\u0016H\u0016J\u0010\u0010$\u001a\u00020\u00192\u0006\u0010#\u001a\u00020%H\u0016J\u0008\u0010&\u001a\u00020\u0019H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u00020\u00088BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\t\u0010\nR\u000e\u0010\u000b\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010\u0012\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u000e\u0010\u0013\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006("
    }
    d2 = {
        "Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;",
        "Lcom/jmgo/setting/module/video/advanced/PictureModuleView;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "advanced",
        "Lcom/jmgo/setting/widget/ConfigItem;",
        "commonDialog",
        "Lcom/jmgo/setting/widget/CommonDialog;",
        "getCommonDialog",
        "()Lcom/jmgo/setting/widget/CommonDialog;",
        "cool",
        "enterValue",
        "",
        "getEnterValue",
        "()Ljava/lang/Integer;",
        "setEnterValue",
        "(Ljava/lang/Integer;)V",
        "Ljava/lang/Integer;",
        "nature",
        "user",
        "viewAdvanced",
        "Landroid/view/View;",
        "warm",
        "checkSupport",
        "",
        "doRadioCheck",
        "checkedId",
        "getCurrentParamName",
        "",
        "getCurrentParamValue",
        "onCreateView",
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
.field private static final AUTO_COLOR_TEMP:Ljava/lang/String; = "colortemp_auto"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final AUTO_COLOR_TEMP_SETTINGS_COLOR_TEMPERATURE_FLAG:Ljava/lang/String; = "colortemp_auto_settings_color_tem"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static final Companion:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static final GROUP:Ljava/lang/String; = "colorTemperatureCfg"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final option:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# instance fields
.field private advanced:Lcom/jmgo/setting/widget/ConfigItem;

.field private cool:Lcom/jmgo/setting/widget/ConfigItem;

.field private enterValue:Ljava/lang/Integer;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private nature:Lcom/jmgo/setting/widget/ConfigItem;

.field private user:Lcom/jmgo/setting/widget/ConfigItem;

.field private viewAdvanced:Landroid/view/View;

.field private warm:Lcom/jmgo/setting/widget/ConfigItem;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->Companion:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$Companion;

    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseColorTem()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->option:Ljava/lang/String;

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
    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/video/advanced/PictureModuleView;-><init>(Landroid/content/Context;)V

    .line 2
    sget-object p1, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->getTemperature()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->enterValue:Ljava/lang/Integer;

    return-void
.end method

.method public static synthetic a(Landroidx/lifecycle/LifecycleOwner;Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;Lcom/jmgo/setting/data/video/brightness/ColorBean;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->registerObserve$lambda-2(Landroidx/lifecycle/LifecycleOwner;Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;Lcom/jmgo/setting/data/video/brightness/ColorBean;)V

    return-void
.end method

.method public static final synthetic access$doRadioCheck(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->doRadioCheck(I)V

    return-void
.end method

.method public static final synthetic access$getCommonDialog(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;)Lcom/jmgo/setting/widget/CommonDialog;
    .locals 0

    invoke-direct {p0}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->getCommonDialog()Lcom/jmgo/setting/widget/CommonDialog;

    move-result-object p0

    return-object p0
.end method

.method private final checkSupport()V
    .locals 6

    .line 1
    sget-object v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->option:Ljava/lang/String;

    const-string v1, "cool"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 2
    iget-object v5, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->cool:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v5, :cond_0

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v4

    :cond_0
    invoke-static {v5}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    :cond_1
    const-string v1, "nature"

    .line 3
    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 4
    iget-object v5, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->nature:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v5, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v4

    :cond_2
    invoke-static {v5}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    :cond_3
    const-string v1, "warm"

    .line 5
    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 6
    iget-object v5, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->warm:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v5, :cond_4

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v4

    :cond_4
    invoke-static {v5}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    :cond_5
    const-string v1, "user"

    .line 7
    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    .line 8
    iget-object v5, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->user:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v5, :cond_6

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v4

    :cond_6
    invoke-static {v5}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    :cond_7
    const-string v1, "advanced"

    .line 9
    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 10
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->viewAdvanced:Landroid/view/View;

    if-nez v0, :cond_8

    const-string v0, "viewAdvanced"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v4

    :cond_8
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 11
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->advanced:Lcom/jmgo/setting/widget/ConfigItem;

    if-nez v0, :cond_9

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_9
    move-object v4, v0

    :goto_0
    invoke-static {v4}, Lcom/jmgo/setting/widget/ConfigItemKt;->hide(Landroid/view/View;)V

    :cond_a
    return-void
.end method

.method private final doRadioCheck(I)V
    .locals 6

    const/4 v0, 0x2

    const v1, 0x7f0a0135

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_0

    .line 1
    :sswitch_0
    sget-object p1, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorData;->setTemperature(I)V

    goto/16 :goto_0

    .line 2
    :sswitch_1
    sget-object p1, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/data/video/brightness/ColorData;->setTemperature(I)V

    .line 3
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getOperator()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/vm/MainLiveData;->getData()Lcom/jmgo/setting/vm/MainData;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/jmgo/setting/vm/MainData;->setMFifthVIewItemId(I)V

    .line 4
    sget-object p1, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->option:Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "advanced"

    invoke-static {p1, v2, v3, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 5
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getSettingViewModel()Lcom/jmgo/setting/vm/SettingViewModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/vm/SettingViewModel;->getMainLiveData()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object p1

    new-instance v0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0, v4}, Lcom/jmgo/setting/vm/MainLiveData;->setOperation(Lcom/jmgo/setting/module/ModuleView;Z)V

    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getSettingViewModel()Lcom/jmgo/setting/vm/SettingViewModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/vm/SettingViewModel;->getMainLiveData()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object p1

    .line 7
    new-instance v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;-><init>(Landroid/content/Context;)V

    .line 8
    invoke-virtual {p1, v0, v4}, Lcom/jmgo/setting/vm/MainLiveData;->setOperation(Lcom/jmgo/setting/module/ModuleView;Z)V

    goto :goto_0

    .line 9
    :sswitch_2
    sget-object p1, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object p1

    invoke-virtual {p1, v4}, Lcom/jmgo/setting/data/video/brightness/ColorData;->setTemperature(I)V

    goto :goto_0

    .line 10
    :sswitch_3
    sget-object p1, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object p1

    invoke-virtual {p1, v3}, Lcom/jmgo/setting/data/video/brightness/ColorData;->setTemperature(I)V

    goto :goto_0

    .line 11
    :sswitch_4
    invoke-virtual {p0}, Lcom/jmgo/setting/module/video/advanced/PictureModuleView;->getGroupLayout()Lcom/jmgo/setting/widget/ConfigLinearLayout;

    move-result-object p1

    if-eqz p1, :cond_1

    const v0, 0x7f0a0137

    const-string v3, "colorTemperatureCfg"

    invoke-virtual {p1, v3, v0}, Lcom/jmgo/setting/widget/ConfigLinearLayout;->setGroupChecked(Ljava/lang/String;I)V

    .line 12
    :cond_1
    sget-object p1, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/data/video/brightness/ColorData;->setTemperature(I)V

    .line 13
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getOperator()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/vm/MainLiveData;->getData()Lcom/jmgo/setting/vm/MainData;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/jmgo/setting/vm/MainData;->setMFifthVIewItemId(I)V

    .line 14
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getSettingViewModel()Lcom/jmgo/setting/vm/SettingViewModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/vm/SettingViewModel;->getMainLiveData()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object p1

    new-instance v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0, v4}, Lcom/jmgo/setting/vm/MainLiveData;->setOperation(Lcom/jmgo/setting/module/ModuleView;Z)V

    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f0a0134 -> :sswitch_3
        0x7f0a0136 -> :sswitch_2
        0x7f0a0137 -> :sswitch_1
        0x7f0a0138 -> :sswitch_0
        0x7f0a0927 -> :sswitch_4
    .end sparse-switch
.end method

.method private final getCommonDialog()Lcom/jmgo/setting/widget/CommonDialog;
    .locals 5

    new-instance v0, Lcom/jmgo/setting/widget/CommonDialog;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/jmgo/setting/widget/CommonDialog;-><init>(Landroid/content/Context;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method private static final registerObserve$lambda-2(Landroidx/lifecycle/LifecycleOwner;Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;Lcom/jmgo/setting/data/video/brightness/ColorBean;)V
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
    if-eqz p2, :cond_5

    .line 2
    invoke-virtual {p1}, Lcom/jmgo/setting/module/video/advanced/PictureModuleView;->getGroupLayout()Lcom/jmgo/setting/widget/ConfigLinearLayout;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 3
    invoke-virtual {p2}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->getTemperature()I

    move-result p1

    const p2, 0x7f0a0136

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const p2, 0x7f0a0137

    goto :goto_0

    :cond_2
    const p2, 0x7f0a0138

    goto :goto_0

    :cond_3
    const p2, 0x7f0a0134

    :cond_4
    :goto_0
    const-string p1, "colorTemperatureCfg"

    .line 4
    invoke-virtual {p0, p1, p2}, Lcom/jmgo/setting/widget/ConfigLinearLayout;->setGroupChecked(Ljava/lang/String;I)V

    :cond_5
    return-void
.end method


# virtual methods
.method public getCurrentParamName()Ljava/lang/String;
    .locals 1
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, "colorTemperature"

    return-object v0
.end method

.method public getCurrentParamValue()I
    .locals 2

    sget-object v0, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->getTemperature()I

    move-result v0

    return v0
.end method

.method public final getEnterValue()Ljava/lang/Integer;
    .locals 1
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->enterValue:Ljava/lang/Integer;

    return-object v0
.end method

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

    const v0, 0x7f0d005b

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string v0, "inflater.inflate(R.layou\u2026erature_cfg, null, false)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public onPictureViewCreated(Landroid/view/View;)V
    .locals 2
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

    const v0, 0x7f0a0134

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.jmgo.setting.widget.ConfigItem"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->cool:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0136

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->nature:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0138

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->warm:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0137

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->user:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0927

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->advanced:Lcom/jmgo/setting/widget/ConfigItem;

    const v0, 0x7f0a0939

    .line 7
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.View"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->viewAdvanced:Landroid/view/View;

    const-string v0, "colorTemperatureCfg"

    .line 8
    invoke-virtual {p0, v0}, Lcom/jmgo/setting/module/video/advanced/PictureModuleView;->setGroup(Ljava/lang/String;)V

    const v0, 0x7f0a0135

    .line 9
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type com.jmgo.setting.widget.ConfigLinearLayout"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/jmgo/setting/widget/ConfigLinearLayout;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/module/video/advanced/PictureModuleView;->setGroupLayout(Lcom/jmgo/setting/widget/ConfigLinearLayout;)V

    .line 10
    invoke-virtual {p0}, Lcom/jmgo/setting/module/video/advanced/PictureModuleView;->getGroupLayout()Lcom/jmgo/setting/widget/ConfigLinearLayout;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1;-><init>(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;)V

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigLinearLayout;->setOnRadioCheckListener(Lkotlin/jvm/functions/Function3;)V

    .line 11
    :cond_0
    invoke-direct {p0}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->checkSupport()V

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

    sget-object v0, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object v0

    new-instance v1, Lcom/jmgo/setting/module/video/advanced/color/d;

    invoke-direct {v1, p1, p0}, Lcom/jmgo/setting/module/video/advanced/color/d;-><init>(Landroidx/lifecycle/LifecycleOwner;Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;)V

    invoke-virtual {v0, p1, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method

.method public restoreValue()V
    .locals 3

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->enterValue:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    sget-object v1, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorData;->setTemperature(I)V

    :cond_0
    return-void
.end method

.method public final setEnterValue(Ljava/lang/Integer;)V
    .locals 0
    .param p1    # Ljava/lang/Integer;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->enterValue:Ljava/lang/Integer;

    return-void
.end method
