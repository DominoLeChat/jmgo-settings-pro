.class public final Lcom/jmgo/setting/recovery/QuickActionPicker;
.super Ljava/lang/Object;
.source "QuickActionPicker.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static actionToPseudoPackage(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "MEMC_CYCLE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "__quick.memc_cycle__"

    return-object v0

    :cond_0
    const-string v0, "NEXT_ACTIVE_INPUT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "__quick.next_active_input__"

    return-object v0

    :cond_1
    const-string v0, "SMART_BRIGHTNESS_UP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v0, "__quick.smart_brightness_up__"

    return-object v0

    :cond_2
    const-string v0, "SMART_BRIGHTNESS_DOWN"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v0, "__quick.smart_brightness_down__"

    return-object v0

    :cond_3
    const-string v0, "OPEN_COMPACT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v0, "__quick.settings_compact__"

    return-object v0

    :cond_4
    const-string v0, "OPEN_FULL"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v0, "__quick.settings_full__"

    return-object v0

    :cond_5
    const-string v0, "BRIGHTNESS_UP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v0, "__quick.brightness_up__"

    return-object v0

    :cond_6
    const-string v0, "BRIGHTNESS_DOWN"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v0, "__quick.brightness_down__"

    return-object v0

    :cond_7
    const-string v0, "APERTURE_UP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v0, "__quick.aperture_up__"

    return-object v0

    :cond_8
    const-string v0, "APERTURE_DOWN"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string v0, "__quick.aperture_down__"

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public static attachQuickRow(Lcom/jmgo/setting/module/general/AppButton/AppButtonDetailCfg;Landroid/view/View;)V
    .locals 8

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    const v0, 0x7f0a06f2

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_1

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->Companion:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData$Companion;

    invoke-virtual {v2, v1}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;

    move-result-object v2

    invoke-static {v2}, Lcom/jmgo/setting/recovery/QuickActionPicker;->shouldInject(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;)Z

    move-result v2

    if-nez v2, :cond_0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_0
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    new-instance v3, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v3, v1, v2, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/QuickActionPicker;->createQuickActionList(Lcom/jmgo/setting/module/general/AppButton/AppButtonDetailCfg;)Ljava/util/List;

    move-result-object v3

    new-instance v4, Lcom/jmgo/setting/recovery/QuickActionClickHandler;

    invoke-direct {v4, v1, p1}, Lcom/jmgo/setting/recovery/QuickActionClickHandler;-><init>(Landroid/content/Context;Landroid/view/View;)V

    new-instance v5, Lcom/jmgo/setting/module/general/AppButton/AppAdapter;

    invoke-direct {v5, v3, v1, v4}, Lcom/jmgo/setting/module/general/AppButton/AppAdapter;-><init>(Ljava/util/List;Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v0, v5}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    :cond_1
    return-void
.end method

.method public static clearQuickAction(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;)Z
    .locals 5

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->getCurrentDlpIndex()I

    move-result v1

    const/16 v2, 0x2f0

    if-eq v1, v2, :cond_0

    const/16 v2, 0x2f1

    if-eq v1, v2, :cond_1

    const/16 v2, 0x2f2

    if-eq v1, v2, :cond_2

    const/16 v2, 0x2f3

    if-eq v1, v2, :cond_3

    const/16 v2, 0x2f4

    if-eq v1, v2, :cond_4

    goto :goto_1

    :cond_0
    const-string v2, "quick_karaoke_action"

    goto :goto_0

    :cond_1
    const-string v2, "quick_cast_action"

    goto :goto_0

    :cond_2
    const-string v2, "quick_blue_action"

    goto :goto_0

    :cond_3
    const-string v2, "quick_green_action"

    goto :goto_0

    :cond_4
    const-string v2, "quick_yellow_action"

    :goto_0
    const-string v3, "setting_config"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, ""

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-static {v3}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isInterceptAction(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, "setting_config"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, ""

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {v0}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/projector/ApiDlpManager;

    move-result-object v3

    const-string v4, ""

    invoke-virtual {v3, v1, v4}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->setString(ILjava/lang/String;)I

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->syncForModes(Landroid/content/Context;)V

    const/4 v0, 0x1

    return v0

    :cond_5
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method public static createQuickActionList(Lcom/jmgo/setting/module/general/AppButton/AppButtonDetailCfg;)Ljava/util/List;
    .locals 9

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->Companion:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData$Companion;

    invoke-virtual {v1, v0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/QuickActionPicker;->shouldInject(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;)Z

    move-result v4

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-nez v4, :cond_0

    return-object v2

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    sget v3, Landroid/R$drawable;->sym_def_app_icon:I

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    :goto_0
    invoke-virtual {v1}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->isSettingsShortPickerMode()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v1}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->isSettingsLongPickerMode()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-static {}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->isPicking()Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_1
    const-string v8, "com.jmgo.setting.x"

    invoke-static {v0, v8, v3}, Lcom/jmgo/setting/recovery/QuickActionPicker;->loadPackageIcon(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const-string v4, "settings_long_605_legacy"

    const-string v5, "Stock menu"

    const-string v6, "__quick.settings_stock__"

    invoke-static {v0, v8, v4, v5, v6}, Lcom/jmgo/setting/recovery/QuickActionPicker;->makeEntry(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jmgo/setting/module/general/AppButton/ButtonApp;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    const-string v8, "com.jmgo.setting.clone"

    invoke-static {v0, v8, v3}, Lcom/jmgo/setting/recovery/QuickActionPicker;->loadPackageIcon(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const-string v4, "settings_button_short_compact"

    const-string v5, "Compact menu"

    const-string v6, "__quick.settings_compact__"

    invoke-static {v0, v8, v4, v5, v6}, Lcom/jmgo/setting/recovery/QuickActionPicker;->makeEntry(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jmgo/setting/module/general/AppButton/ButtonApp;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v8, "com.jmgo.setting.clone"

    invoke-static {v0, v8, v3}, Lcom/jmgo/setting/recovery/QuickActionPicker;->loadPackageIcon(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const-string v4, "settings_long_605_full"

    const-string v5, "Full menu"

    const-string v6, "__quick.settings_full__"

    invoke-static {v0, v8, v4, v5, v6}, Lcom/jmgo/setting/recovery/QuickActionPicker;->makeEntry(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jmgo/setting/module/general/AppButton/ButtonApp;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v8, "quick_actions/brightness_up.png"

    invoke-static {v0, v8, v3}, Lcom/jmgo/setting/recovery/QuickActionPicker;->loadAssetIcon(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const-string v4, "quick_brightness_up"

    const-string v5, "Brightness +"

    const-string v6, "__quick.brightness_up__"

    invoke-static {v0, v8, v4, v5, v6}, Lcom/jmgo/setting/recovery/QuickActionPicker;->makeEntry(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jmgo/setting/module/general/AppButton/ButtonApp;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v8, "quick_actions/brightness_down.png"

    invoke-static {v0, v8, v3}, Lcom/jmgo/setting/recovery/QuickActionPicker;->loadAssetIcon(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const-string v4, "quick_brightness_down"

    const-string v5, "Brightness -"

    const-string v6, "__quick.brightness_down__"

    invoke-static {v0, v8, v4, v5, v6}, Lcom/jmgo/setting/recovery/QuickActionPicker;->makeEntry(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jmgo/setting/module/general/AppButton/ButtonApp;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Lcom/jmgo/setting/recovery/N5SUMHardwareProfile;->memcValidated(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v8, "com.jmgo.setting.clone"

    invoke-static {v0, v8, v3}, Lcom/jmgo/setting/recovery/QuickActionPicker;->loadPackageIcon(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const-string v4, "quick_memc_cycle"

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s2:Ljava/lang/String;

    const-string v6, "__quick.memc_cycle__"

    invoke-static {v0, v8, v4, v5, v6}, Lcom/jmgo/setting/recovery/QuickActionPicker;->makeEntry(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jmgo/setting/module/general/AppButton/ButtonApp;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    invoke-static {}, Lcom/jmgo/setting/recovery/QuickActionPicker;->isApertureSupported()Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v8, "quick_actions/aperture_up.png"

    invoke-static {v0, v8, v3}, Lcom/jmgo/setting/recovery/QuickActionPicker;->loadAssetIcon(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const-string v4, "quick_aperture_up"

    const-string v5, "Aperture +"

    const-string v6, "__quick.aperture_up__"

    invoke-static {v0, v8, v4, v5, v6}, Lcom/jmgo/setting/recovery/QuickActionPicker;->makeEntry(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jmgo/setting/module/general/AppButton/ButtonApp;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v8, "quick_actions/aperture_down.png"

    invoke-static {v0, v8, v3}, Lcom/jmgo/setting/recovery/QuickActionPicker;->loadAssetIcon(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const-string v4, "quick_aperture_down"

    const-string v5, "Aperture -"

    const-string v6, "__quick.aperture_down__"

    invoke-static {v0, v8, v4, v5, v6}, Lcom/jmgo/setting/recovery/QuickActionPicker;->makeEntry(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jmgo/setting/module/general/AppButton/ButtonApp;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    const-string v8, "quick_actions/smart_brightness_up.png"

    invoke-static {v0, v8, v3}, Lcom/jmgo/setting/recovery/QuickActionPicker;->loadAssetIcon(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const-string v4, "smart_brightness_up"

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s3:Ljava/lang/String;

    const-string v6, "__quick.smart_brightness_up__"

    invoke-static {v0, v8, v4, v5, v6}, Lcom/jmgo/setting/recovery/QuickActionPicker;->makeEntry(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jmgo/setting/module/general/AppButton/ButtonApp;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v8, "quick_actions/smart_brightness_down.png"

    invoke-static {v0, v8, v3}, Lcom/jmgo/setting/recovery/QuickActionPicker;->loadAssetIcon(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const-string v4, "smart_brightness_down"

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s4:Ljava/lang/String;

    const-string v6, "__quick.smart_brightness_down__"

    invoke-static {v0, v8, v4, v5, v6}, Lcom/jmgo/setting/recovery/QuickActionPicker;->makeEntry(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jmgo/setting/module/general/AppButton/ButtonApp;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v8, "quick_actions/projector_or_hdmi.png"

    invoke-static {v0, v8, v3}, Lcom/jmgo/setting/recovery/QuickActionPicker;->loadAssetIcon(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const-string v4, "next_active_input"

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s5:Ljava/lang/String;

    const-string v6, "__quick.next_active_input__"

    invoke-static {v0, v8, v4, v5, v6}, Lcom/jmgo/setting/recovery/QuickActionPicker;->makeEntry(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jmgo/setting/module/general/AppButton/ButtonApp;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v8, "com.jmgo.setting.clone"

    invoke-static {v0, v8, v3}, Lcom/jmgo/setting/recovery/QuickActionPicker;->loadPackageIcon(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const-string v4, "quick_action_unassigned"

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s6:Ljava/lang/String;

    const-string v6, "__quick.none__"

    invoke-static {v0, v8, v4, v5, v6}, Lcom/jmgo/setting/recovery/QuickActionPicker;->makeEntry(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jmgo/setting/module/general/AppButton/ButtonApp;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v2}, Lcom/jmgo/setting/recovery/QuickActionOrder;->reorder(Ljava/util/List;)V

    return-object v2
.end method

.method private static getSettingsBoundPseudo(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;)Ljava/lang/String;
    .locals 5

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->isSettingsShortPickerMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v1, "settings_short_605_mode"

    const-string v2, "settings_short_605_package"

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->isSettingsLongPickerMode()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v1, "settings_long_605_mode"

    const-string v2, "settings_long_605_package"

    :goto_0
    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_5

    const-string v3, "setting_config"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, "LEGACY"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "NONE"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v0, "__quick.none__"

    return-object v0

    :cond_1
    const-string v3, "LEGACY"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v0, "__quick.settings_stock__"

    return-object v0

    :cond_2
    const-string v3, "COMPACT"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v0, "__quick.settings_compact__"

    return-object v0

    :cond_3
    const-string v3, "FULL_SETTINGS"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v0, "__quick.settings_full__"

    return-object v0

    :cond_4
    const-string v3, "QUICK_ACTION"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, ""

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/QuickActionPicker;->actionToPseudoPackage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_5
    const/4 v0, 0x0

    return-object v0
.end method

.method public static handlePseudoPackage(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;Ljava/lang/String;)Z
    .locals 6

    if-eqz p1, :cond_0

    const-string v0, "__quick."

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    const/4 v0, 0x0

    return v0

    :cond_1
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/QuickActionPicker;->handleSettingsPseudo(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->getCurrentDlpIndex()I

    move-result v1

    const/16 v2, 0x2f0

    if-eq v1, v2, :cond_3

    const/16 v2, 0x2f1

    if-eq v1, v2, :cond_4

    const/16 v2, 0x2f2

    if-eq v1, v2, :cond_5

    const/16 v2, 0x2f3

    if-eq v1, v2, :cond_6

    const/16 v2, 0x2f4

    if-eq v1, v2, :cond_7

    goto :goto_0

    :cond_3
    const-string v2, "quick_karaoke_action"

    goto :goto_1

    :cond_4
    const-string v2, "quick_cast_action"

    goto :goto_1

    :cond_5
    const-string v2, "quick_blue_action"

    goto :goto_1

    :cond_6
    const-string v2, "quick_green_action"

    goto :goto_1

    :cond_7
    const-string v2, "quick_yellow_action"

    :goto_1
    invoke-static {p1}, Lcom/jmgo/setting/recovery/QuickActionPicker;->pseudoToAction(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-static {v3}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isInterceptAction(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "setting_config"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {v0}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/projector/ApiDlpManager;

    move-result-object v4

    const-string v5, "com.jmgo.setting.clone"

    invoke-virtual {v4, v1, v5}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->setString(ILjava/lang/String;)I

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->syncForModes(Landroid/content/Context;)V

    const/4 v0, 0x1

    return v0
.end method

.method private static handleSettingsPseudo(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;Ljava/lang/String;)Z
    .locals 7

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->isSettingsShortPickerMode()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "settings_short_605_mode"

    const-string v2, "settings_short_605_package"

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->isSettingsLongPickerMode()Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "settings_long_605_mode"

    const-string v2, "settings_long_605_package"

    :goto_0
    const-string v3, "__quick.none__"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v3, "NONE"

    const-string v4, ""

    goto :goto_1

    :cond_1
    const-string v3, "__quick.settings_stock__"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v3, "LEGACY"

    const-string v4, ""

    goto :goto_1

    :cond_2
    const-string v3, "__quick.settings_compact__"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v3, "COMPACT"

    const-string v4, ""

    goto :goto_1

    :cond_3
    const-string v3, "__quick.settings_full__"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v3, "FULL_SETTINGS"

    const-string v4, ""

    goto :goto_1

    :cond_4
    invoke-static {p1}, Lcom/jmgo/setting/recovery/QuickActionPicker;->pseudoToAction(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_5

    const-string v3, "QUICK_ACTION"

    :goto_1
    const-string v5, "setting_config"

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->syncForModes(Landroid/content/Context;)V

    const/4 v0, 0x1

    return v0

    :cond_5
    const/4 v0, 0x0

    return v0
.end method

.method public static isApertureSupported()Z
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseVideoOption()Ljava/lang/String;

    move-result-object v0

    const-string v1, "aperture"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method

.method public static isOwnedQuickSlot(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;)Z
    .locals 3

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->getCurrentDlpIndex()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->getDlpPackage(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.jmgo.setting.clone"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isQuickActionBound(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;Ljava/lang/String;)Z
    .locals 5

    invoke-static {}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->isPicking()Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->boundPseudo(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_0
    if-eqz p1, :cond_7

    const-string v0, "__quick."

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    if-eqz p0, :cond_7

    invoke-static {p0}, Lcom/jmgo/setting/recovery/QuickActionPicker;->getSettingsBoundPseudo(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/QuickActionPicker;->isOwnedQuickSlot(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->getCurrentDlpIndex()I

    move-result v1

    const/16 v2, 0x2f0

    if-eq v1, v2, :cond_2

    const/16 v2, 0x2f1

    if-eq v1, v2, :cond_3

    const/16 v2, 0x2f2

    if-eq v1, v2, :cond_4

    const/16 v2, 0x2f3

    if-eq v1, v2, :cond_5

    const/16 v2, 0x2f4

    if-eq v1, v2, :cond_6

    goto :goto_1

    :cond_2
    const-string v2, "quick_karaoke_action"

    goto :goto_0

    :cond_3
    const-string v2, "quick_cast_action"

    goto :goto_0

    :cond_4
    const-string v2, "quick_blue_action"

    goto :goto_0

    :cond_5
    const-string v2, "quick_green_action"

    goto :goto_0

    :cond_6
    const-string v2, "quick_yellow_action"

    :goto_0
    const-string v3, "setting_config"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    invoke-static {v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isInterceptAction(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-static {v0}, Lcom/jmgo/setting/recovery/QuickActionPicker;->actionToPseudoPackage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method public static isQuickAssigned(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;)Z
    .locals 4

    if-eqz p0, :cond_5

    invoke-static {p0}, Lcom/jmgo/setting/recovery/QuickActionPicker;->isOwnedQuickSlot(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->getCurrentDlpIndex()I

    move-result v1

    const/16 v2, 0x2f0

    if-eq v1, v2, :cond_0

    const/16 v2, 0x2f1

    if-eq v1, v2, :cond_1

    const/16 v2, 0x2f2

    if-eq v1, v2, :cond_2

    const/16 v2, 0x2f3

    if-eq v1, v2, :cond_3

    const/16 v2, 0x2f4

    if-eq v1, v2, :cond_4

    goto :goto_1

    :cond_0
    const-string v2, "quick_karaoke_action"

    goto :goto_0

    :cond_1
    const-string v2, "quick_cast_action"

    goto :goto_0

    :cond_2
    const-string v2, "quick_blue_action"

    goto :goto_0

    :cond_3
    const-string v2, "quick_green_action"

    goto :goto_0

    :cond_4
    const-string v2, "quick_yellow_action"

    :goto_0
    const-string v3, "setting_config"

    const/4 v1, 0x0

    invoke-virtual {v0, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-static {v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->isInterceptAction(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x1

    return v0

    :cond_5
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method private static loadAssetIcon(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 2

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/graphics/drawable/Drawable;->createFromStream(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    return-object v1

    :catch_0
    move-exception v0

    :cond_0
    return-object p2
.end method

.method private static loadPackageIcon(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    return-object v0

    :catch_0
    move-exception v0

    :cond_0
    return-object p2
.end method

.method private static makeEntry(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jmgo/setting/module/general/AppButton/ButtonApp;
    .locals 2

    invoke-static {p0, p2, p3}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getLocalizedString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lcom/jmgo/setting/module/general/AppButton/ButtonApp;

    invoke-direct {v0, p1, p2, p4}, Lcom/jmgo/setting/module/general/AppButton/ButtonApp;-><init>(Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static pseudoToAction(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "__quick.memc_cycle__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "MEMC_CYCLE"

    return-object v0

    :cond_0
    const-string v0, "__quick.open_recents__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "OPEN_RECENTS"

    return-object v0

    :cond_1
    const-string v0, "__quick.next_active_input__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v0, "NEXT_ACTIVE_INPUT"

    return-object v0

    :cond_2
    const-string v0, "__quick.smart_brightness_up__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v0, "SMART_BRIGHTNESS_UP"

    return-object v0

    :cond_3
    const-string v0, "__quick.smart_brightness_down__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v0, "SMART_BRIGHTNESS_DOWN"

    return-object v0

    :cond_4
    const-string v0, "__quick.settings_compact__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v0, "OPEN_COMPACT"

    return-object v0

    :cond_5
    const-string v0, "__quick.settings_full__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v0, "OPEN_FULL"

    return-object v0

    :cond_6
    const-string v0, "__quick.brightness_up__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v0, "BRIGHTNESS_UP"

    return-object v0

    :cond_7
    const-string v0, "__quick.brightness_down__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v0, "BRIGHTNESS_DOWN"

    return-object v0

    :cond_8
    const-string v0, "__quick.aperture_up__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string v0, "APERTURE_UP"

    return-object v0

    :cond_9
    const-string v0, "__quick.aperture_down__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v0, "APERTURE_DOWN"

    return-object v0

    :cond_a
    const/4 v0, 0x0

    return-object v0
.end method

.method public static resolveActionLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "MEMC_CYCLE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s2:Ljava/lang/String;

    return-object v0

    :cond_0
    const-string v0, "OPEN_RECENTS"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s7:Ljava/lang/String;

    return-object v0

    :cond_1
    invoke-static {p1}, Lcom/jmgo/setting/recovery/InputCycleController;->resolveActionLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    return-object v0

    :cond_2
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SmartLightController;->resolveActionLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    return-object v0

    :cond_3
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "STOCK_SETTINGS"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v0, "settings_long_605_legacy"

    const-string v1, "Stock menu"

    goto :goto_0

    :cond_4
    const-string v0, "OPEN_COMPACT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v0, "settings_button_short_compact"

    const-string v1, "Compact menu"

    goto :goto_0

    :cond_5
    const-string v0, "OPEN_FULL"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v0, "settings_long_605_full"

    const-string v1, "Full menu"

    goto :goto_0

    :cond_6
    const-string v0, "BRIGHTNESS_UP"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v0, "quick_brightness_up"

    const-string v1, "Brightness +"

    goto :goto_0

    :cond_7
    const-string v0, "BRIGHTNESS_DOWN"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v0, "quick_brightness_down"

    const-string v1, "Brightness -"

    goto :goto_0

    :cond_8
    const-string v0, "APERTURE_UP"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string v0, "quick_aperture_up"

    const-string v1, "Aperture +"

    goto :goto_0

    :cond_9
    const-string v0, "APERTURE_DOWN"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v0, "quick_aperture_down"

    const-string v1, "Aperture -"

    :goto_0
    invoke-static {p0, v0, v1}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getLocalizedString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_a
    const/4 v0, 0x0

    return-object v0
.end method

.method public static resolveAssignedActionLabel(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-static {p1}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.jmgo.setting.clone"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {p0, p2}, Lcom/jmgo/setting/recovery/QuickActionPicker;->resolveActionLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static shouldInject(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;)Z
    .locals 2

    invoke-static {}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->isPicking()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->isSettingsShortPickerMode()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->isSettingsLongPickerMode()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->getCurrentDlpIndex()I

    move-result v0

    const/16 v1, 0x2f0

    if-eq v0, v1, :cond_1

    const/16 v1, 0x2f1

    if-eq v0, v1, :cond_1

    const/16 v1, 0x2f2

    if-eq v0, v1, :cond_1

    const/16 v1, 0x2f3

    if-eq v0, v1, :cond_1

    const/16 v1, 0x2f4

    if-eq v0, v1, :cond_2

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method
