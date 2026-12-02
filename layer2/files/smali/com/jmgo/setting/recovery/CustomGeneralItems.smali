.class public final Lcom/jmgo/setting/recovery/CustomGeneralItems;
.super Ljava/lang/Object;
.source "CustomGeneralItems.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addCustomItems(Lcom/jmgo/setting/module/general/GeneralPage;Landroid/view/View;)V
    .locals 10

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    instance-of v0, p1, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    move-object v0, p1

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    :try_start_0
    new-instance v4, Lcom/jmgo/setting/widget/ConfigItem;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x6

    const/4 v9, 0x0

    move-object v5, v1

    invoke-direct/range {v4 .. v9}, Lcom/jmgo/setting/widget/ConfigItem;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "background_app_retention"

    const-string v6, "string"

    invoke-virtual {v2, v5, v6, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, "Keep background apps"

    :goto_0
    const-string v3, "toggle"

    new-instance v5, Lcom/jmgo/setting/recovery/BackgroundAppRetentionListener;

    invoke-direct {v5, v1}, Lcom/jmgo/setting/recovery/BackgroundAppRetentionListener;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3, v2, v5}, Lcom/jmgo/setting/widget/ConfigItem;->buildToggle(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function2;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v2

    invoke-static {}, Lcom/jmgo/setting/recovery/BackgroundAppRetentionController;->isEnabled()Z

    move-result v1

    invoke-virtual {v2, v1}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    invoke-static {v0, v2}, Lcom/jmgo/setting/utils/ViewExtKt;->addConfigItem(Landroid/widget/LinearLayout;Lcom/jmgo/setting/widget/ConfigItem;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :try_start_1
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/jmgo/setting/widget/ConfigItem;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x6

    const/4 v9, 0x0

    move-object v5, v1

    invoke-direct/range {v4 .. v9}, Lcom/jmgo/setting/widget/ConfigItem;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "regional_warning_block"

    const-string v6, "string"

    invoke-virtual {v2, v5, v6, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    const-string v2, "Hide blocking window"

    :goto_1
    invoke-static {v2}, Lcom/jmgo/setting/recovery/HdrScreenControls;->regionalTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "toggle"

    new-instance v5, Lcom/jmgo/setting/recovery/RegionalWarningListener;

    invoke-direct {v5, v1}, Lcom/jmgo/setting/recovery/RegionalWarningListener;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3, v2, v5}, Lcom/jmgo/setting/widget/ConfigItem;->buildToggle(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function2;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    invoke-static {v0, v2}, Lcom/jmgo/setting/utils/ViewExtKt;->addConfigItem(Landroid/widget/LinearLayout;Lcom/jmgo/setting/widget/ConfigItem;)V

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/RegionalWarningController;->refresh(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_2
    invoke-static {p1}, Lcom/jmgo/setting/recovery/ProtectionMenuEntry;->attach(Landroid/view/View;)V

    return-void
.end method

.method public static moveAfterTransparency(Landroid/view/View;I)V
    .locals 5

    check-cast p0, Landroid/widget/LinearLayout;

    const v0, 0x7f0a06f3

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v1

    if-ltz v1, :cond_0

    add-int/lit8 v1, v1, 0x1

    if-gt v1, p1, :cond_0

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    sub-int/2addr v2, p1

    :goto_0
    if-lez v2, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    invoke-virtual {p0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method
