.class public final Lcom/jmgo/setting/recovery/OemSettingsServiceConnection;
.super Ljava/lang/Object;
.source "OemSettingsServiceConnection.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# static fields
.field private static final OP_DREAM_DISABLE:I = 0x3

.field private static final OP_DREAM_ENABLE:I = 0x2

.field private static final OP_INPUT_METHOD:I = 0x1


# instance fields
.field private final context:Landroid/content/Context;

.field private final operation:I

.field private final timeout:J

.field private final value:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/content/Context;ILjava/lang/String;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/OemSettingsServiceConnection;->context:Landroid/content/Context;

    iput p2, p0, Lcom/jmgo/setting/recovery/OemSettingsServiceConnection;->operation:I

    iput-object p3, p0, Lcom/jmgo/setting/recovery/OemSettingsServiceConnection;->value:Ljava/lang/String;

    iput-wide p4, p0, Lcom/jmgo/setting/recovery/OemSettingsServiceConnection;->timeout:J

    return-void
.end method

.method private static bind(Landroid/content/Context;ILjava/lang/String;J)Z
    .locals 8

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    move-object p0, v1

    :cond_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "com.jmgo.systemapi"

    const-string v3, "com.jmgo.systemapi.SettingService"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    new-instance v2, Lcom/jmgo/setting/recovery/OemSettingsServiceConnection;

    move-object v3, p0

    move v4, p1

    move-object v5, p2

    move-wide v6, p3

    invoke-direct/range {v2 .. v7}, Lcom/jmgo/setting/recovery/OemSettingsServiceConnection;-><init>(Landroid/content/Context;ILjava/lang/String;J)V

    const/4 v3, 0x1

    invoke-virtual {p0, v1, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v1

    const-string v2, "JMGOSettingsBridge"

    const-string v3, "Unable to bind OEM SettingService"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    return v0
.end method

.method public static setInputMethod(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    invoke-static {p0, v0, p1, v1, v2}, Lcom/jmgo/setting/recovery/OemSettingsServiceConnection;->bind(Landroid/content/Context;ILjava/lang/String;J)Z

    move-result p0

    return p0
.end method

.method public static setScreensaver(Landroid/content/Context;Ljava/lang/String;ZJ)Z
    .locals 1

    if-eqz p2, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    :goto_0
    invoke-static {p0, v0, p1, p3, p4}, Lcom/jmgo/setting/recovery/OemSettingsServiceConnection;->bind(Landroid/content/Context;ILjava/lang/String;J)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 5

    :try_start_0
    invoke-static {p2}, Lcom/jmgo/systemapi/ISettings$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/systemapi/ISettings;

    move-result-object v0

    if-eqz v0, :cond_2

    iget v1, p0, Lcom/jmgo/setting/recovery/OemSettingsServiceConnection;->operation:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/OemSettingsServiceConnection;->value:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/jmgo/systemapi/ISettings;->setInputMethod(Ljava/lang/String;)V

    const-string v1, "JMGOSettingsBridge"

    const-string v2, "Default IME applied through OEM SettingService"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    invoke-interface {v0}, Lcom/jmgo/systemapi/ISettings;->getDreamInfos()Ljava/lang/String;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/OemSettingsServiceConnection;->value:Ljava/lang/String;

    invoke-static {v1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Lcom/jmgo/systemapi/ISettings;->setActiveDream(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-wide v1, p0, Lcom/jmgo/setting/recovery/OemSettingsServiceConnection;->timeout:J

    invoke-interface {v0, v1, v2}, Lcom/jmgo/systemapi/ISettings;->setScreenOffTimeout(J)V

    const-string v1, "JMGOSettingsBridge"

    const-string v2, "Screensaver state applied through OEM SettingService"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "JMGOSettingsBridge"

    const-string v2, "OEM settings request failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/OemSettingsServiceConnection;->context:Landroid/content/Context;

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
