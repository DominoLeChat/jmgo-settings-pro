.class public final Lcom/jmgo/setting/recovery/ScreensaverClickListener;
.super Ljava/lang/Object;
.source "ScreensaverClickListener.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field private final page:Lcom/jmgo/setting/module/general/GeneralPage;


# direct methods
.method public constructor <init>(Lcom/jmgo/setting/module/general/GeneralPage;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/ScreensaverClickListener;->page:Lcom/jmgo/setting/module/general/GeneralPage;

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/ScreensaverClickListener;->invoke(Lcom/jmgo/setting/widget/ConfigItem;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 5

    iget-object v0, p0, Lcom/jmgo/setting/recovery/ScreensaverClickListener;->page:Lcom/jmgo/setting/module/general/GeneralPage;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    const-string v4, "permission_required_write_secure_settings"

    invoke-static {v1, v2, v4}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->requirePermission(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    const v3, 0x7f0a0201

    if-eqz p1, :cond_0

    invoke-virtual {p1, v3}, Landroid/widget/RelativeLayout;->setId(I)V

    :cond_0
    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getOperator()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/jmgo/setting/vm/MainLiveData;->getData()Lcom/jmgo/setting/vm/MainData;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2, v3}, Lcom/jmgo/setting/vm/MainData;->setMModuleItemId(I)V

    :cond_1
    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getOperator()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object p1

    if-eqz p1, :cond_2

    move-object v2, v0

    new-instance v0, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    invoke-direct {v0, v1, v2}, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;-><init>(Landroid/content/Context;Lcom/jmgo/setting/module/general/GeneralPage;)V

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v2, v3}, Lcom/jmgo/setting/vm/MainLiveData;->setOperation$default(Lcom/jmgo/setting/vm/MainLiveData;Lcom/jmgo/setting/module/ModuleView;ZILjava/lang/Object;)V

    :cond_2
    return-void
.end method
