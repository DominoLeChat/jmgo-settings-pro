.class public final Lcom/jmgo/setting/recovery/JmgoTempModule;
.super Lcom/jmgo/setting/module/ModuleView;
.source "JmgoTempModule.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/lifecycle/LifecycleOwner;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/jmgo/setting/module/ModuleView;-><init>(Landroid/content/Context;Landroidx/lifecycle/LifecycleOwner;)V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 4

    new-instance v0, Lcom/jmgo/setting/widget/ConfigLinearLayout;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    const v3, 0x7f1202e1

    invoke-direct {v0, v1, v2, v3}, Lcom/jmgo/setting/widget/ConfigLinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget/ConfigLinearLayout;->setScrollInTouchMode(Z)V

    invoke-virtual {v0, v1, v1}, Lcom/jmgo/setting/widget/ConfigLinearLayout;->setPageStyle(ZZ)V

    return-object v0
.end method

.method public onPause()V
    .locals 1

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/JmgoTempDetailScreen;->stop(Landroid/view/View;)V

    invoke-super {p0}, Lcom/jmgo/setting/module/ModuleView;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 1

    invoke-super {p0}, Lcom/jmgo/setting/module/ModuleView;->onResume()V

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/JmgoTempDetailScreen;->start(Landroid/view/View;)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;)V
    .locals 2

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/JmgoTempDetailScreen;->attach(Landroid/view/ViewGroup;Landroid/content/Context;)V

    return-void
.end method
