.class public final Lcom/jmgo/setting/recovery/ScreensaverSleepTimeoutClickListener;
.super Lkotlin/jvm/internal/Lambda;
.source "ScreensaverSleepTimeoutClickListener.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field private final page:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;


# direct methods
.method public constructor <init>(Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/ScreensaverSleepTimeoutClickListener;->page:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/ScreensaverSleepTimeoutClickListener;->invoke(Lcom/jmgo/setting/widget/ConfigItem;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 5

    iget-object v0, p0, Lcom/jmgo/setting/recovery/ScreensaverSleepTimeoutClickListener;->page:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    const-string v3, "permission_required_write_secure_settings"

    invoke-static {v1, v2, v3}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->requirePermission(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Lcom/jmgo/setting/recovery/ScreensaverSleepTimeoutCfg;

    invoke-direct {v2, v1, v0}, Lcom/jmgo/setting/recovery/ScreensaverSleepTimeoutCfg;-><init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;)V

    const v3, 0x7f0a06ea

    invoke-static {v0, p1, v2, v3}, Lcom/jmgo/setting/recovery/CustomMenuNavigation;->openThirdLevel(Lcom/jmgo/setting/module/ModuleView;Lcom/jmgo/setting/widget/ConfigItem;Lcom/jmgo/setting/module/ModuleView;I)V

    :cond_0
    return-void
.end method
