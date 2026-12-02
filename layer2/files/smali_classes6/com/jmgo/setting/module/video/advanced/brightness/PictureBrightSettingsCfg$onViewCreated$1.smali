.class final Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$1;
.super Lkotlin/jvm/internal/Lambda;
.source "PictureBrightSettingsCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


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
        "Lkotlin/jvm/functions/Function2<",
        "Lcom/jmgo/setting/widget/ConfigItem;",
        "Ljava/lang/Boolean;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\n\u00a2\u0006\u0002\u0008\u0006"
    }
    d2 = {
        "<anonymous>",
        "",
        "<anonymous parameter 0>",
        "Lcom/jmgo/setting/widget/ConfigItem;",
        "checked",
        "",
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

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$1;->invoke(Lcom/jmgo/setting/widget/ConfigItem;Z)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/jmgo/setting/widget/ConfigItem;Z)V
    .locals 1
    .param p1    # Lcom/jmgo/setting/widget/ConfigItem;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "<anonymous parameter 0>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    sget-object p1, Lcom/jmgo/setting/mutex/GlobalDimmingMutex;->INSTANCE:Lcom/jmgo/setting/mutex/GlobalDimmingMutex;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/mutex/GlobalDimmingMutex;->checkMutex(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 3
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->access$getAiDynamicBlack$p(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "aiDynamicBlack"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    return-void

    .line 4
    :cond_1
    sget-object p1, Lcom/jmgo/setting/data/video/brightness/BrightnessData;->Companion:Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/BrightnessData;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/data/video/brightness/BrightnessData;->setDynamicBlack(I)V

    .line 5
    sget-object p1, Lcom/jmgo/setting/event/UserEvent$BrightnessSettings;->INSTANCE:Lcom/jmgo/setting/event/UserEvent$BrightnessSettings;

    .line 6
    invoke-static {p1}, Lcom/jmgo/setting/event/UserEventKt;->create(Lcom/jmgo/setting/event/UserEvent;)Lcom/jmgo/setting/event/data/EventData;

    move-result-object p1

    .line 7
    invoke-static {p1, p2}, Lcom/jmgo/setting/event/setter/BrightnessSettingsKt;->aiDynamicBlackLevel(Lcom/jmgo/setting/event/data/EventData;Z)Lcom/jmgo/setting/event/data/EventData;

    move-result-object p1

    .line 8
    invoke-virtual {p1}, Lcom/jmgo/setting/event/data/EventData;->sendEvent()Z

    .line 9
    sget-object p1, Lcom/jmgo/setting/event/UserEvent$AiDynamicBlackLevel;->INSTANCE:Lcom/jmgo/setting/event/UserEvent$AiDynamicBlackLevel;

    invoke-static {p1}, Lcom/jmgo/setting/event/UserEventKt;->create(Lcom/jmgo/setting/event/UserEvent;)Lcom/jmgo/setting/event/data/EventData;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/jmgo/setting/event/setter/AiDynamicBlackLevelKt;->mode(Lcom/jmgo/setting/event/data/EventData;I)Lcom/jmgo/setting/event/data/EventData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/event/data/EventData;->sendEvent()Z

    return-void
.end method
