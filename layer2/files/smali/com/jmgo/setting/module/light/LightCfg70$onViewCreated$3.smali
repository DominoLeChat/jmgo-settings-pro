.class public final Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;
.super Ljava/lang/Object;
.source "LightCfg70.kt"

# interfaces
.implements Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/light/LightCfg70;->onViewCreated(Landroid/view/View;)V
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
        "com/jmgo/setting/module/light/LightCfg70$onViewCreated$3",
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
.field final synthetic this$0:Lcom/jmgo/setting/module/light/LightCfg70;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/light/LightCfg70;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSeekbarChange(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;I)V
    .locals 4
    .param p1    # Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    invoke-static {p1, p2}, Lcom/jmgo/setting/plus/Plus;->onLightItemChange(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "scrollMixItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "index = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " light"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LightCfg70 light"

    invoke-static {v1, v0}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TYPE_SEEK"

    .line 3
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_c

    if-gtz p2, :cond_2

    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->select(Landroid/content/Context;I)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-static {v0}, Lcom/jmgo/setting/module/light/LightCfg70;->access$getLight$p(Lcom/jmgo/setting/module/light/LightCfg70;)Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->displayIndex(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-static {v0}, Lcom/jmgo/setting/module/light/LightCfg70;->access$getScrollMixView$p(Lcom/jmgo/setting/module/light/LightCfg70;)Lcom/jmgo/setting/widget7/ScrollMixView;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget7/ScrollMixView;->refreshSeekLayout(I)V

    :cond_1
    return-void

    :cond_2
    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->beforeNormal(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3

    return-void

    .line 4
    :cond_3
    sget-object v0, Lcom/jmgo/setting/module/light/LightCfg70;->Companion:Lcom/jmgo/setting/module/light/LightCfg70$Companion;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/light/LightCfg70$Companion;->getSupportDNight()Z

    move-result v0

    const/16 v1, 0x64

    if-eqz v0, :cond_8

    .line 5
    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-static {v0}, Lcom/jmgo/setting/module/light/LightCfg70;->access$getLightAuto$p(Lcom/jmgo/setting/module/light/LightCfg70;)Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    .line 6
    :goto_0
    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-static {v0}, Lcom/jmgo/setting/module/light/LightCfg70;->access$getLightAuto$p(Lcom/jmgo/setting/module/light/LightCfg70;)Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    move-result-object v0

    if-nez v0, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setRadioSelection(I)V

    .line 7
    :goto_1
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result v0

    if-ne p2, v0, :cond_6

    .line 8
    sget-object p2, Lcom/jmgo/setting/data/light/LightData;->Companion:Lcom/jmgo/setting/data/light/LightData$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/jmgo/setting/data/light/LightData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/light/LightData;

    move-result-object p2

    invoke-virtual {p2, v3}, Lcom/jmgo/setting/data/light/LightData;->changDarkNight(Z)V

    .line 9
    iget-object p2, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-virtual {p2}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p2

    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f110238

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    goto/16 :goto_6

    .line 10
    :cond_6
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxV()I

    move-result v0

    if-ne p2, v0, :cond_7

    .line 11
    sget-object p2, Lcom/jmgo/setting/data/light/LightData;->Companion:Lcom/jmgo/setting/data/light/LightData$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/jmgo/setting/data/light/LightData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/light/LightData;

    move-result-object p2

    invoke-virtual {p2, v1}, Lcom/jmgo/setting/data/light/LightData;->changSeekLight(I)V

    goto/16 :goto_6

    .line 12
    :cond_7
    sget-object v0, Lcom/jmgo/setting/data/light/LightData;->Companion:Lcom/jmgo/setting/data/light/LightData$Companion;

    iget-object v1, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/light/LightData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/light/LightData;

    move-result-object v0

    sub-int/2addr p2, v3

    mul-int/lit8 p2, p2, 0xb

    invoke-virtual {v0, p2}, Lcom/jmgo/setting/data/light/LightData;->changSeekLight(I)V

    goto/16 :goto_6

    .line 13
    :cond_8
    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-static {v0}, Lcom/jmgo/setting/module/light/LightCfg70;->access$getLightAuto$p(Lcom/jmgo/setting/module/light/LightCfg70;)Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_2

    :cond_9
    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    .line 14
    :goto_2
    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-static {v0}, Lcom/jmgo/setting/module/light/LightCfg70;->access$getLightAuto$p(Lcom/jmgo/setting/module/light/LightCfg70;)Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    move-result-object v0

    if-nez v0, :cond_a

    goto :goto_3

    :cond_a
    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setRadioSelection(I)V

    .line 15
    :goto_3
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxV()I

    move-result v0

    if-ne p2, v0, :cond_b

    .line 16
    sget-object p2, Lcom/jmgo/setting/data/light/LightData;->Companion:Lcom/jmgo/setting/data/light/LightData$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/jmgo/setting/data/light/LightData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/light/LightData;

    move-result-object p2

    invoke-virtual {p2, v1}, Lcom/jmgo/setting/data/light/LightData;->changSeekLight(I)V

    goto :goto_6

    .line 17
    :cond_b
    sget-object v0, Lcom/jmgo/setting/data/light/LightData;->Companion:Lcom/jmgo/setting/data/light/LightData$Companion;

    iget-object v1, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/light/LightData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/light/LightData;

    move-result-object v0

    sub-int/2addr p2, v3

    mul-int/lit8 p2, p2, 0xb

    invoke-virtual {v0, p2}, Lcom/jmgo/setting/data/light/LightData;->changSeekLight(I)V

    goto :goto_6

    :cond_c
    const-string v1, "TYPE_AUTO"

    .line 18
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    if-ne p2, v3, :cond_d

    .line 19
    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-static {v0}, Lcom/jmgo/setting/module/light/LightCfg70;->access$checkAperture(Lcom/jmgo/setting/module/light/LightCfg70;)V

    .line 20
    :cond_d
    sget-object v0, Lcom/jmgo/setting/data/light/LightData;->Companion:Lcom/jmgo/setting/data/light/LightData$Companion;

    iget-object v1, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/light/LightData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/light/LightData;

    move-result-object v0

    if-ne p2, v3, :cond_e

    const/16 v1, 0xe

    goto :goto_4

    :cond_e
    const/4 v1, -0x1

    :goto_4
    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/light/LightData;->changLight(I)V

    if-ne p2, v3, :cond_11

    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/light/LightCfg70;->syncAppliedBrightness()V

    if-ne p2, v3, :cond_11

    .line 21
    iget-object p2, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-static {p2}, Lcom/jmgo/setting/module/light/LightCfg70;->access$getLight$p(Lcom/jmgo/setting/module/light/LightCfg70;)Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    move-result-object p2

    if-nez p2, :cond_f

    goto :goto_5

    :cond_f
    invoke-virtual {p2, v2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setMaxOver(Z)V

    .line 22
    :goto_5
    iget-object p2, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-static {p2}, Lcom/jmgo/setting/module/light/LightCfg70;->access$getLight$p(Lcom/jmgo/setting/module/light/LightCfg70;)Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    move-result-object p2

    if-nez p2, :cond_10

    goto :goto_6

    :cond_10
    invoke-virtual {p2, v2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setDarkNight(Z)V

    .line 23
    :cond_11
    :goto_6
    iget-object p2, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-static {p2}, Lcom/jmgo/setting/module/light/LightCfg70;->access$getLight$p(Lcom/jmgo/setting/module/light/LightCfg70;)Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_12

    iget-object p1, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-static {p1, v3}, Lcom/jmgo/setting/module/light/LightCfg70;->access$setSendLightEvent$p(Lcom/jmgo/setting/module/light/LightCfg70;Z)V

    goto :goto_7

    .line 24
    :cond_12
    iget-object p2, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-static {p2}, Lcom/jmgo/setting/module/light/LightCfg70;->access$getLightAuto$p(Lcom/jmgo/setting/module/light/LightCfg70;)Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    iget-object p1, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$3;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-static {p1, v3}, Lcom/jmgo/setting/module/light/LightCfg70;->access$setSendLightAdaptionEvent$p(Lcom/jmgo/setting/module/light/LightCfg70;Z)V

    :cond_13
    :goto_7
    return-void
.end method
