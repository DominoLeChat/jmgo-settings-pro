.class final Lcom/jmgo/setting/recovery/AccelerationController$Connection;
.super Ljava/lang/Object;
.source "AccelerationController.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/AccelerationController$Connection;->context:Landroid/content/Context;

    return-void
.end method

.method private finish()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AccelerationController$Connection;->context:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 4

    :try_start_0
    invoke-static {p2}, Lcom/jmgo/systemapi/ISettings$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/systemapi/ISettings;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "/system/bin/am kill-all"

    invoke-interface {v0, v1}, Lcom/jmgo/systemapi/ISettings;->execCommand(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AccelerationController$Connection;->context:Landroid/content/Context;

    const-string v1, "acceleration_fallback_done"

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AccelerationController;->showMessage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "JMGOAcceleration"

    const-string v2, "OEM acceleration command failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AccelerationController$Connection;->context:Landroid/content/Context;

    const-string v1, "acceleration_fallback_unavailable"

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AccelerationController;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/AccelerationController$Connection;->finish()V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    return-void
.end method
