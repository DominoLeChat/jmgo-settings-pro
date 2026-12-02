.class final Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;
.super Ljava/lang/Object;
.source "RegionalWarningController.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field private final context:Landroid/content/Context;

.field private final desired:I

.field private final item:Lcom/jmgo/setting/widget/ConfigItem;

.field private final sourcePath:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->item:Lcom/jmgo/setting/widget/ConfigItem;

    iput p3, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->desired:I

    iput-object p4, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->sourcePath:Ljava/lang/String;

    return-void
.end method

.method private finish()V
    .locals 2

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->sourcePath:Ljava/lang/String;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->context:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method public onBindFailed()V
    .locals 3

    iget v0, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->desired:I

    if-ltz v0, :cond_0

    xor-int/lit8 v1, v0, 0x1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->item:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {v2, v1}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/RegionalWarningController;->showUnavailable(Landroid/content/Context;)V

    :cond_0
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->finish()V

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 9

    :try_start_0
    invoke-static {p2}, Lcom/jmgo/systemapi/ISettings$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/systemapi/ISettings;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v1, "/data/system/ifw/jmgo-regional-warning.xml"

    iget v2, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->desired:I

    if-ltz v2, :cond_1

    if-eqz v2, :cond_0

    iget-object v3, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->sourcePath:Ljava/lang/String;

    if-eqz v3, :cond_3

    invoke-interface {v0, v3, v1}, Lcom/jmgo/systemapi/ISettings;->copyFile(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    :cond_0
    invoke-interface {v0, v1}, Lcom/jmgo/systemapi/ISettings;->delFile(Ljava/lang/String;)Z

    :cond_1
    :goto_0
    invoke-interface {v0, v1}, Lcom/jmgo/systemapi/ISettings;->getFileSize(Ljava/lang/String;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-lez v0, :cond_2

    const/4 v6, 0x1

    goto :goto_1

    :cond_2
    const/4 v6, 0x0

    :goto_1
    iget-object v7, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->item:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {v7, v6}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    if-ltz v2, :cond_4

    if-eq v2, v6, :cond_4

    iget-object v7, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->context:Landroid/content/Context;

    invoke-static {v7}, Lcom/jmgo/setting/recovery/RegionalWarningController;->showUnavailable(Landroid/content/Context;)V

    goto :goto_2
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    const-string v1, "JMGORegionalWarning"

    const-string v2, "Intent Firewall operation failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3
    iget v0, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->desired:I

    if-ltz v0, :cond_4

    xor-int/lit8 v1, v0, 0x1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->item:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {v2, v1}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/RegionalWarningController;->showUnavailable(Landroid/content/Context;)V

    :cond_4
    :goto_2
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RegionalWarningController$Connection;->finish()V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    return-void
.end method
