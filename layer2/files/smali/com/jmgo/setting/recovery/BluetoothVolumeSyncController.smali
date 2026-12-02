.class public final Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController;
.super Ljava/lang/Object;
.source "BluetoothVolumeSyncController.java"


# direct methods
.method public static apply(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;Z)V
    .locals 5

    if-eqz p0, :cond_1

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

    new-instance v1, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController$Connection;

    invoke-direct {v1, p0, p1, p2}, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController$Connection;-><init>(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;Z)V

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    if-nez v0, :cond_2
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    invoke-static {p1}, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController;->refresh(Lcom/jmgo/setting/widget/ConfigItem;)V

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "JmgoBtVolumeSync"

    const-string v2, "Unable to bind OEM system command service"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {p1}, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController;->refresh(Lcom/jmgo/setting/widget/ConfigItem;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static isEnabled()Z
    .locals 3

    const/4 v0, 0x1

    :try_start_0
    const-string v1, "persist.bluetooth.disableabsvol"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    :catch_0
    :cond_0
    return v0
.end method

.method public static refresh(Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 1

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/jmgo/setting/recovery/BluetoothVolumeSyncController;->isEnabled()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    :cond_0
    return-void
.end method
