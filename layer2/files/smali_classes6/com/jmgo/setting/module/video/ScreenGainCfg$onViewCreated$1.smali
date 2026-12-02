.class final Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ScreenGainCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/ScreenGainCfg;->onViewCreated(Landroid/view/View;)V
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
.field final synthetic this$0:Lcom/jmgo/setting/module/video/ScreenGainCfg;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/video/ScreenGainCfg;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenGainCfg;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/view/KeyEvent;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;->invoke(Landroid/view/KeyEvent;)V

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
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenGainCfg;

    invoke-static {v0}, Lcom/jmgo/setting/module/video/ScreenGainCfg;->access$getScreenGainSeek$p(Lcom/jmgo/setting/module/video/ScreenGainCfg;)Landroid/widget/SeekBar;

    move-result-object v0

    const-string v1, "screenGainSeek"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_0
    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    .line 3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    if-nez v3, :cond_8

    .line 4
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v3

    const/16 v4, 0x15

    const/4 v5, 0x1

    if-eq v3, v4, :cond_7

    const/16 v4, 0x16

    if-eq v3, v4, :cond_5

    const/16 v0, 0x52

    if-eq v3, v0, :cond_1

    goto/16 :goto_2

    .line 5
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    const/4 v3, 0x0

    if-lt v0, v5, :cond_4

    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenGainCfg;

    invoke-static {v0}, Lcom/jmgo/setting/module/video/ScreenGainCfg;->access$isResetting$p(Lcom/jmgo/setting/module/video/ScreenGainCfg;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 6
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenGainCfg;

    invoke-static {p1, v5}, Lcom/jmgo/setting/module/video/ScreenGainCfg;->access$setResetting$p(Lcom/jmgo/setting/module/video/ScreenGainCfg;Z)V

    .line 7
    sget-object p1, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenGainCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object p1

    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenGainCfg;

    invoke-static {v0}, Lcom/jmgo/setting/module/video/ScreenGainCfg;->access$getEnterValue$p(Lcom/jmgo/setting/module/video/ScreenGainCfg;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->setScreenGain(I)V

    .line 8
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenGainCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/ScreenGainCfg;->access$getScreenGainSeek$p(Lcom/jmgo/setting/module/video/ScreenGainCfg;)Landroid/widget/SeekBar;

    move-result-object p1

    if-nez p1, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v2

    :cond_2
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenGainCfg;

    invoke-static {v0}, Lcom/jmgo/setting/module/video/ScreenGainCfg;->access$getEnterValue$p(Lcom/jmgo/setting/module/video/ScreenGainCfg;)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    const/high16 v4, 0x3f000000    # 0.5f

    sub-float/2addr v0, v4

    const v4, 0x3dcccccd    # 0.1f

    div-float/2addr v0, v4

    invoke-static {v0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 9
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenGainCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/ScreenGainCfg;->access$getScreenGainText$p(Lcom/jmgo/setting/module/video/ScreenGainCfg;)Landroid/widget/TextView;

    move-result-object p1

    if-nez p1, :cond_3

    const-string p1, "screenGainText"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    move-object v2, p1

    :goto_0
    new-array p1, v5, [Ljava/lang/Object;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenGainCfg;

    invoke-static {v0}, Lcom/jmgo/setting/module/video/ScreenGainCfg;->access$getEnterValue$p(Lcom/jmgo/setting/module/video/ScreenGainCfg;)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, p1, v3

    invoke-static {p1, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%.1f"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "format(this, *args)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 10
    :cond_4
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_8

    .line 11
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenGainCfg;

    invoke-static {p1, v3}, Lcom/jmgo/setting/module/video/ScreenGainCfg;->access$setResetting$p(Lcom/jmgo/setting/module/video/ScreenGainCfg;Z)V

    goto :goto_2

    .line 12
    :cond_5
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenGainCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/ScreenGainCfg;->access$getScreenGainSeek$p(Lcom/jmgo/setting/module/video/ScreenGainCfg;)Landroid/widget/SeekBar;

    move-result-object p1

    if-nez p1, :cond_6

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    move-object v2, p1

    :goto_1
    invoke-virtual {v2}, Landroid/widget/SeekBar;->getMax()I

    move-result p1

    if-ge v0, p1, :cond_8

    .line 13
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenGainCfg;

    add-int/2addr v0, v5

    invoke-static {p1, v0}, Lcom/jmgo/setting/module/video/ScreenGainCfg;->access$changeProgress(Lcom/jmgo/setting/module/video/ScreenGainCfg;I)V

    goto :goto_2

    :cond_7
    if-lez v0, :cond_8

    .line 14
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenGainCfg;

    sub-int/2addr v0, v5

    invoke-static {p1, v0}, Lcom/jmgo/setting/module/video/ScreenGainCfg;->access$changeProgress(Lcom/jmgo/setting/module/video/ScreenGainCfg;I)V

    :cond_8
    :goto_2
    return-void
.end method
