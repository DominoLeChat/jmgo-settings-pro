.class final Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;
.super Lkotlin/jvm/internal/Lambda;
.source "ApertureAdjustmentCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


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
        "Lkotlin/jvm/functions/Function3<",
        "Ljava/lang/String;",
        "Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H\n\u00a2\u0006\u0002\u0008\u0007"
    }
    d2 = {
        "<anonymous>",
        "",
        "group",
        "",
        "checkedId",
        "",
        "<anonymous parameter 2>",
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

    iput-object p1, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->invoke(Ljava/lang/String;II)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Ljava/lang/String;II)V
    .locals 8
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string p3, "group"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "aperture_adjustment"

    .line 2
    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 3
    sget-object p1, Lcom/jmgo/setting/data/light/LightData;->Companion:Lcom/jmgo/setting/data/light/LightData$Companion;

    iget-object p3, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {p3}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/jmgo/setting/data/light/LightData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/light/LightData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/data/light/LightData;->getLightData()Lcom/jmgo/setting/data/light/LightBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/data/light/LightBean;->getLight()I

    move-result p1

    .line 4
    sget-object p3, Lcom/jmgo/setting/data/video/brightness/BrightnessData;->Companion:Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/BrightnessData;

    move-result-object p3

    invoke-virtual {p3}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getDynamicBlack()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    goto :goto_0

    :cond_0
    move-object p3, v0

    .line 5
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "light = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "   dynamicBlack = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v1, "ApertureAdjustmentCfg"

    invoke-static {v1, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    sget-object p3, Lcom/jmgo/setting/utils/SystemUtil;->INSTANCE:Lcom/jmgo/setting/utils/SystemUtil;

    iget-object v2, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {v2}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/jmgo/setting/utils/SystemUtil;->getLimitAperIndex(Landroid/content/Context;)I

    move-result p3

    .line 7
    iget-object v2, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-static {v2}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->access$getFunctions$p(Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;)[I

    move-result-object v2

    const-string v3, "functions"

    if-nez v2, :cond_1

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v0

    :cond_1
    array-length v2, v2

    sub-int/2addr v2, p3

    if-lt p2, v2, :cond_2

    sget-object v2, Lcom/jmgo/setting/mutex/GlobalDimmingMutex;->INSTANCE:Lcom/jmgo/setting/mutex/GlobalDimmingMutex;

    iget-object v4, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {v4}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/jmgo/setting/mutex/GlobalDimmingMutex;->checkMutex(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 8
    sget-object p1, Lcom/jmgo/setting/data/video/ApertureAdjustData;->Companion:Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;

    iget-object p2, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {p2}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/ApertureAdjustData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/ApertureAdjustData;->updateUI()V

    return-void

    .line 9
    :cond_2
    iget-object v2, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-static {v2}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->access$getLIGHT_AUTO$p(Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;)I

    move-result v2

    const/4 v4, 0x0

    const v5, 0x7f1100a2

    const/4 v6, 0x1

    if-ne p1, v2, :cond_8

    .line 10
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "id = "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-static {v7}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->access$getFunctions$p(Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;)[I

    move-result-object v7

    if-nez v7, :cond_3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v0

    :cond_3
    array-length v7, v7

    sub-int/2addr v7, p3

    if-ge p2, v7, :cond_4

    const/4 v7, 0x1

    goto :goto_1

    :cond_4
    const/4 v7, 0x0

    :goto_1
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, "   size = "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-static {v7}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->access$getFunctions$p(Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;)[I

    move-result-object v7

    if-nez v7, :cond_5

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v0

    :cond_5
    array-length v7, v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "   limitLightAperIndex = "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 11
    sget-object v1, Lcom/jmgo/setting/module/video/VideoPage;->Companion:Lcom/jmgo/setting/module/video/VideoPage$Companion;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/video/VideoPage$Companion;->getHasAIBlack2()Z

    move-result v1

    if-nez v1, :cond_6

    .line 12
    iget-object p3, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {p3}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3, v5}, Lcom/jmgo/setting/ConfigParseKt;->showToast(Landroid/content/Context;I)V

    goto :goto_2

    .line 13
    :cond_6
    iget-object v1, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-static {v1}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->access$getFunctions$p(Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;)[I

    move-result-object v1

    if-nez v1, :cond_7

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v0

    :cond_7
    array-length v1, v1

    sub-int/2addr v1, p3

    if-ge p2, v1, :cond_8

    .line 14
    iget-object p3, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {p3}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3, v5}, Lcom/jmgo/setting/ConfigParseKt;->showToast(Landroid/content/Context;I)V

    .line 15
    :cond_8
    :goto_2
    invoke-static {}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->access$getID_D_APER$cp()I

    move-result p3

    if-ne p2, p3, :cond_9

    .line 16
    sget-object p3, Lcom/jmgo/setting/data/video/ApertureAdjustData;->Companion:Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/ApertureAdjustData;

    move-result-object p3

    invoke-virtual {p3, v6}, Lcom/jmgo/setting/data/video/ApertureAdjustData;->setDAper(I)V

    .line 17
    iget-object p3, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-static {p3}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->access$getLIGHT_AUTO$p(Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;)I

    move-result p3

    if-ne p1, p3, :cond_c

    .line 18
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v5}, Lcom/jmgo/setting/ConfigParseKt;->showToast(Landroid/content/Context;I)V

    goto :goto_4

    .line 19
    :cond_9
    sget-object p1, Lcom/jmgo/setting/data/video/ApertureAdjustData;->Companion:Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;

    iget-object p3, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {p3}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/ApertureAdjustData;

    move-result-object p3

    invoke-virtual {p3}, Lcom/jmgo/setting/data/video/ApertureAdjustData;->getApertureAdjust()Lcom/jmgo/setting/data/video/ApertureAdjustBean;

    move-result-object p3

    invoke-virtual {p3}, Lcom/jmgo/setting/data/video/ApertureAdjustBean;->getDAper()I

    move-result p3

    if-ne p3, v6, :cond_a

    .line 20
    iget-object p3, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {p3}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/ApertureAdjustData;

    move-result-object p3

    invoke-virtual {p3, v4}, Lcom/jmgo/setting/data/video/ApertureAdjustData;->setDAper(I)V

    .line 21
    :cond_a
    iget-object p3, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-virtual {p3}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/ApertureAdjustData;

    move-result-object p1

    iget-object p3, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-static {p3}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->access$getFunctions$p(Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;)[I

    move-result-object p3

    if-nez p3, :cond_b

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_3

    :cond_b
    move-object v0, p3

    :goto_3
    aget p3, v0, p2

    invoke-virtual {p1, p3}, Lcom/jmgo/setting/data/video/ApertureAdjustData;->setApertureGear(I)V

    .line 22
    :cond_c
    :goto_4
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-static {p1, p2}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->access$setText(Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;I)V

    .line 23
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;

    invoke-static {p1, p2}, Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;->access$setImage(Lcom/jmgo/setting/module/video/ApertureAdjustmentCfg;I)V

    :cond_d
    return-void
.end method
