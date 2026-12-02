.class public final Lcom/jmgo/setting/recovery/ScreensaverTimeoutClickListener;
.super Lkotlin/jvm/internal/Lambda;
.source "ScreensaverTimeoutClickListener.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field private final mode:I

.field private final page:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;


# direct methods
.method public constructor <init>(Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;I)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutClickListener;->page:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    iput p2, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutClickListener;->mode:I

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/ScreensaverTimeoutClickListener;->invoke(Lcom/jmgo/setting/widget/ConfigItem;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 6

    iget-object v0, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutClickListener;->page:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutClickListener;->mode:I

    if-nez v2, :cond_0

    const-string v3, "permission_required_write_settings"

    invoke-static {v1, v3}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->requireWriteSettings(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_0
    const-string v3, "android.permission.WRITE_SECURE_SETTINGS"

    const-string v4, "permission_required_write_secure_settings"

    invoke-static {v1, v3, v4}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->requirePermission(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    :goto_0
    if-nez v2, :cond_1

    new-instance v3, Lcom/jmgo/setting/recovery/ScreensaverStartTimeoutCfg;

    invoke-direct {v3, v1, v0}, Lcom/jmgo/setting/recovery/ScreensaverStartTimeoutCfg;-><init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;)V

    const v4, 0x7f0a06e9

    goto :goto_1

    :cond_1
    new-instance v3, Lcom/jmgo/setting/recovery/ScreensaverSleepTimeoutCfg;

    invoke-direct {v3, v1, v0}, Lcom/jmgo/setting/recovery/ScreensaverSleepTimeoutCfg;-><init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;)V

    const v4, 0x7f0a06ea

    :goto_1
    invoke-static {v0, p1, v3, v4}, Lcom/jmgo/setting/recovery/CustomMenuNavigation;->openThirdLevel(Lcom/jmgo/setting/module/ModuleView;Lcom/jmgo/setting/widget/ConfigItem;Lcom/jmgo/setting/module/ModuleView;I)V

    :cond_2
    return-void
.end method
