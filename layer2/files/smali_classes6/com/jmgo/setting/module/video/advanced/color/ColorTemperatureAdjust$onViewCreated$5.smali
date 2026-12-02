.class final Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$5;
.super Lkotlin/jvm/internal/Lambda;
.source "ColorTemperatureAdjust.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->onViewCreated(Landroid/view/View;)V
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
.field final synthetic this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$5;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/view/KeyEvent;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$5;->invoke(Landroid/view/KeyEvent;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Landroid/view/KeyEvent;)V
    .locals 3
    .param p1    # Landroid/view/KeyEvent;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "keyEvent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    sget-object v0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->Companion:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$Companion;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$Companion;->isResetting()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p1, "setOnKeyCodeListener"

    const-string v0, "isResetting = true ,return"

    .line 3
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_1

    .line 5
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    const/16 v2, 0x52

    if-ne v1, v2, :cond_1

    .line 6
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-lez p1, :cond_1

    const/4 p1, 0x1

    .line 7
    invoke-virtual {v0, p1}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$Companion;->setResetting(Z)V

    .line 8
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$5;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->access$restoreValue(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;)V

    :cond_1
    return-void
.end method
