.class final Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$4;
.super Lkotlin/jvm/internal/Lambda;
.source "DuvAdjustCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;->onViewCreated(Landroid/view/View;)V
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
.field final synthetic this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$4;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/view/KeyEvent;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$4;->invoke(Landroid/view/KeyEvent;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Landroid/view/KeyEvent;)V
    .locals 2
    .param p1    # Landroid/view/KeyEvent;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "keyEvent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x52

    if-ne v0, v1, :cond_2

    .line 3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 4
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$4;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;->setRepeatCount(I)V

    .line 5
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$4;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;->getRepeatCount()I

    move-result p1

    const/4 v0, 0x5

    if-ne p1, v0, :cond_2

    .line 6
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$4;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;->access$resetValue(Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;)V

    goto :goto_0

    .line 7
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$4;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    .line 8
    sget-object p1, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;->Companion:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$Companion;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$Companion;->isResetting()Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 9
    :cond_1
    invoke-virtual {p1, v0}, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$Companion;->setResetting(Z)V

    .line 10
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$4;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;->access$restoreValue(Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;)V

    :cond_2
    :goto_0
    return-void
.end method
