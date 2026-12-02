.class public final Lcom/jmgo/setting/recovery/RemoteButtonCfg;
.super Lcom/jmgo/setting/module/ModuleView;
.source "RemoteButtonCfg.java"


# instance fields
.field private longItem:Lcom/jmgo/setting/widget/ConfigItem;

.field private parentPage:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

.field private remoteCode:I

.field private shortItem:Lcom/jmgo/setting/widget/ConfigItem;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/ModuleView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/jmgo/setting/recovery/RemoteButtonCfg;->parentPage:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

    iput p3, p0, Lcom/jmgo/setting/recovery/RemoteButtonCfg;->remoteCode:I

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

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteButtonCfg;->parentPage:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

    return-object v0
.end method

.method public getRemoteCode()I
    .locals 1

    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteButtonCfg;->remoteCode:I

    return v0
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

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/RemoteButtonCfg;->refresh()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->populatePage(Ljava/lang/Object;Landroid/view/View;)V

    return-void
.end method

.method public refresh()V
    .locals 0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->refreshPage(Ljava/lang/Object;)V

    return-void
.end method

.method public registerObserve(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 0

    return-void
.end method
