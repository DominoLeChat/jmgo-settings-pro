.class final Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$9;
.super Lkotlin/jvm/internal/Lambda;
.source "PictureBrightSettingsCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->onViewCreated(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/jmgo/setting/widget/ConfigItem;",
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
        "it",
        "Lcom/jmgo/setting/widget/ConfigItem;",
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
.field final synthetic this$0:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$9;->this$0:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$9;->invoke(Lcom/jmgo/setting/widget/ConfigItem;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 2
    .param p1    # Lcom/jmgo/setting/widget/ConfigItem;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$9;->this$0:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getOperator()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/vm/MainLiveData;->getData()Lcom/jmgo/setting/vm/MainData;

    move-result-object v0

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getId()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/vm/MainData;->setMFourthVIewItemId(I)V

    .line 3
    sget-object p1, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->Companion:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$Companion;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$Companion;->getSupportScreenParams()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 4
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$9;->this$0:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/ModuleView;->getOperator()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object p1

    new-instance v0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;

    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$9;->this$0:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/jmgo/setting/vm/MainLiveData;->setOperation(Lcom/jmgo/setting/module/ModuleView;Z)V

    goto :goto_0

    .line 5
    :cond_0
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$9;->this$0:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/ModuleView;->getOperator()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object p1

    new-instance v0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMappingCfg;

    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$9;->this$0:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMappingCfg;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/jmgo/setting/vm/MainLiveData;->setOperation(Lcom/jmgo/setting/module/ModuleView;Z)V

    :goto_0
    return-void
.end method
