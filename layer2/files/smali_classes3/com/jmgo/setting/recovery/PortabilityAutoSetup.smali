.class public final Lcom/jmgo/setting/recovery/PortabilityAutoSetup;
.super Ljava/lang/Object;
.source "PortabilityAutoSetup.java"


# static fields
.field private static final A11Y:Ljava/lang/String; = "com.jmgo.setting.clone/com.jmgo.setting.recovery.SettingsButtonAccessibilityService"

.field private static final LISTENER:Ljava/lang/String; = "com.jmgo.setting.clone/com.jmgo.setting.recovery.LaserIdleListenerService"

.field private static final MAIN:Landroid/os/Handler;

.field private static final OEM_LISTENER_GRANT_CMD:Ljava/lang/String; = "/system/bin/service call notification 106 i32 1 s16 com.jmgo.setting.clone s16 com.jmgo.setting.recovery.LaserIdleListenerService i32 0 i32 1 i32 1"

.field private static final OEM_SERVICE_CLASS:Ljava/lang/String; = "com.jmgo.systemapi.SettingService"

.field private static final OEM_SERVICE_PACKAGE:Ljava/lang/String; = "com.jmgo.systemapi"

.field private static final PACKAGE:Ljava/lang/String; = "com.jmgo.setting.clone"

.field private static final TAG:Ljava/lang/String; = "JMGO_AUTO_SETUP_3806"

.field private static inflight:Z

.field private static lastAttempt:J

.field private static volatile result:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 40
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->MAIN:Landroid/os/Handler;

    .line 41
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->inflight:Z

    .line 42
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->lastAttempt:J

    .line 43
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s515:Ljava/lang/String;

    sput-object v0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->result:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/reflect/Method;)V
    .locals 0

    .line 27
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->apply(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/reflect/Method;)V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->result:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$102(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 27
    sput-object p0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->result:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$202(Z)Z
    .locals 0

    .line 27
    sput-boolean p0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->inflight:Z

    return p0
.end method

.method static synthetic access$300()Landroid/os/Handler;
    .locals 1

    .line 27
    sget-object v0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method public static accessibilityEnabled(Landroid/content/Context;)Z
    .locals 1

    .line 62
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->services(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "com.jmgo.setting.clone/com.jmgo.setting.recovery.SettingsButtonAccessibilityService"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->hasService(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static apply(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/reflect/Method;)V
    .locals 2

    .line 229
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->privileged(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "pm grant com.jmgo.setting.clone android.permission.WRITE_SECURE_SETTINGS"

    invoke-static {p1, p2, v0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->cmd(Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/String;)V

    .line 231
    :cond_0
    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    .line 233
    const-string v0, "pm grant com.jmgo.setting.clone android.permission.ACCESS_COARSE_LOCATION"

    invoke-static {p1, p2, v0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->cmd(Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/String;)V

    .line 234
    :cond_1
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    .line 236
    const-string v0, "pm grant com.jmgo.setting.clone android.permission.ACCESS_FINE_LOCATION"

    invoke-static {p1, p2, v0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->cmd(Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/String;)V

    .line 237
    :cond_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->writeEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "appops set com.jmgo.setting.clone WRITE_SETTINGS allow"

    invoke-static {p1, p2, v0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->cmd(Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/String;)V

    .line 242
    :cond_3
    const-string v0, "appops set com.jmgo.setting.clone SYSTEM_ALERT_WINDOW allow"

    invoke-static {p1, p2, v0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->cmd(Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/String;)V

    .line 243
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->verifiedNotificationBinder()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->notificationEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 244
    const-string v0, "/system/bin/service call notification 106 i32 1 s16 com.jmgo.setting.clone s16 com.jmgo.setting.recovery.LaserIdleListenerService i32 0 i32 1 i32 1"

    invoke-static {p1, p2, v0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->cmd(Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/String;)V

    .line 249
    :cond_4
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->ownListenerFallback(Landroid/content/Context;)V

    .line 250
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->ownAccessibility(Landroid/content/Context;)V

    .line 251
    sget-object p1, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->MAIN:Landroid/os/Handler;

    new-instance p2, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x3e8

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 257
    return-void
.end method

.method private static cmd(Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/String;)V
    .locals 2

    .line 157
    const-string v0, "JMGO_AUTO_SETUP_3806"

    :try_start_0
    const-string v1, "appops set com.jmgo.setting.clone WRITE_SETTINGS allow"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "appops set com.jmgo.setting.clone SYSTEM_ALERT_WINDOW allow"

    .line 158
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "/system/bin/service call notification 106 i32 1 s16 com.jmgo.setting.clone s16 com.jmgo.setting.recovery.LaserIdleListenerService i32 0 i32 1 i32 1"

    .line 159
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "pm grant com.jmgo.setting.clone android.permission.WRITE_SECURE_SETTINGS"

    .line 160
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "pm grant com.jmgo.setting.clone android.permission.ACCESS_COARSE_LOCATION"

    .line 161
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "pm grant com.jmgo.setting.clone android.permission.ACCESS_FINE_LOCATION"

    .line 162
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 163
    :cond_0
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "UNEXPECTED_OEM_COMMAND"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 164
    :cond_1
    :goto_0
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "OEM_COMMAND_REQUESTED "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    goto :goto_1

    :catchall_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OEM_COMMAND_FAILED "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 167
    :goto_1
    return-void
.end method

.method public static ensure(Landroid/content/Context;)V
    .locals 7

    .line 103
    if-nez p0, :cond_0

    return-void

    .line 104
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 105
    const-string v0, "com.jmgo.setting.clone"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 106
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->supportedDevice()Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_3

    .line 110
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->ready(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "READY "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->result:Ljava/lang/String;

    return-void

    .line 111
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 112
    const-class v2, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;

    monitor-enter v2

    .line 113
    :try_start_0
    sget-boolean v3, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->inflight:Z

    if-nez v3, :cond_5

    sget-wide v3, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->lastAttempt:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0x708

    cmp-long v3, v3, v5

    if-gez v3, :cond_3

    goto :goto_2

    .line 114
    :cond_3
    const/4 v3, 0x1

    sput-boolean v3, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->inflight:Z

    sput-wide v0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->lastAttempt:J

    .line 115
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 116
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 117
    const-string v1, "com.jmgo.systemapi"

    const-string v2, "com.jmgo.systemapi.SettingService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 118
    new-instance v1, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1;-><init>(Landroid/content/Context;)V

    .line 145
    nop

    .line 146
    const/4 v2, 0x0

    :try_start_1
    invoke-virtual {p0, v0, v1, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 147
    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v0, "JMGO_AUTO_SETUP_3806"

    const-string v1, "OEM_BIND_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move p0, v2

    .line 148
    :goto_0
    if-nez p0, :cond_4

    .line 149
    const-class p0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;

    monitor-enter p0

    :try_start_2
    sput-boolean v2, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->inflight:Z

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 150
    const-string p0, "OEM_SYSTEMAPI_UNAVAILABLE"

    sput-object p0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->result:Ljava/lang/String;

    .line 151
    const-string p0, "JMGO_AUTO_SETUP_3806"

    sget-object v0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->result:Ljava/lang/String;

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 149
    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    .line 153
    :cond_4
    :goto_1
    return-void

    .line 113
    :cond_5
    :goto_2
    :try_start_4
    monitor-exit v2

    return-void

    .line 115
    :catchall_2
    move-exception p0

    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw p0

    .line 107
    :cond_6
    :goto_3
    const-string p0, "JMGO_AUTO_SETUP_3806"

    const-string v0, "SKIP_UNKNOWN_PROFILE"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    return-void
.end method

.method private static hasService(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .line 58
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 59
    :cond_1
    return v1
.end method

.method static synthetic lambda$apply$0(Landroid/content/Context;)V
    .locals 2

    .line 253
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->ownAccessibility(Landroid/content/Context;)V

    .line 254
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->ready(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "READY "

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "INCOMPLETE "

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->result:Ljava/lang/String;

    .line 255
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "AUTO_CONFIG_READBACK "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->result:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "JMGO_AUTO_SETUP_3806"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    return-void
.end method

.method private static locationEnabled(Landroid/content/Context;)Z
    .locals 1

    .line 80
    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    .line 82
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 80
    :goto_0
    return p0
.end method

.method public static notificationEnabled(Landroid/content/Context;)Z
    .locals 4

    .line 66
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 67
    if-eqz v1, :cond_0

    new-instance v2, Landroid/content/ComponentName;

    const-class v3, Lcom/jmgo/setting/recovery/LaserIdleListenerService;

    invoke-direct {v2, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->isNotificationListenerAccessGranted(Landroid/content/ComponentName;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 69
    :catchall_0
    move-exception p0

    const-string v1, "JMGO_AUTO_SETUP_3806"

    const-string v2, "LISTENER_READ_DENIED"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method public static overlayEnabled(Landroid/content/Context;)Z
    .locals 0

    .line 72
    :try_start_0
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 73
    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    return p0
.end method

.method private static ownAccessibility(Landroid/content/Context;)V
    .locals 9

    .line 169
    const-string v0, ":"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->accessibilityEnabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 170
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->privileged(Landroid/content/Context;)Z

    move-result v1

    const-string v2, "JMGO_AUTO_SETUP_3806"

    if-nez v1, :cond_1

    .line 171
    const-string p0, "A11Y_MISSING_WRITE_SECURE_SETTINGS"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    return-void

    .line 175
    :cond_1
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->services(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 176
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    .line 177
    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_3

    aget-object v7, v4, v6

    .line 178
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_2

    invoke-interface {v3, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 177
    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 179
    :cond_3
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v4

    const/16 v5, 0x28

    if-gt v4, v5, :cond_8

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v4, 0x1000

    if-le v1, v4, :cond_4

    goto :goto_2

    .line 183
    :cond_4
    const-string v1, "com.jmgo.setting.clone/com.jmgo.setting.recovery.SettingsButtonAccessibilityService"

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 184
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 185
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 186
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_5

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    :cond_5
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 188
    goto :goto_1

    .line 189
    :cond_6
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "enabled_accessibility_services"

    .line 190
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 189
    invoke-static {v0, v4, v1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 191
    const/4 v1, 0x1

    if-eqz v0, :cond_7

    .line 192
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "accessibility_enabled"

    invoke-static {v4, v5, v1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 195
    :cond_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "A11Y_WRITE requested="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " readback="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 196
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->accessibilityEnabled(Landroid/content/Context;)Z

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " existing_preserved="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 197
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 195
    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    goto :goto_3

    .line 180
    :cond_8
    :goto_2
    const-string p0, "A11Y_UNEXPECTED_EXISTING_LIST"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 198
    :catchall_0
    move-exception p0

    const-string v0, "A11Y_AUTO_ENABLE_FAILED"

    invoke-static {v2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 199
    :goto_3
    return-void
.end method

.method private static ownListenerFallback(Landroid/content/Context;)V
    .locals 10

    .line 205
    const-string v0, ":"

    const-string v1, "enabled_notification_listeners"

    const-string v2, "JMGO_AUTO_SETUP_3806"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->notificationEnabled(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_8

    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->privileged(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_4

    .line 208
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 209
    if-nez v3, :cond_1

    const-string v3, ""

    .line 210
    :cond_1
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    .line 211
    invoke-virtual {v3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v6, :cond_3

    aget-object v8, v5, v7

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_2

    invoke-interface {v4, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 212
    :cond_3
    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v5

    const/16 v6, 0x28

    if-gt v5, v6, :cond_7

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v5, 0x1000

    if-le v3, v5, :cond_4

    goto :goto_2

    .line 215
    :cond_4
    const-string v3, "com.jmgo.setting.clone/com.jmgo.setting.recovery.LaserIdleListenerService"

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 216
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 217
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 218
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_5

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    :cond_5
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    goto :goto_1

    .line 221
    :cond_6
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 222
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 221
    invoke-static {v0, v1, v3}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 223
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "LISTENER_SECURE_FALLBACK wrote="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " readback="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 224
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->notificationEnabled(Landroid/content/Context;)Z

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 223
    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    goto :goto_3

    .line 213
    :cond_7
    :goto_2
    const-string p0, "LISTENER_LIST_UNEXPECTED"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 225
    :catchall_0
    move-exception p0

    const-string v0, "LISTENER_SECURE_FALLBACK_ERROR"

    invoke-static {v2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 226
    :goto_3
    return-void

    .line 205
    :cond_8
    :goto_4
    return-void
.end method

.method private static privileged(Landroid/content/Context;)Z
    .locals 1

    .line 47
    const-string v0, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static ready(Landroid/content/Context;)Z
    .locals 1

    .line 97
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->supportedDevice()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 98
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->accessibilityEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->overlayEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 99
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->writeEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->privileged(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 100
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->locationEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 97
    :goto_0
    return p0
.end method

.method public static result()Ljava/lang/String;
    .locals 1

    .line 95
    sget-object v0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->result:Ljava/lang/String;

    return-object v0
.end method

.method private static services(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 52
    const-string v0, ""

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "enabled_accessibility_services"

    invoke-static {p0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, p0

    :goto_0
    return-object v0

    .line 55
    :catchall_0
    move-exception p0

    const-string v1, "JMGO_AUTO_SETUP_3806"

    const-string v2, "A11Y_READ_DENIED"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method public static status(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 86
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->supportedDevice()Z

    move-result v0

    if-nez v0, :cond_0

    .line 87
    const-string p0, "UNSUPPORTED_DEVICE"

    return-object p0

    .line 88
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "keys="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->accessibilityEnabled(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " overlay="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 89
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->overlayEnabled(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " write="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 90
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->writeEnabled(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " secure="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 91
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->privileged(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " listener="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 92
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->notificationEnabled(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " location="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 93
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->locationEnabled(Landroid/content/Context;)Z

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 88
    return-object p0
.end method

.method public static writeEnabled(Landroid/content/Context;)Z
    .locals 0

    .line 76
    :try_start_0
    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 77
    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    return p0
.end method
