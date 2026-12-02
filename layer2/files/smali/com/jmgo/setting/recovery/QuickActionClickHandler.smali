.class public final Lcom/jmgo/setting/recovery/QuickActionClickHandler;
.super Lkotlin/jvm/internal/Lambda;
.source "QuickActionClickHandler.java"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field private final context:Landroid/content/Context;

.field private final root:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/QuickActionClickHandler;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/QuickActionClickHandler;->root:Landroid/view/View;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method

.method private static refreshRecycler(Landroid/view/View;)V
    .locals 1

    instance-of v0, p0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/QuickActionClickHandler;->invoke(Ljava/lang/String;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Ljava/lang/String;)V
    .locals 5

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->Companion:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData$Companion;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/QuickActionClickHandler;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->isAppBound(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->unbindApp()V

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->bindApp(Ljava/lang/String;)V

    :goto_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/QuickActionClickHandler;->root:Landroid/view/View;

    const v1, 0x7f0a0099

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/QuickActionClickHandler;->refreshRecycler(Landroid/view/View;)V

    const v1, 0x7f0a06f2

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/QuickActionClickHandler;->refreshRecycler(Landroid/view/View;)V

    return-void
.end method
