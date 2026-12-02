.class public final Lcom/jmgo/setting/recovery/OemTimeZoneServiceConnection;
.super Ljava/lang/Object;
.source "OemTimeZoneServiceConnection.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field private final context:Landroid/content/Context;

.field private final name:Ljava/lang/String;

.field private final timezone:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/OemTimeZoneServiceConnection;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/OemTimeZoneServiceConnection;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/OemTimeZoneServiceConnection;->timezone:Ljava/lang/String;

    return-void
.end method

.method public static bind(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.jmgo.systemapi"

    const-string v2, "com.jmgo.systemapi.SettingService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    new-instance v1, Lcom/jmgo/setting/recovery/OemTimeZoneServiceConnection;

    invoke-direct {v1, p0, p1, p2}, Lcom/jmgo/setting/recovery/OemTimeZoneServiceConnection;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception v0

    const-string v1, "JMGOClone"

    const-string v2, "Unable to bind OEM time-zone service"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 5

    :try_start_0
    invoke-static {p2}, Lcom/jmgo/systemapi/ISettings$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/systemapi/ISettings;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/OemTimeZoneServiceConnection;->timezone:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/jmgo/systemapi/ISettings;->setTimeZone(Ljava/lang/String;)V

    sget-object v0, Lcom/jmgo/setting/module/general/CityView/CityLiveData;->Companion:Lcom/jmgo/setting/module/general/CityView/CityLiveData$Companion;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/OemTimeZoneServiceConnection;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/module/general/CityView/CityLiveData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/module/general/CityView/CityLiveData;

    move-result-object v0

    new-instance v1, Lcom/jmgo/setting/module/general/CityView/City;

    const-string v2, ""

    iget-object v3, p0, Lcom/jmgo/setting/recovery/OemTimeZoneServiceConnection;->timezone:Ljava/lang/String;

    const/4 v4, -0x1

    invoke-direct {v1, v2, v3, v4}, Lcom/jmgo/setting/module/general/CityView/City;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/module/general/CityView/CityLiveData;->changeSelectedCity(Lcom/jmgo/setting/module/general/CityView/City;)V

    const-string v0, "JMGOClone"

    const-string v1, "Time zone applied through OEM SettingService"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "JMGOClone"

    const-string v2, "OEM time-zone request failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/OemTimeZoneServiceConnection;->context:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    return-void
.end method
