.class public final Lcom/jmgo/setting/recovery/WifiRecoveryClient;
.super Ljava/lang/Object;
.source "WifiRecoveryClient.java"


# direct methods
.method public static connect(Landroid/net/wifi/WifiManager;Landroid/net/wifi/WifiConfiguration;)Z
    .locals 3

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    :try_start_0
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ltz v0, :cond_0

    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiManager;->updateNetwork(Landroid/net/wifi/WifiConfiguration;)I

    move-result v1

    if-ltz v1, :cond_1

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiManager;->addNetwork(Landroid/net/wifi/WifiConfiguration;)I

    move-result v0

    :cond_1
    :goto_0
    if-ltz v0, :cond_2

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/net/wifi/WifiManager;->enableNetwork(IZ)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->reconnect()Z

    move-result v2

    return v2
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public static disconnect(Landroid/net/wifi/WifiManager;)Z
    .locals 1

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->disconnect()Z

    move-result v0

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static forget(Landroid/net/wifi/WifiManager;I)Z
    .locals 2

    if-eqz p0, :cond_0

    if-ltz p1, :cond_0

    :try_start_0
    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiManager;->removeNetwork(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->saveConfiguration()Z

    const/4 v1, 0x1

    return v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static setEnabled(Landroid/net/wifi/WifiManager;Z)Z
    .locals 1

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    move-result v0

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    return v0
.end method
