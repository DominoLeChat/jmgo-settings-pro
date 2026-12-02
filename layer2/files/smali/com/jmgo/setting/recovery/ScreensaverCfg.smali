.class public final Lcom/jmgo/setting/recovery/ScreensaverCfg;
.super Lcom/jmgo/setting/module/ModuleView;
.source "ScreensaverCfg.kt"


# static fields
.field public static final GROUP:Ljava/lang/String; = "screensaver"


# instance fields
.field private dreamInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/jmgo/setting/recovery/ScreensaverHelper$DreamInfo;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private parentPage:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private screensaverGroup:Lcom/jmgo/setting/widget/ConfigLinearLayout;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/ModuleView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/jmgo/setting/recovery/ScreensaverCfg;->parentPage:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    return-void
.end method

.method public static final synthetic access$getDreamInfos$p(Lcom/jmgo/setting/recovery/ScreensaverCfg;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/jmgo/setting/recovery/ScreensaverCfg;->dreamInfos:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getParentPage$p(Lcom/jmgo/setting/recovery/ScreensaverCfg;)Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;
    .locals 0

    iget-object p0, p0, Lcom/jmgo/setting/recovery/ScreensaverCfg;->parentPage:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    return-object p0
.end method

.method private final createItemView(Lcom/jmgo/setting/recovery/ScreensaverHelper$DreamInfo;Ljava/lang/String;)V
    .locals 5

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const v2, 0x7f0d0053

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    const-string v2, "null cannot be cast to non-null type com.jmgo.setting.widget.ConfigItem"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f07035e

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f07011c

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-eqz v2, :cond_1

    const v3, 0x7f070360

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setTitleTextSize(I)V

    :cond_1
    iget-object v2, p0, Lcom/jmgo/setting/recovery/ScreensaverCfg;->screensaverGroup:Lcom/jmgo/setting/widget/ConfigLinearLayout;

    if-eqz v2, :cond_2

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_2
    if-eqz p1, :cond_3

    iget-object v2, p1, Lcom/jmgo/setting/recovery/ScreensaverHelper$DreamInfo;->label:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setMTitleString(Ljava/lang/CharSequence;)V

    iget-object p1, p1, Lcom/jmgo/setting/recovery/ScreensaverHelper$DreamInfo;->component:Ljava/lang/String;

    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->requestFocus()Z

    :cond_3
    return-void
.end method


# virtual methods
.method public final getScreensaverGroup()Lcom/jmgo/setting/widget/ConfigLinearLayout;
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/ScreensaverCfg;->screensaverGroup:Lcom/jmgo/setting/widget/ConfigLinearLayout;

    return-object v0
.end method

.method public onCreateView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 3

    const-string v0, "inflater"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0d0180

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    invoke-super {p0}, Lcom/jmgo/setting/module/ModuleView;->onDestroy()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/ScreensaverCfg;->screensaverGroup:Lcom/jmgo/setting/widget/ConfigLinearLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/jmgo/setting/widget/ConfigLinearLayout;->removeAllViews()V

    :cond_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;)V
    .locals 5

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0a045b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "screensaver_select"

    const-string v4, "string"

    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    const-string v1, "Choose screensaver"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    const v0, 0x7f0a038f

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/jmgo/setting/widget/ConfigLinearLayout;

    iput-object p1, p0, Lcom/jmgo/setting/recovery/ScreensaverCfg;->screensaverGroup:Lcom/jmgo/setting/widget/ConfigLinearLayout;

    if-eqz p1, :cond_2

    new-instance v0, Lcom/jmgo/setting/recovery/ScreensaverCfg$onViewCreated$1;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/ScreensaverCfg$onViewCreated$1;-><init>(Lcom/jmgo/setting/recovery/ScreensaverCfg;)V

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigLinearLayout;->setOnRadioCheckListener(Lkotlin/jvm/functions/Function3;)V

    :cond_2
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getDreamInfos(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/ScreensaverCfg;->dreamInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getConfiguredDreamComponent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_3

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmgo/setting/recovery/ScreensaverHelper$DreamInfo;

    invoke-direct {p0, v1, v0}, Lcom/jmgo/setting/recovery/ScreensaverCfg;->createItemView(Lcom/jmgo/setting/recovery/ScreensaverHelper$DreamInfo;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    return-void
.end method

.method public registerObserve(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 0

    return-void
.end method

.method public final setScreensaverGroup(Lcom/jmgo/setting/widget/ConfigLinearLayout;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/recovery/ScreensaverCfg;->screensaverGroup:Lcom/jmgo/setting/widget/ConfigLinearLayout;

    return-void
.end method
