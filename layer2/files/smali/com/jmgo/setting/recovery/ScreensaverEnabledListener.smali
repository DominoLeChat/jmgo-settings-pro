.class public final Lcom/jmgo/setting/recovery/ScreensaverEnabledListener;
.super Lkotlin/jvm/internal/Lambda;
.source "ScreensaverEnabledListener.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field private final page:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;


# direct methods
.method public constructor <init>(Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/ScreensaverEnabledListener;->page:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/jmgo/setting/recovery/ScreensaverEnabledListener;->invoke(Lcom/jmgo/setting/widget/ConfigItem;Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Lcom/jmgo/setting/widget/ConfigItem;Z)V
    .locals 4

    iget-object v0, p0, Lcom/jmgo/setting/recovery/ScreensaverEnabledListener;->page:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    const-string v3, "permission_required_write_secure_settings"

    invoke-static {v1, v2, v3}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->requirePermission(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v1, p2}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->setScreensaverEnabled(Landroid/content/Context;Z)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v1}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->showChangeFailed(Landroid/content/Context;)V

    :cond_0
    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->refresh()V

    return-void
.end method
