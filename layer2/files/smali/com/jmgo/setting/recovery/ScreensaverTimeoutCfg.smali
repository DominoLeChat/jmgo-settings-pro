.class public Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;
.super Lcom/jmgo/setting/module/ModuleView;
.source "ScreensaverTimeoutCfg.kt"


# instance fields
.field private group:Lcom/jmgo/setting/widget/ConfigLinearLayout;

.field private mode:I

.field private parentPage:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

.field private values:[J


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/ModuleView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;->parentPage:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    iput p3, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;->mode:I

    return-void
.end method

.method public static access$getMode$p(Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;)I
    .locals 0

    iget p0, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;->mode:I

    return p0
.end method

.method public static access$getParentPage$p(Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;)Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;
    .locals 0

    iget-object p0, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;->parentPage:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    return-object p0
.end method

.method public static access$getValues$p(Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;)[J
    .locals 0

    iget-object p0, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;->values:[J

    return-object p0
.end method

.method private final createItem(JJ)V
    .locals 7

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    const v2, 0x7f0d0053

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/widget/ConfigItem;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f07035e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f07011c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->formatTimeout(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget/ConfigItem;->setMTitleString(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;->group:Lcom/jmgo/setting/widget/ConfigLinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    cmp-long v1, p1, p3

    if-nez v1, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->requestFocus()Z

    :cond_0
    return-void
.end method


# virtual methods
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

.method public onViewCreated(Landroid/view/View;)V
    .locals 8

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;->mode:I

    if-nez v1, :cond_0

    const-string v2, "screensaver_start_delay_title"

    const-string v3, "Screensaver delay"

    goto :goto_0

    :cond_0
    const-string v2, "screensaver_sleep_timeout_title"

    const-string v3, "Sleep timeout"

    :goto_0
    invoke-static {v0, v2, v3}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getLocalizedString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f0a045b

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v3, :cond_1

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    const v2, 0x7f0a038f

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/jmgo/setting/widget/ConfigLinearLayout;

    iput-object p1, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;->group:Lcom/jmgo/setting/widget/ConfigLinearLayout;

    if-eqz p1, :cond_3

    new-instance v2, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg$1;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg$1;-><init>(Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;)V

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget/ConfigLinearLayout;->setOnRadioCheckListener(Lkotlin/jvm/functions/Function3;)V

    if-nez v1, :cond_2

    const/4 v1, 0x7

    new-array v1, v1, [J

    const-wide/32 v2, 0xea60

    const/4 v4, 0x0

    aput-wide v2, v1, v4

    const-wide/32 v2, 0x2bf20

    const/4 v4, 0x1

    aput-wide v2, v1, v4

    const-wide/32 v2, 0x493e0

    const/4 v4, 0x2

    aput-wide v2, v1, v4

    const-wide/32 v2, 0x927c0

    const/4 v4, 0x3

    aput-wide v2, v1, v4

    const-wide/32 v2, 0xdbba0

    const/4 v4, 0x4

    aput-wide v2, v1, v4

    const-wide/32 v2, 0x1b7740

    const/4 v4, 0x5

    aput-wide v2, v1, v4

    const-wide/32 v2, 0x36ee80

    const/4 v4, 0x6

    aput-wide v2, v1, v4

    invoke-static {v0}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getScreenOffTimeout(Landroid/content/Context;)J

    move-result-wide v2

    goto :goto_1

    :cond_2
    const/4 v1, 0x7

    new-array v1, v1, [J

    const-wide/16 v2, -0x1

    const/4 v4, 0x0

    aput-wide v2, v1, v4

    const-wide/32 v2, 0x1b7740

    const/4 v4, 0x1

    aput-wide v2, v1, v4

    const-wide/32 v2, 0x36ee80

    const/4 v4, 0x2

    aput-wide v2, v1, v4

    const-wide/32 v2, 0x6ddd00

    const/4 v4, 0x3

    aput-wide v2, v1, v4

    const-wide/32 v2, 0xdbba00

    const/4 v4, 0x4

    aput-wide v2, v1, v4

    const-wide/32 v2, 0x1b77400

    const/4 v4, 0x5

    aput-wide v2, v1, v4

    const-wide/32 v2, 0x5265c00

    const/4 v4, 0x6

    aput-wide v2, v1, v4

    invoke-static {v0}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getSleepTimeout(Landroid/content/Context;)J

    move-result-wide v2

    :goto_1
    iput-object v1, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;->values:[J

    const/4 v4, 0x0

    :goto_2
    array-length v5, v1

    if-ge v4, v5, :cond_3

    aget-wide v5, v1, v4

    invoke-direct {p0, v5, v6, v2, v3}, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;->createItem(JJ)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method

.method public registerObserve(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 0

    return-void
.end method
