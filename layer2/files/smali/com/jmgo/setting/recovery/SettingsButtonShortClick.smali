.class final Lcom/jmgo/setting/recovery/SettingsButtonShortClick;
.super Lkotlin/jvm/internal/Lambda;
.source "SettingsButtonShortClick.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field private final page:Lcom/jmgo/setting/recovery/SettingsButtonCfg;


# direct methods
.method public constructor <init>(Lcom/jmgo/setting/recovery/SettingsButtonCfg;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsButtonShortClick;->page:Lcom/jmgo/setting/recovery/SettingsButtonCfg;

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/SettingsButtonShortClick;->invoke(Lcom/jmgo/setting/widget/ConfigItem;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 2

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsButtonShortClick;->page:Lcom/jmgo/setting/recovery/SettingsButtonCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->getParentPage()Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg$SettingsShortClick;

    invoke-direct {v1, v0}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg$SettingsShortClick;-><init>(Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg;)V

    invoke-virtual {v1, p1}, Lcom/jmgo/setting/module/general/AppButton/CustomAppButtonCfg$SettingsShortClick;->invoke(Lcom/jmgo/setting/widget/ConfigItem;)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsButtonShortClick;->page:Lcom/jmgo/setting/recovery/SettingsButtonCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/SettingsButtonCfg;->refresh()V

    :cond_0
    return-void
.end method
