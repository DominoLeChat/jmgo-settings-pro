.class final Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ScreenSizeCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/ScreenSizeCfg;->onViewCreated(Landroid/view/View;)V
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
.field final synthetic this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/video/ScreenSizeCfg;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/view/KeyEvent;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;->invoke(Landroid/view/KeyEvent;)V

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
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    invoke-static {v0}, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->access$getScreenSizeSeek$p(Lcom/jmgo/setting/module/video/ScreenSizeCfg;)Landroid/widget/SeekBar;

    move-result-object v0

    const-string v1, "screenSizeSeek"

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

    if-lt v0, v5, :cond_4

    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    invoke-static {v0}, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->access$isResetting$p(Lcom/jmgo/setting/module/video/ScreenSizeCfg;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 6
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    invoke-static {p1, v5}, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->access$setResetting$p(Lcom/jmgo/setting/module/video/ScreenSizeCfg;Z)V

    .line 7
    sget-object p1, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object p1

    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    invoke-static {v0}, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->access$getEnterValue$p(Lcom/jmgo/setting/module/video/ScreenSizeCfg;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->setScreenSize(I)V

    .line 8
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->access$getScreenSizeSeek$p(Lcom/jmgo/setting/module/video/ScreenSizeCfg;)Landroid/widget/SeekBar;

    move-result-object p1

    if-nez p1, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v2

    :cond_2
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    invoke-static {v0}, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->access$getEnterValue$p(Lcom/jmgo/setting/module/video/ScreenSizeCfg;)I

    move-result v0

    add-int/lit8 v0, v0, -0x3c

    div-int/lit8 v0, v0, 0xa

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 9
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->access$getScreenSizeText$p(Lcom/jmgo/setting/module/video/ScreenSizeCfg;)Landroid/widget/TextView;

    move-result-object p1

    if-nez p1, :cond_3

    const-string p1, "screenSizeText"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    move-object v2, p1

    :goto_0
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->access$getEnterValue$p(Lcom/jmgo/setting/module/video/ScreenSizeCfg;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 10
    :cond_4
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_8

    .line 11
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->access$setResetting$p(Lcom/jmgo/setting/module/video/ScreenSizeCfg;Z)V

    goto :goto_2

    .line 12
    :cond_5
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->access$getScreenSizeSeek$p(Lcom/jmgo/setting/module/video/ScreenSizeCfg;)Landroid/widget/SeekBar;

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
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    add-int/2addr v0, v5

    invoke-static {p1, v0}, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->access$changeProgress(Lcom/jmgo/setting/module/video/ScreenSizeCfg;I)V

    goto :goto_2

    :cond_7
    if-lez v0, :cond_8

    .line 14
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    sub-int/2addr v0, v5

    invoke-static {p1, v0}, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->access$changeProgress(Lcom/jmgo/setting/module/video/ScreenSizeCfg;I)V

    :cond_8
    :goto_2
    return-void
.end method
