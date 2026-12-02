.class public final Lcom/jmgo/setting/recovery/QuickLaunchGuard;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


# static fields
.field private static pending:Z

.field private static ready:Z


# instance fields
.field private final context:Landroid/content/Context;

.field private final source:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/QuickLaunchGuard;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/QuickLaunchGuard;->source:Ljava/lang/String;

    return-void
.end method

.method private finish()V
    .locals 2

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/QuickLaunchGuard;->pending:Z

    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/QuickLaunchGuard;->source:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    iget-object v0, p0, Lcom/jmgo/setting/recovery/QuickLaunchGuard;->context:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method public static install(Landroid/content/Context;)V
    .locals 5

    sget-boolean v0, Lcom/jmgo/setting/recovery/QuickLaunchGuard;->ready:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/jmgo/setting/recovery/QuickLaunchGuard;->pending:Z

    if-nez v0, :cond_0

    const/4 v4, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/QuickLaunchGuard;->prepareRuleFile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object v1, v0

    new-instance v0, Lcom/jmgo/setting/recovery/QuickLaunchGuard;

    invoke-direct {v0, p0, v1}, Lcom/jmgo/setting/recovery/QuickLaunchGuard;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    move-object v4, v0

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.jmgo.systemapi"

    const-string v2, "com.jmgo.systemapi.SettingService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x1

    sput-boolean v1, Lcom/jmgo/setting/recovery/QuickLaunchGuard;->pending:Z

    invoke-virtual {p0, v0, v4, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {v4}, Lcom/jmgo/setting/recovery/QuickLaunchGuard;->finish()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "JMGOQuickLaunchGuard"

    const-string v2, "Could not install quick-launch guard"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-eqz v4, :cond_0

    invoke-direct {v4}, Lcom/jmgo/setting/recovery/QuickLaunchGuard;->finish()V

    :cond_0
    :goto_0
    return-void
.end method

.method private static prepareRuleFile(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    :try_start_0
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const-string v2, ".jmgo-clone-quick-launch-ifw.xml"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const-string v2, "<?xml version=\'1.0\' encoding=\'utf-8\'?><rules><activity block=\'true\' log=\'false\'><component-filter name=\'com.jmgo.setting.clone/com.jmgo.setting.MainActivityTest\'/><sender type=\'system\'/></activity><activity block=\'true\' log=\'false\'><component-filter name=\'com.jmgo.setting.clone/com.jmgo.setting.MainActivityTest\'/><sender-package name=\'com.jmgo.hippo\'/></activity><activity block=\'true\' log=\'false\'><component-filter name=\'com.jmgo.setting.clone/com.jmgo.setting.recovery.QuickActionTrampoline\'/><not><sender-package name=\'com.jmgo.setting.clone\'/></not></activity></rules>"

    const-string v3, "UTF-8"

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    const-string v1, "JMGOQuickLaunchGuard"

    const-string v2, "Unable to prepare the Intent Firewall rule"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 5

    :try_start_0
    invoke-static {p2}, Lcom/jmgo/systemapi/ISettings$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/systemapi/ISettings;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/QuickLaunchGuard;->source:Ljava/lang/String;

    const-string v2, "/data/system/ifw/jmgo-clone-quick-launch.xml"

    invoke-interface {v0, v1, v2}, Lcom/jmgo/systemapi/ISettings;->copyFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0, v2}, Lcom/jmgo/systemapi/ISettings;->getFileSize(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/QuickLaunchGuard;->ready:Z

    const-string v0, "JMGOQuickLaunchGuard"

    const-string v1, "External trampoline launch guard installed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "JMGOQuickLaunchGuard"

    const-string v2, "Quick-launch guard installation failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/QuickLaunchGuard;->finish()V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    return-void
.end method
