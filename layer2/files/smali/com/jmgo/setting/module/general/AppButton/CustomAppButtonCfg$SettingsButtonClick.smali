.class final Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg$SettingsButtonClick;
.super Lkotlin/jvm/internal/Lambda;
.source "CustomAppButtonCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;)V
    .locals 1

    iput-object p1, p0, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg$SettingsButtonClick;->this$0:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg$SettingsButtonClick;->invoke(Lcom/jmgo/setting/widget/ConfigItem;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 5

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg$SettingsButtonClick;->this$0:Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/jmgo/setting/recovery/SettingsButtonCfg;

    invoke-direct {v2, v1, v0}, Lcom/jmgo/setting/recovery/SettingsButtonCfg;-><init>(Landroid/content/Context;Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;)V

    const v3, 0x7f0a06ed

    sget-object v1, Lcom/jmgo/setting/module/general/GeneralPage;->Companion:Lcom/jmgo/setting/module/general/GeneralPage$Companion;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/general/GeneralPage$Companion;->getHasUwbSettings()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0, p1, v2, v3}, Lcom/jmgo/setting/recovery/CustomMenuNavigation;->openThirdLevel(Lcom/jmgo/setting/module/ModuleView;Lcom/jmgo/setting/widget/ConfigItem;Lcom/jmgo/setting/module/ModuleView;I)V

    return-void

    :cond_0
    invoke-static {v0, p1, v2, v3}, Lcom/jmgo/setting/recovery/CustomMenuNavigation;->openFourthLevel(Lcom/jmgo/setting/module/ModuleView;Lcom/jmgo/setting/widget/ConfigItem;Lcom/jmgo/setting/module/ModuleView;I)V

    return-void
.end method
