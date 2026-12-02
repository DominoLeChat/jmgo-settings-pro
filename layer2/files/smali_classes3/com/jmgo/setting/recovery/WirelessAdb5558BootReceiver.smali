.class public final Lcom/jmgo/setting/recovery/WirelessAdb5558BootReceiver;
.super Landroid/content/BroadcastReceiver;
.source "WirelessAdb5558BootReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 8
    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_0

    .line 9
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    .line 10
    const-string v0, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.intent.action.MY_PACKAGE_REPLACED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    return-void

    .line 11
    :cond_1
    invoke-static {p1}, Lcom/jmgo/setting/recovery/WirelessAdb5558;->isEnabled(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 12
    const-string p2, "JMGO_ADB5558_3826"

    const-string v0, "BOOT_RESTORE_OPT_IN"

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 13
    invoke-static {p1}, Lcom/jmgo/setting/recovery/WirelessAdb5558;->enable(Landroid/content/Context;)Z

    .line 15
    :cond_2
    return-void

    .line 8
    :cond_3
    :goto_0
    return-void
.end method
