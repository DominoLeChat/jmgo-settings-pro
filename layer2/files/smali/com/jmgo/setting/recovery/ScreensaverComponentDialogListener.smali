.class public final Lcom/jmgo/setting/recovery/ScreensaverComponentDialogListener;
.super Ljava/lang/Object;
.source "ScreensaverComponentDialogListener.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final context:Landroid/content/Context;

.field private final infos:Ljava/util/List;

.field private final page:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/ScreensaverComponentDialogListener;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/ScreensaverComponentDialogListener;->page:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/ScreensaverComponentDialogListener;->infos:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    iget-object v0, p0, Lcom/jmgo/setting/recovery/ScreensaverComponentDialogListener;->infos:Ljava/util/List;

    if-ltz p2, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p2, v1, :cond_1

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/recovery/ScreensaverHelper$DreamInfo;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/ScreensaverComponentDialogListener;->context:Landroid/content/Context;

    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    const-string v3, "permission_required_write_secure_settings"

    invoke-static {v1, v2, v3}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->requirePermission(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v0, v0, Lcom/jmgo/setting/recovery/ScreensaverHelper$DreamInfo;->component:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->setScreensaver(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {v1}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->showChangeFailed(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/ScreensaverComponentDialogListener;->page:Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;->refresh()V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_1
    :goto_0
    return-void
.end method
