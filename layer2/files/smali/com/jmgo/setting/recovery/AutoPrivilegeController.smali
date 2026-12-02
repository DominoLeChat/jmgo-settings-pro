.class public final Lcom/jmgo/setting/recovery/AutoPrivilegeController;
.super Ljava/lang/Object;
.source "AutoPrivilegeController.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# static fields
.field private static attempted:Z


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/AutoPrivilegeController;->context:Landroid/content/Context;

    return-void
.end method

.method public static ensure(Landroid/content/Context;)V
    .locals 6

    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->verifiedHardware()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.jmgo.setting.clone"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AutoPrivilegeController;->hasAllPrivileges(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/jmgo/setting/recovery/AutoPrivilegeController;->attempted:Z

    if-nez v0, :cond_2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/AutoPrivilegeController;->attempted:Z

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1

    move-object p0, v1

    :cond_1
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "com.jmgo.systemapi"

    const-string v3, "com.jmgo.systemapi.SettingService"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    new-instance v2, Lcom/jmgo/setting/recovery/AutoPrivilegeController;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/recovery/AutoPrivilegeController;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {p0, v1, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "JMGOAutoPrivilege"

    const-string v5, "OEM privilege service bind was rejected"

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "JMGOAutoPrivilege"

    const-string v3, "Unable to bind OEM privilege service"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_0
    return-void
.end method

.method private static grantIfMissing(Lcom/jmgo/systemapi/ISettings;Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pm grant com.jmgo.setting.clone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/jmgo/systemapi/ISettings;->execCommand(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static hasAllPrivileges(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "android.permission.CHANGE_CONFIGURATION"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "android.permission.READ_LOGS"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static logState(Landroid/content/Context;)V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "readback secure="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " config="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "android.permission.CHANGE_CONFIGURATION"

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " logs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "android.permission.READ_LOGS"

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " writeSettings="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " overlay="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v0, "JMGOAutoPrivilege"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 4

    :try_start_0
    invoke-static {p2}, Lcom/jmgo/systemapi/ISettings$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/systemapi/ISettings;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AutoPrivilegeController;->context:Landroid/content/Context;

    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/AutoPrivilegeController;->grantIfMissing(Lcom/jmgo/systemapi/ISettings;Landroid/content/Context;Ljava/lang/String;)V

    const-string v2, "android.permission.CHANGE_CONFIGURATION"

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/AutoPrivilegeController;->grantIfMissing(Lcom/jmgo/systemapi/ISettings;Landroid/content/Context;Ljava/lang/String;)V

    const-string v2, "android.permission.READ_LOGS"

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/AutoPrivilegeController;->grantIfMissing(Lcom/jmgo/systemapi/ISettings;Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v1}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "appops set com.jmgo.setting.clone WRITE_SETTINGS allow"

    invoke-interface {v0, v2}, Lcom/jmgo/systemapi/ISettings;->execCommand(Ljava/lang/String;)V

    :cond_0
    invoke-static {v1}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "appops set com.jmgo.setting.clone SYSTEM_ALERT_WINDOW allow"

    invoke-interface {v0, v2}, Lcom/jmgo/systemapi/ISettings;->execCommand(Ljava/lang/String;)V

    :cond_1
    invoke-static {v1}, Lcom/jmgo/setting/recovery/AutoPrivilegeController;->logState(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "JMGOAutoPrivilege"

    const-string v2, "Automatic privilege recovery failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AutoPrivilegeController;->context:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    return-void
.end method
