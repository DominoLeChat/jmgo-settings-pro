.class public final Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;
.super Lcom/jmgo/setting/module/ModuleView;
.source "ScreensaverSettingsCfg.kt"


# instance fields
.field private componentItem:Lcom/jmgo/setting/widget/ConfigItem;

.field private enabledItem:Lcom/jmgo/setting/widget/ConfigItem;

.field private parentPage:Lcom/jmgo/setting/module/general/GeneralPage;

.field private sleepItem:Lcom/jmgo/setting/widget/ConfigItem;

.field private startItem:Lcom/jmgo/setting/widget/ConfigItem;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/jmgo/setting/module/general/GeneralPage;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/ModuleView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->parentPage:Lcom/jmgo/setting/module/general/GeneralPage;

    return-void
.end method

.method public static access$getParentPage$p(Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;)Lcom/jmgo/setting/module/general/GeneralPage;
    .locals 0

    iget-object p0, p0, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->parentPage:Lcom/jmgo/setting/module/general/GeneralPage;

    return-object p0
.end method

.method private final addButton(Lcom/jmgo/setting/widget/ConfigLinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Lcom/jmgo/setting/widget/ConfigItem;
    .locals 8

    new-instance v1, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/widget/ConfigItem;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v2, p2, p3}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getLocalizedString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v3, "button"

    invoke-virtual {v1, v3, v7, p4, p5}, Lcom/jmgo/setting/widget/ConfigItem;->buildButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/jmgo/setting/utils/ViewExtKt;->addConfigItem(Landroid/widget/LinearLayout;Lcom/jmgo/setting/widget/ConfigItem;)V

    return-object v1
.end method

.method private final addToggle(Lcom/jmgo/setting/widget/ConfigLinearLayout;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function2;)Lcom/jmgo/setting/widget/ConfigItem;
    .locals 8

    new-instance v1, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/widget/ConfigItem;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v2, p2, p3}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getLocalizedString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v3, "toggle"

    invoke-virtual {v1, v3, v7, p4}, Lcom/jmgo/setting/widget/ConfigItem;->buildToggle(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function2;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/jmgo/setting/utils/ViewExtKt;->addConfigItem(Landroid/widget/LinearLayout;Lcom/jmgo/setting/widget/ConfigItem;)V

    return-object v1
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

.method public onResume()V
    .locals 0

    invoke-super {p0}, Lcom/jmgo/setting/module/ModuleView;->onResume()V

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->refresh()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;)V
    .locals 8

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0a045b

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    const-string v2, "general_screensaver"

    const-string v3, "Screensaver"

    invoke-static {v0, v2, v3}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getLocalizedString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    const v1, 0x7f0a038f

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/jmgo/setting/widget/ConfigLinearLayout;

    if-eqz p1, :cond_1

    const-string v2, "screensaver_enabled_title"

    const-string v3, "Enable screensaver"

    new-instance v4, Lcom/jmgo/setting/recovery/ScreensaverEnabledListener;

    invoke-direct {v4, p0}, Lcom/jmgo/setting/recovery/ScreensaverEnabledListener;-><init>(Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;)V

    invoke-direct {p0, p1, v2, v3, v4}, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->addToggle(Lcom/jmgo/setting/widget/ConfigLinearLayout;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function2;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->enabledItem:Lcom/jmgo/setting/widget/ConfigItem;

    move-object v1, p0

    move-object v2, p1

    const-string v3, "screensaver_select"

    const-string v4, "Choose screensaver"

    invoke-static {v0}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getConfiguredDreamLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/jmgo/setting/recovery/ScreensaverComponentClickListener;

    invoke-direct {v6, p0}, Lcom/jmgo/setting/recovery/ScreensaverComponentClickListener;-><init>(Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;)V

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->addButton(Lcom/jmgo/setting/widget/ConfigLinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->componentItem:Lcom/jmgo/setting/widget/ConfigItem;

    move-object v1, p0

    move-object v2, p1

    const-string v3, "screensaver_start_delay"

    const-string v4, "Start screensaver after"

    invoke-static {v0}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getScreenOffTimeout(Landroid/content/Context;)J

    move-result-wide v6

    invoke-static {v0, v6, v7}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->formatTimeout(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/jmgo/setting/recovery/ScreensaverStartTimeoutClickListener;

    invoke-direct {v6, p0}, Lcom/jmgo/setting/recovery/ScreensaverStartTimeoutClickListener;-><init>(Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;)V

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->addButton(Lcom/jmgo/setting/widget/ConfigLinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v1

    new-instance v6, Lcom/jmgo/setting/recovery/ScreensaverStartTimeoutClickListener;

    invoke-direct {v6, p0}, Lcom/jmgo/setting/recovery/ScreensaverStartTimeoutClickListener;-><init>(Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;)V

    invoke-virtual {v1, v6}, Lcom/jmgo/setting/widget/ConfigItem;->setClickAction(Lkotlin/jvm/functions/Function1;)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->startItem:Lcom/jmgo/setting/widget/ConfigItem;

    move-object v1, p0

    move-object v2, p1

    const-string v3, "screensaver_sleep_timeout"

    const-string v4, "Sleep after inactivity"

    invoke-static {v0}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getSleepTimeout(Landroid/content/Context;)J

    move-result-wide v6

    invoke-static {v0, v6, v7}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->formatTimeout(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/jmgo/setting/recovery/ScreensaverSleepTimeoutClickListener;

    invoke-direct {v6, p0}, Lcom/jmgo/setting/recovery/ScreensaverSleepTimeoutClickListener;-><init>(Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;)V

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->addButton(Lcom/jmgo/setting/widget/ConfigLinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v1

    new-instance v6, Lcom/jmgo/setting/recovery/ScreensaverSleepTimeoutClickListener;

    invoke-direct {v6, p0}, Lcom/jmgo/setting/recovery/ScreensaverSleepTimeoutClickListener;-><init>(Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;)V

    invoke-virtual {v1, v6}, Lcom/jmgo/setting/widget/ConfigItem;->setClickAction(Lkotlin/jvm/functions/Function1;)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->sleepItem:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->refresh()V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->enabledItem:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->requestFocus()Z

    :cond_1
    return-void
.end method

.method public refresh()V
    .locals 4

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->enabledItem:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->isScreensaverEnabled(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-static {v1, v0, v2}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->applyPermissionState(Lcom/jmgo/setting/widget/ConfigItem;Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->componentItem:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz v1, :cond_1

    invoke-static {v0}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getConfiguredDreamLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-static {v1, v0, v2}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->applyPermissionState(Lcom/jmgo/setting/widget/ConfigItem;Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    iget-object v1, p0, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->startItem:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz v1, :cond_2

    invoke-static {v0}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getScreenOffTimeout(Landroid/content/Context;)J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->formatTimeout(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->applyWriteSettingsState(Lcom/jmgo/setting/widget/ConfigItem;Landroid/content/Context;)V

    :cond_2
    iget-object v1, p0, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->sleepItem:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz v1, :cond_3

    invoke-static {v0}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getSleepTimeout(Landroid/content/Context;)J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->formatTimeout(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-static {v1, v0, v2}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->applyPermissionState(Lcom/jmgo/setting/widget/ConfigItem;Landroid/content/Context;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public registerObserve(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 0

    return-void
.end method
