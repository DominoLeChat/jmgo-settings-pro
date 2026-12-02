.class public final Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController$Connection;
.super Ljava/lang/Object;
.source "BluetoothVolumeSyncController.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field private final context:Landroid/content/Context;

.field private final desired:Z

.field private final item:Lcom/jmgo/setting/widget/ConfigItem;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController$Connection;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController$Connection;->item:Lcom/jmgo/setting/widget/ConfigItem;

    iput-boolean p3, p0, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController$Connection;->desired:Z

    return-void
.end method

.method private finish()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController$Connection;->context:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 3

    :try_start_0
    invoke-static {p2}, Lcom/jmgo/systemapi/ISettings$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/systemapi/ISettings;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController$Connection;->desired:Z

    if-eqz v1, :cond_0

    const-string v1, "/system/bin/setprop persist.bluetooth.disableabsvol false"

    goto :goto_0

    :cond_0
    const-string v1, "/system/bin/setprop persist.bluetooth.disableabsvol true"

    :goto_0
    invoke-interface {v0, v1}, Lcom/jmgo/systemapi/ISettings;->execCommand(Ljava/lang/String;)V

    invoke-static {}, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController;->isEnabled()Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Requested volume sync="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController$Connection;->desired:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " readback="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmgoBtVolumeSync"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController$Connection;->item:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController;->refresh(Lcom/jmgo/setting/widget/ConfigItem;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    const-string v1, "JmgoBtVolumeSync"

    const-string v2, "OEM system volume sync command failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController$Connection;->item:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController;->refresh(Lcom/jmgo/setting/widget/ConfigItem;)V

    :goto_1
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController$Connection;->finish()V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    return-void
.end method
