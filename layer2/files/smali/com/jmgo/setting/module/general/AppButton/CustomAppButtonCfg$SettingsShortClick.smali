.class public final Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg$SettingsShortClick;
.super Lkotlin/jvm/internal/Lambda;
.source "CustomAppButtonCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;


# direct methods
.method public constructor <init>(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg$SettingsShortClick;->this$0:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg$SettingsShortClick;->invoke(Lcom/jmgo/setting/widget/ConfigItem;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 4

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg$SettingsShortClick;->this$0:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/Settings605CompactBridge;->show(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/jmgo/setting/module/general/GeneralPage;->Companion:Lcom/jmgo/setting/module/general/GeneralPage$Companion;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/general/GeneralPage$Companion;->getHasUwbSettings()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg$SettingsShortClick;->this$0:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getOperator()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/vm/MainLiveData;->getData()Lcom/jmgo/setting/vm/MainData;

    move-result-object v0

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/vm/MainData;->setMFourthVIewItemId(I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg$SettingsShortClick;->this$0:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getOperator()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/vm/MainLiveData;->getData()Lcom/jmgo/setting/vm/MainData;

    move-result-object v0

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/vm/MainData;->setMFifthVIewItemId(I)V

    :goto_0
    iget-object v0, p0, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg$SettingsShortClick;->this$0:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    sget-object p1, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->Companion:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData$Companion;

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;

    move-result-object p1

    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->setEnterBindStyle(I)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->setCurrentDlpIndex(I)V

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->setSettingsShortPickerMode(Z)V

    sget-object v2, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData$ButtonMode;->BLUE:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData$ButtonMode;

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData;->changeCurrentAppBindButton(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonData$ButtonMode;)V

    iget-object p1, p0, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg$SettingsShortClick;->this$0:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/ModuleView;->getOperator()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object p1

    new-instance v2, Lcom/jmgo/setting/module/general/AppButton/AppButtonDetailCfg;

    invoke-direct {v2, v0}, Lcom/jmgo/setting/module/general/AppButton/AppButtonDetailCfg;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v2, v1}, Lcom/jmgo/setting/vm/MainLiveData;->setOperation(Lcom/jmgo/setting/module/ModuleView;Z)V

    return-void
.end method
