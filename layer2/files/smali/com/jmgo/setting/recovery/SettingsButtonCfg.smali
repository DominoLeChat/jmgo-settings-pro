.class public final Lcom/jmgo/setting/recovery/SettingsButtonCfg;
.super Lcom/jmgo/setting/module/ModuleView;
.source "SettingsButtonCfg.kt"


# instance fields
.field private longItem:Lcom/jmgo/setting/widget/ConfigItem;

.field private parentPage:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

.field private shortItem:Lcom/jmgo/setting/widget/ConfigItem;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/ModuleView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->parentPage:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

    return-void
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

.method private final getPressSummary(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "setting_config"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "LEGACY"

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "COMPACT"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const v1, 0x7f11081e

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v2, "FULL_SETTINGS"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const v1, 0x7f11081a

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    const-string v2, "QUICK_ACTION"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, ""

    invoke-interface {v1, p2, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/setting/recovery/QuickActionPicker;->resolveActionLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    move-object v0, v2

    return-object v0

    :cond_2
    const-string v2, "APP"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, ""

    invoke-interface {v1, p2, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonDataKt;->getAppLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    move-object v0, p1

    return-object v0

    :cond_3
    const v1, 0x7f11081c

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_4
    const v1, 0x7f110819

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final getParentPage()Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->parentPage:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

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

.method public onResume()V
    .locals 0

    invoke-super {p0}, Lcom/jmgo/setting/module/ModuleView;->onResume()V

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->refresh()V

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

    const-string v2, "settings_button_page_title"

    const-string v3, "Settings button"

    invoke-static {v0, v2, v3}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getLocalizedString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    const v1, 0x7f0a038f

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/jmgo/setting/widget/ConfigLinearLayout;

    if-eqz p1, :cond_2

    move-object v1, p0

    move-object v2, p1

    const-string v3, "settings_button_short"

    const-string v4, "Short press"

    const-string v5, " "

    new-instance v6, Lcom/jmgo/setting/recovery/SettingsButtonShortClick;

    invoke-direct {v6, p0}, Lcom/jmgo/setting/recovery/SettingsButtonShortClick;-><init>(Lcom/jmgo/setting/recovery/SettingsButtonCfg;)V

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->addButton(Lcom/jmgo/setting/widget/ConfigLinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v1

    const v2, 0x7f0a06f0

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setId(I)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->shortItem:Lcom/jmgo/setting/widget/ConfigItem;

    move-object v1, p0

    move-object v2, p1

    const-string v3, "settings_long_605_title"

    const-string v4, "Long press"

    const-string v5, " "

    new-instance v6, Lcom/jmgo/setting/recovery/SettingsButtonLongClick;

    invoke-direct {v6, p0}, Lcom/jmgo/setting/recovery/SettingsButtonLongClick;-><init>(Lcom/jmgo/setting/recovery/SettingsButtonCfg;)V

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->addButton(Lcom/jmgo/setting/widget/ConfigLinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v1

    const v2, 0x7f0a06ee

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setId(I)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->longItem:Lcom/jmgo/setting/widget/ConfigItem;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->parentPage:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

    if-eqz v2, :cond_1

    iget-object v3, p0, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->shortItem:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {v2, v3, v1}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;->bindSettingsPressItems(Lcom/jmgo/setting/widget/ConfigItem;Lcom/jmgo/setting/widget/ConfigItem;)V

    :cond_1
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->refresh()V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->shortItem:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->requestFocus()Z

    :cond_2
    return-void
.end method

.method public refresh()V
    .locals 4

    const-string v0, "settings_short_605_mode"

    const-string v1, "settings_short_605_package"

    invoke-direct {p0, v0, v1}, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->getPressSummary(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->shortItem:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    :cond_0
    const-string v0, "settings_long_605_mode"

    const-string v1, "settings_long_605_package"

    invoke-direct {p0, v0, v1}, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->getPressSummary(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->longItem:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public registerObserve(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 0

    return-void
.end method
