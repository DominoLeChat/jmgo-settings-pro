.class public final Lcom/jmgo/setting/recovery/ScreensaverTimeoutDialogListener;
.super Ljava/lang/Object;
.source "ScreensaverTimeoutDialogListener.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final context:Landroid/content/Context;

.field private final mode:I

.field private final page:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

.field private final values:[J


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;[JI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutDialogListener;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutDialogListener;->page:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutDialogListener;->values:[J

    iput p4, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutDialogListener;->mode:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 7

    iget-object v0, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutDialogListener;->values:[J

    if-ltz p2, :cond_2

    array-length v1, v0

    if-ge p2, v1, :cond_2

    aget-wide v1, v0, p2

    iget-object v3, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutDialogListener;->context:Landroid/content/Context;

    iget v0, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutDialogListener;->mode:I

    if-nez v0, :cond_0

    const-string v4, "permission_required_write_settings"

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->requireWriteSettings(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v3, v1, v2}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->setScreenOffTimeout(Landroid/content/Context;J)Z

    move-result v4

    goto :goto_0

    :cond_0
    const-string v4, "android.permission.WRITE_SECURE_SETTINGS"

    const-string v5, "permission_required_write_secure_settings"

    invoke-static {v3, v4, v5}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->requirePermission(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v3, v1, v2}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->setSleepTimeout(Landroid/content/Context;J)Z

    move-result v4

    :goto_0
    if-nez v4, :cond_1

    invoke-static {v3}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->showChangeFailed(Landroid/content/Context;)V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/ScreensaverTimeoutDialogListener;->page:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->refresh()V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_2
    :goto_1
    return-void
.end method
