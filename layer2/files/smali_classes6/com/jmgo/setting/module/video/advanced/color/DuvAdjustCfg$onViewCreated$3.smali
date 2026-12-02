.class public final Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$3;
.super Ljava/lang/Object;
.source "DuvAdjustCfg.kt"

# interfaces
.implements Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;->onViewCreated(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$3",
        "Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;",
        "onSeekbarChange",
        "",
        "scrollMixItem",
        "Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;",
        "index",
        "",
        "app_release"
    }
    k = 0x1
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

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSeekbarChange(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;I)V
    .locals 7
    .param p1    # Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "scrollMixItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "index = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DuvAdjustCfg"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getType()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CCT"

    .line 3
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "  "

    if-eqz v0, :cond_2

    .line 4
    sget-object p1, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->setCct(I)V

    .line 5
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;->access$getDuvView$p(Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;)Lcom/jmgo/setting/widget/DuvView2;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x59d8

    int-to-float v0, v0

    int-to-float v1, p2

    sub-float/2addr v0, v1

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/DuvView2;->setXValue(F)V

    .line 6
    :goto_0
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;->access$getTvCct$p(Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;)Landroid/widget/TextView;

    move-result-object p1

    if-nez p1, :cond_1

    goto/16 :goto_2

    .line 7
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f110862

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 8
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_2

    :cond_2
    const-string v0, "DUV"

    .line 9
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    int-to-double v3, p2

    const-wide v5, 0x408f400000000000L    # 1000.0

    div-double/2addr v3, v5

    .line 10
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "index double = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 11
    sget-object p1, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->setDuv(Ljava/lang/String;)V

    .line 12
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;->access$getDuvView$p(Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;)Lcom/jmgo/setting/widget/DuvView2;

    move-result-object p1

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    int-to-float p2, p2

    float-to-double v0, p2

    const-wide/high16 v5, 0x3ff9000000000000L    # 1.5625

    mul-double v0, v0, v5

    double-to-float p2, v0

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/widget/DuvView2;->setYOffset(F)V

    .line 13
    :goto_1
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;->access$getTvDuv$p(Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;)Landroid/widget/TextView;

    move-result-object p1

    if-nez p1, :cond_4

    goto :goto_2

    .line 14
    :cond_4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f110863

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    invoke-static {v0, v3, v4}, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;->access$getDuvText(Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 15
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    :goto_2
    return-void
.end method
