.class public final Lcom/jmgo/setting/recovery/CustomMenuNavigation;
.super Ljava/lang/Object;
.source "CustomMenuNavigation.java"


# direct methods
.method public static openFourthLevel(Lcom/jmgo/setting/module/ModuleView;Lcom/jmgo/setting/widget/ConfigItem;Lcom/jmgo/setting/module/ModuleView;I)V
    .locals 2

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    invoke-virtual {p1, p3}, Landroid/widget/RelativeLayout;->setId(I)V

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getOperator()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/jmgo/setting/vm/MainLiveData;->getData()Lcom/jmgo/setting/vm/MainData;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, p3}, Lcom/jmgo/setting/vm/MainData;->setMFourthVIewItemId(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Lcom/jmgo/setting/vm/MainLiveData;->setOperation(Lcom/jmgo/setting/module/ModuleView;Z)V

    :cond_0
    return-void
.end method

.method public static openSecondLevel(Lcom/jmgo/setting/module/ModuleView;Lcom/jmgo/setting/widget/ConfigItem;Lcom/jmgo/setting/module/ModuleView;I)V
    .locals 2

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    invoke-virtual {p1, p3}, Landroid/widget/RelativeLayout;->setId(I)V

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getOperator()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/jmgo/setting/vm/MainLiveData;->getData()Lcom/jmgo/setting/vm/MainData;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, p3}, Lcom/jmgo/setting/vm/MainData;->setMModuleItemId(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Lcom/jmgo/setting/vm/MainLiveData;->setOperation(Lcom/jmgo/setting/module/ModuleView;Z)V

    :cond_0
    return-void
.end method

.method public static openThirdLevel(Lcom/jmgo/setting/module/ModuleView;Lcom/jmgo/setting/widget/ConfigItem;Lcom/jmgo/setting/module/ModuleView;I)V
    .locals 2

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    invoke-virtual {p1, p3}, Landroid/widget/RelativeLayout;->setId(I)V

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getOperator()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/jmgo/setting/vm/MainLiveData;->getData()Lcom/jmgo/setting/vm/MainData;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, p3}, Lcom/jmgo/setting/vm/MainData;->setMThirdVIewItemId(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Lcom/jmgo/setting/vm/MainLiveData;->setOperation(Lcom/jmgo/setting/module/ModuleView;Z)V

    :cond_0
    return-void
.end method
