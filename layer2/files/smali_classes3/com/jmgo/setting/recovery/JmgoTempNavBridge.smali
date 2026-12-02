.class public final Lcom/jmgo/setting/recovery/JmgoTempNavBridge;
.super Ljava/lang/Object;
.source "JmgoTempNavBridge.java"


# direct methods
.method public static insert(Lcom/jmgo/setting/LifecycleDialog;Ljava/util/List;)V
    .locals 10

    invoke-static {}, Lcom/jmgo/setting/plus/Plus;->isStockLayout()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_4

    invoke-static {p1}, Lcom/jmgo/setting/recovery/JmgoTempNavBridge;->promoteGeneral(Ljava/util/List;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/jmgo/setting/ModuleBean;

    invoke-virtual {v3}, Lcom/jmgo/setting/ModuleBean;->getTitle()Ljava/lang/String;

    move-result-object v4

    const-string v5, "JMGO Temp"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual {v3}, Lcom/jmgo/setting/ModuleBean;->getModuleView()Lcom/jmgo/setting/module/ModuleView;

    move-result-object v4

    instance-of v4, v4, Lcom/jmgo/setting/module/system/SystemPage;

    if-eqz v4, :cond_1

    move v2, v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "jmgo_temp_nav_icon"

    const-string v7, "drawable"

    invoke-virtual {v4, v6, v7, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_3

    const v4, 0x7f080496

    :cond_3
    new-instance v5, Lcom/jmgo/setting/recovery/JmgoTempModule;

    invoke-direct {v5, v3, p0}, Lcom/jmgo/setting/recovery/JmgoTempModule;-><init>(Landroid/content/Context;Landroidx/lifecycle/LifecycleOwner;)V

    new-instance v6, Lcom/jmgo/setting/ModuleBean;

    const-string v7, "JMGO Temp"

    invoke-direct {v6, v7, v4, v5}, Lcom/jmgo/setting/ModuleBean;-><init>(Ljava/lang/String;ILcom/jmgo/setting/module/ModuleView;)V

    invoke-interface {p1, v2, v6}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_4
    return-void
.end method

.method private static promoteGeneral(Ljava/util/List;)V
    .locals 5

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jmgo/setting/ModuleBean;

    invoke-virtual {v2}, Lcom/jmgo/setting/ModuleBean;->getModuleView()Lcom/jmgo/setting/module/ModuleView;

    move-result-object v3

    instance-of v3, v3, Lcom/jmgo/setting/module/general/GeneralPage;

    if-eqz v3, :cond_1

    if-eqz v1, :cond_0

    invoke-interface {p0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v4

    const/4 v3, 0x0

    invoke-interface {p0, v3, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method
