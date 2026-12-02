.class public final Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;
.super Ljava/lang/Object;
.source "ScrollMixView.kt"

# interfaces
.implements Lcom/jmgo/setting/widget/OnSeekBarChangeListenerAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/widget7/ScrollMixView;->makeItem(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\"\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\u000b"
    }
    d2 = {
        "com/jmgo/setting/widget7/ScrollMixView$makeItem$1",
        "Lcom/jmgo/setting/widget/OnSeekBarChangeListenerAdapter;",
        "onProgressChanged",
        "",
        "seekBar",
        "Landroid/widget/SeekBar;",
        "progress",
        "",
        "fromUser",
        "",
        "onStopTrackingTouch",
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
.field final synthetic $item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

.field final synthetic $view:Landroid/view/View;

.field final synthetic this$0:Lcom/jmgo/setting/widget7/ScrollMixView;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Lcom/jmgo/setting/widget7/ScrollMixView;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    iput-object p2, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->this$0:Lcom/jmgo/setting/widget7/ScrollMixView;

    iput-object p3, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 6
    .param p1    # Landroid/widget/SeekBar;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    if-nez p3, :cond_0

    return-void

    .line 1
    :cond_0
    iget-object p3, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {p3}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result p3

    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getAdjust()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->this$0:Lcom/jmgo/setting/widget7/ScrollMixView;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget7/ScrollMixView;->getMinValue()I

    move-result v0

    :goto_0
    sub-int/2addr p3, v0

    .line 2
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TYPE_SEEK"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_9

    .line 3
    sget-object v0, Lcom/jmgo/setting/module/light/LightCfg70;->Companion:Lcom/jmgo/setting/module/light/LightCfg70$Companion;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/light/LightCfg70$Companion;->isIrisDiaphragm()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    .line 4
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->this$0:Lcom/jmgo/setting/widget7/ScrollMixView;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget7/ScrollMixView;->getShowLightReduceTip()Z

    move-result v0

    if-eqz v0, :cond_2

    if-ge p2, p3, :cond_2

    .line 5
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->this$0:Lcom/jmgo/setting/widget7/ScrollMixView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v4, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->this$0:Lcom/jmgo/setting/widget7/ScrollMixView;

    invoke-virtual {v4}, Landroid/widget/ScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f11036e

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v0, v4, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 6
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->this$0:Lcom/jmgo/setting/widget7/ScrollMixView;

    invoke-virtual {v0, v3}, Lcom/jmgo/setting/widget7/ScrollMixView;->setShowLightReduceTip(Z)V

    :cond_2
    if-le p2, p3, :cond_6

    .line 7
    sget-object v0, Lcom/jmgo/setting/module/video/VideoPage;->Companion:Lcom/jmgo/setting/module/video/VideoPage$Companion;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/video/VideoPage$Companion;->getHasOverlap()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v0

    iget-object v4, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {v4}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxV()I

    move-result v4

    if-ne v0, v4, :cond_6

    .line 8
    iget-object p2, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {p2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxOver()Z

    move-result p2

    if-nez p2, :cond_3

    .line 9
    iget-object p2, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->this$0:Lcom/jmgo/setting/widget7/ScrollMixView;

    invoke-static {p2}, Lcom/jmgo/setting/widget7/ScrollMixView;->access$getMaxOverListener$p(Lcom/jmgo/setting/widget7/ScrollMixView;)Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;

    move-result-object p2

    if-eqz p2, :cond_3

    invoke-interface {p2, v2}, Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;->onMaxOver(Z)V

    .line 10
    :cond_3
    sget-object p2, Lcom/jmgo/setting/data/video/HdrData;->Companion:Lcom/jmgo/setting/data/video/HdrData$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->this$0:Lcom/jmgo/setting/widget7/ScrollMixView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/jmgo/setting/data/video/HdrData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/HdrData;

    move-result-object p2

    invoke-virtual {p2}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p2, Lcom/jmgo/setting/data/video/HdrBean;

    invoke-virtual {p2}, Lcom/jmgo/setting/data/video/HdrBean;->getAutoColorTemp()I

    move-result p2

    if-eq p2, v2, :cond_4

    .line 11
    iget-object p2, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->this$0:Lcom/jmgo/setting/widget7/ScrollMixView;

    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    iget-object v1, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$view:Landroid/view/View;

    invoke-static {p2, v0, v1, v2}, Lcom/jmgo/setting/widget7/ScrollMixView;->access$refreshOverMaxLayout(Lcom/jmgo/setting/widget7/ScrollMixView;Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/view/View;Z)V

    :cond_4
    if-nez p1, :cond_5

    goto :goto_1

    .line 12
    :cond_5
    invoke-virtual {p1, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    :goto_1
    return-void

    :cond_6
    if-ge p2, p3, :cond_9

    .line 13
    sget-object v0, Lcom/jmgo/setting/module/video/VideoPage;->Companion:Lcom/jmgo/setting/module/video/VideoPage$Companion;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/video/VideoPage$Companion;->getHasOverlap()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxOver()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 14
    iget-object p2, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->this$0:Lcom/jmgo/setting/widget7/ScrollMixView;

    invoke-static {p2}, Lcom/jmgo/setting/widget7/ScrollMixView;->access$getMaxOverListener$p(Lcom/jmgo/setting/widget7/ScrollMixView;)Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;

    move-result-object p2

    if-eqz p2, :cond_7

    invoke-interface {p2, v3}, Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;->onMaxOver(Z)V

    .line 15
    :cond_7
    iget-object p2, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->this$0:Lcom/jmgo/setting/widget7/ScrollMixView;

    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    iget-object v1, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$view:Landroid/view/View;

    invoke-static {p2, v0, v1, v3}, Lcom/jmgo/setting/widget7/ScrollMixView;->access$refreshOverMaxLayout(Lcom/jmgo/setting/widget7/ScrollMixView;Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/view/View;Z)V

    if-nez p1, :cond_8

    goto :goto_2

    .line 16
    :cond_8
    invoke-virtual {p1, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    :goto_2
    return-void

    .line 17
    :cond_9
    iget-object p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getAdjust()Z

    move-result p3

    if-eqz p3, :cond_a

    iget-object p3, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {p3}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result p3

    goto :goto_3

    :cond_a
    iget-object p3, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->this$0:Lcom/jmgo/setting/widget7/ScrollMixView;

    invoke-virtual {p3}, Lcom/jmgo/setting/widget7/ScrollMixView;->getMinValue()I

    move-result p3

    :goto_3
    add-int/2addr p2, p3

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    .line 18
    iget-object p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$view:Landroid/view/View;

    const p2, 0x7f0a027b

    .line 19
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string p3, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {p1, p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p1, Landroid/widget/TextView;

    .line 20
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 21
    sget-object p1, Lcom/jmgo/setting/module/light/LightCfg70;->Companion:Lcom/jmgo/setting/module/light/LightCfg70$Companion;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/light/LightCfg70$Companion;->getSupportDNight()Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 22
    iget-object p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result p1

    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result v0

    if-ne p1, v0, :cond_b

    .line 23
    iget-object p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$view:Landroid/view/View;

    .line 24
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p1, Landroid/widget/TextView;

    .line 25
    iget-object p2, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->this$0:Lcom/jmgo/setting/widget7/ScrollMixView;

    invoke-virtual {p2}, Landroid/widget/ScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f110236

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 26
    iget-object p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setDarkNight(Z)V

    .line 27
    :cond_b
    iget-object p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->this$0:Lcom/jmgo/setting/widget7/ScrollMixView;

    invoke-static {p1}, Lcom/jmgo/setting/widget7/ScrollMixView;->access$getSeekbarChangeListener$p(Lcom/jmgo/setting/widget7/ScrollMixView;)Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;

    move-result-object p1

    if-eqz p1, :cond_c

    iget-object p2, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->$item:Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {p2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result p3

    invoke-interface {p1, p2, p3}, Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;->onSeekbarChange(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;I)V

    :cond_c
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1    # Landroid/widget/SeekBar;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    invoke-static {p0, p1}, Lcom/jmgo/setting/widget/OnSeekBarChangeListenerAdapter$DefaultImpls;->onStartTrackingTouch(Lcom/jmgo/setting/widget/OnSeekBarChangeListenerAdapter;Landroid/widget/SeekBar;)V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1    # Landroid/widget/SeekBar;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    iget-object p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;->this$0:Lcom/jmgo/setting/widget7/ScrollMixView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->requestFocusFromTouch()Z

    return-void
.end method
