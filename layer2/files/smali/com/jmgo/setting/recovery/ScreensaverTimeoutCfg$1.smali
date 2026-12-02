.class public final Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ScreensaverTimeoutCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field private final page:Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;


# direct methods
.method public constructor <init>(Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;)V
    .locals 1

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg$1;->page:Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2, p3}, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg$1;->invoke(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 7

    if-eqz p3, :cond_2

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg$1;->page:Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;->access$getValues$p(Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;)[J

    move-result-object v2

    if-eqz v2, :cond_2

    if-ltz v0, :cond_2

    array-length v3, v2

    if-ge v0, v3, :cond_2

    aget-wide v3, v2, v0

    invoke-virtual {v1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v1}, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;->access$getMode$p(Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;)I

    move-result v0

    if-nez v0, :cond_0

    const-string v5, "permission_required_write_settings"

    invoke-static {v2, v5}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->requireWriteSettings(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-static {v2, v3, v4}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->setScreenOffTimeout(Landroid/content/Context;J)Z

    move-result v5

    goto :goto_0

    :cond_0
    const-string v5, "android.permission.WRITE_SECURE_SETTINGS"

    const-string v6, "permission_required_write_secure_settings"

    invoke-static {v2, v5, v6}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->requirePermission(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-static {v2, v3, v4}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->setSleepTimeout(Landroid/content/Context;J)Z

    move-result v5

    :goto_0
    if-nez v5, :cond_1

    invoke-static {v2}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->showChangeFailed(Landroid/content/Context;)V

    :cond_1
    invoke-static {v1}, Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;->access$getParentPage$p(Lcom/jmgo/setting/recovery/ScreensaverTimeoutCfg;)Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->refresh()V

    :cond_2
    return-void
.end method
