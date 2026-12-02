.class public final Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$4;
.super Ljava/lang/Object;
.source "ColorTemperatureAdjust.kt"

# interfaces
.implements Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->onViewCreated(Landroid/view/View;)V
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
        "com/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$4",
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
.field final synthetic this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$4;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSeekbarChange(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;I)V
    .locals 2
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

    const-string v1, "ColorTemperatureCfg "

    invoke-static {v1, v0}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x410e284f

    if-eq v0, v1, :cond_4

    const v1, -0x36ba5ddd

    if-eq v0, v1, :cond_2

    const v1, 0x1f41f51a

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "GAIN_BLUE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 3
    :cond_1
    sget-object p1, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$4;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->setBlueGain(I)V

    goto :goto_0

    :cond_2
    const-string v0, "GAIN_GREEN"

    .line 4
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    .line 5
    :cond_3
    sget-object p1, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$4;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->setGreenGain(I)V

    goto :goto_0

    :cond_4
    const-string v0, "GAIN_RED"

    .line 6
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    .line 7
    :cond_5
    sget-object p1, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$onViewCreated$4;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->setRedGain(I)V

    :goto_0
    return-void
.end method
