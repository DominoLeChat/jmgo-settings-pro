.class final Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$3;
.super Lkotlin/jvm/internal/Lambda;
.source "ApertureAdjustmentCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->onViewCreated(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroid/view/KeyEvent;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "keyEvent",
        "Landroid/view/KeyEvent;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x7,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/view/KeyEvent;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$3;->invoke(Landroid/view/KeyEvent;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Landroid/view/KeyEvent;)V
    .locals 6
    .param p1    # Landroid/view/KeyEvent;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "keyEvent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_a

    .line 3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 v0, 0x52

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq p1, v0, :cond_7

    const/16 v0, 0x260

    if-eq p1, v0, :cond_6

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_4

    .line 4
    :pswitch_0
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->access$getMGroup$p(Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;)Lcom/jmgo/setting/widget/ConfigLinearLayout;

    move-result-object p1

    const-string v0, "mGroup"

    if-nez p1, :cond_0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_0
    const-string v4, "aperture_adjustment"

    invoke-virtual {p1, v4}, Lcom/jmgo/setting/widget/ConfigLinearLayout;->getConfigItemGroup(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 5
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    :cond_1
    const/4 p1, 0x0

    goto :goto_0

    .line 6
    :cond_2
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/jmgo/setting/widget/ConfigItem;

    .line 7
    invoke-virtual {v5}, Landroid/widget/RelativeLayout;->hasFocus()Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 p1, 0x1

    :goto_0
    if-nez p1, :cond_4

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_a

    .line 8
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->access$getMGroup$p(Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;)Lcom/jmgo/setting/widget/ConfigLinearLayout;

    move-result-object p1

    if-nez p1, :cond_5

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    move-object v1, p1

    :goto_2
    invoke-virtual {v1, v4}, Lcom/jmgo/setting/widget/ConfigLinearLayout;->getGroupChecked(Ljava/lang/String;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object p1

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->requestFocusFromTouch()Z

    goto :goto_4

    .line 9
    :cond_6
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/ModuleView;->getSettingViewModel()Lcom/jmgo/setting/vm/SettingViewModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/vm/SettingViewModel;->getMainLiveData()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/vm/MainLiveData;->exit(Z)V

    goto :goto_4

    .line 10
    :cond_7
    sget-object p1, Lcom/jmgo/setting/data/video/ApertureAdjustData;->Companion:Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/ApertureAdjustData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/ApertureAdjustData;->getApertureAdjust()Lcom/jmgo/setting/data/video/ApertureAdjustBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/ApertureAdjustBean;->getDAper()I

    move-result v0

    if-ne v0, v2, :cond_8

    .line 11
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/ApertureAdjustData;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/jmgo/setting/data/video/ApertureAdjustData;->setDAper(I)V

    .line 12
    :cond_8
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/ApertureAdjustData;

    move-result-object p1

    iget-object v0, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-static {v0}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->access$getFunctions$p(Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;)[I

    move-result-object v0

    if-nez v0, :cond_9

    const-string v0, "functions"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_3

    :cond_9
    move-object v1, v0

    :goto_3
    aget v0, v1, v3

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/ApertureAdjustData;->setApertureGear(I)V

    .line 13
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-static {p1, v3}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->access$setText(Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;I)V

    .line 14
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-static {p1, v3}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->access$setImage(Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;I)V

    :cond_a
    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
