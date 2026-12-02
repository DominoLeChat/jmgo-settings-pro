.class public final Lcom/jmgo/setting/recovery/RegionalWarningController;
.super Ljava/lang/Object;
.source "RegionalWarningController.java"


# static fields
.field public static final RULE_PATH:Ljava/lang/String; = "/data/system/ifw/jmgo-regional-warning.xml"

.field private static final SOURCE_NAME:Ljava/lang/String; = ".jmgo-regional-warning-ifw.xml"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;Z)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RegionalWarningController;->prepareRuleFile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RegionalWarningController;->showUnavailable(Landroid/content/Context;)V

    return-void

    :cond_0
    invoke-static {p0, p1, p2, v0}, Lcom/jmgo/setting/recovery/RegionalWarningController;->startOperation(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;ILjava/lang/String;)V

    return-void
.end method

.method private static prepareRuleFile(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    :try_start_0
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const-string v2, ".jmgo-regional-warning-ifw.xml"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const-string v2, "<?xml version=\'1.0\' encoding=\'utf-8\'?><rules><activity block=\'true\' log=\'false\'><component-filter name=\'com.jmgo.mtc/com.jmgo.module_function.mvvm.v.activity.DialogActivity\'/></activity></rules>"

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

    const-string v1, "JMGORegionalWarning"

    const-string v2, "Unable to prepare the Intent Firewall rule"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method public static refresh(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lcom/jmgo/setting/recovery/RegionalWarningController;->startOperation(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;ILjava/lang/String;)V

    return-void
.end method

.method public static showUnavailable(Landroid/content/Context;)V
    .locals 5

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "regional_warning_block_unavailable"

    const-string v2, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method private static startOperation(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;ILjava/lang/String;)V
    .locals 5

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object p0, v0

    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.jmgo.systemapi"

    const-string v2, "com.jmgo.systemapi.SettingService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    new-instance v1, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;-><init>(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;ILjava/lang/String;)V

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {v1}, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->onBindFailed()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    if-eqz p3, :cond_1

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_1
    if-ltz p2, :cond_2

    xor-int/lit8 v1, p2, 0x1

    invoke-virtual {p1, v1}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RegionalWarningController;->showUnavailable(Landroid/content/Context;)V

    const-string v1, "JMGORegionalWarning"

    const-string v2, "Unable to bind the OEM system API"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_0
    return-void
.end method
