.class public final Lcom/jmgo/setting/recovery/RegionGuardVpnService;
.super Landroid/net/VpnService;
.source "RegionGuardVpnService.java"


# static fields
.field static final CHANNEL:Ljava/lang/String; = "region_guard"

.field static final KEY:Ljava/lang/String; = "region_guard_enabled"

.field static final NOTIFICATION:I = 0xefd

.field static final PREF:Ljava/lang/String; = "region_guard"

.field static volatile active:Z

.field static final answered:Ljava/util/concurrent/atomic/AtomicLong;

.field static final blocked:Ljava/util/concurrent/atomic/AtomicLong;

.field static volatile error:Ljava/lang/String;


# instance fields
.field private pool:Ljava/util/concurrent/ThreadPoolExecutor;

.field private reader:Ljava/lang/Thread;

.field private volatile stopping:Z

.field private timer:Ljava/util/concurrent/ScheduledExecutorService;

.field private tun:Landroid/os/ParcelFileDescriptor;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    const-string v0, ""

    sput-object v0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->error:Ljava/lang/String;

    .line 20
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->blocked:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->answered:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Landroid/net/VpnService;-><init>()V

    return-void
.end method

.method static alwaysOn(Landroid/content/Context;)Z
    .locals 2

    .line 40
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "always_on_vpn_app"

    invoke-static {p0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 41
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return p0
.end method

.method static enable(Landroid/content/Context;Z)V
    .locals 1

    .line 31
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "region_guard_enabled"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method static enabled(Landroid/content/Context;)Z
    .locals 2

    .line 30
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "region_guard_enabled"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$loop$2(Lcom/jmgo/setting/recovery/RegionGuardTcp;)V
    .locals 2

    .line 85
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->tick(J)V

    return-void
.end method

.method static lockdown(Landroid/content/Context;)Z
    .locals 2

    .line 44
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "always_on_vpn_lockdown"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 45
    :catch_0
    move-exception p0

    return v0
.end method

.method private loop(Landroid/os/ParcelFileDescriptor;Ljava/util/concurrent/ThreadPoolExecutor;)V
    .locals 12

    .line 80
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 81
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 82
    new-instance p1, Lcom/jmgo/setting/recovery/RegionGuardTcp;

    new-instance v3, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v2}, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/RegionGuardVpnService;Ljava/io/FileOutputStream;)V

    sget-object v4, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->answered:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {p1, v3, v4}, Lcom/jmgo/setting/recovery/RegionGuardTcp;-><init>(Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;Ljava/util/concurrent/atomic/AtomicLong;)V

    .line 83
    iget-object v5, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->timer:Ljava/util/concurrent/ScheduledExecutorService;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    if-nez v5, :cond_1

    .line 100
    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopping:Z

    if-nez p1, :cond_0

    sput-boolean v0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->active:Z

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopSelf()V

    .line 84
    :cond_0
    return-void

    .line 85
    :cond_1
    :try_start_1
    new-instance v6, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda1;

    invoke-direct {v6, p1}, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/RegionGuardTcp;)V

    sget-object v11, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v7, 0xfa

    const-wide/16 v9, 0xfa

    invoke-interface/range {v5 .. v11}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 86
    const v3, 0xffff

    new-array v3, v3, [B

    .line 87
    :goto_0
    iget-boolean v4, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopping:Z

    if-nez v4, :cond_6

    .line 88
    invoke-virtual {v1, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    .line 89
    if-gez v4, :cond_2

    goto :goto_3

    .line 90
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    invoke-virtual {p1, v3, v4, v5, v6}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->accept([BIJ)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_0

    .line 91
    :cond_3
    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->parse([BI)Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;

    move-result-object v4

    .line 92
    if-nez v4, :cond_4

    goto :goto_0

    .line 93
    :cond_4
    iget-object v5, v4, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->name:Ljava/lang/String;

    invoke-static {v5}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->blocked(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 94
    sget-object v5, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->blocked:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    invoke-static {v4}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->redirected(Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;)[B

    move-result-object v5

    invoke-static {v4, v5}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->reply(Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;[B)[B

    move-result-object v4

    invoke-direct {p0, v2, v4}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->send(Ljava/io/FileOutputStream;[B)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 96
    :cond_5
    :try_start_2
    new-instance v5, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0, v2, v4}, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda2;-><init>(Lcom/jmgo/setting/recovery/RegionGuardVpnService;Ljava/io/FileOutputStream;Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;)V

    invoke-virtual {p2, v5}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 97
    :goto_1
    goto :goto_2

    :catch_0
    move-exception v5

    const/4 v5, 0x2

    :try_start_3
    invoke-static {v4, v5}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->error(Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;I)[B

    move-result-object v5

    invoke-static {v4, v5}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->reply(Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;[B)[B

    move-result-object v4

    invoke-direct {p0, v2, v4}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->send(Ljava/io/FileOutputStream;[B)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 98
    :goto_2
    goto :goto_0

    .line 100
    :cond_6
    :goto_3
    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopping:Z

    if-nez p1, :cond_8

    goto :goto_4

    :catchall_0
    move-exception p1

    goto :goto_5

    .line 99
    :catch_1
    move-exception p1

    :try_start_4
    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopping:Z

    if-nez p1, :cond_7

    const-string p1, "TUN I/O"

    sput-object p1, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->error:Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 100
    :cond_7
    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopping:Z

    if-nez p1, :cond_8

    :goto_4
    sput-boolean v0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->active:Z

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopSelf()V

    .line 101
    :cond_8
    return-void

    .line 100
    :goto_5
    iget-boolean p2, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopping:Z

    if-nez p2, :cond_9

    sput-boolean v0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->active:Z

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopSelf()V

    :cond_9
    throw p1
.end method

.method private notification()Landroid/app/Notification;
    .locals 6

    .line 48
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 49
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v2, "region_guard"

    const/16 v3, 0x1a

    if-lt v1, v3, :cond_0

    new-instance v1, Landroid/app/NotificationChannel;

    const-string v4, "Settings+ DNS filter"

    const/4 v5, 0x2

    invoke-direct {v1, v2, v4, v5}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 50
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v3, :cond_1

    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 51
    :goto_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.VPN_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 52
    const/4 v2, 0x0

    const/high16 v3, 0xc000000

    invoke-static {p0, v2, v1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 53
    const v2, 0x108008a

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v2, "Settings+ \u00b7 Region Guard"

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 54
    const-string v2, "Local region filter enabled"

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 53
    return-object v0
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 27
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    .line 28
    :cond_0
    const-string v0, "region_guard"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private resolve(Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;)[B
    .locals 6

    .line 107
    const-string v0, "8.8.8.8"

    const-string v1, "1.1.1.1"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_3

    aget-object v3, v0, v1

    .line 108
    iget-boolean v4, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopping:Z

    if-eqz v4, :cond_0

    goto :goto_3

    .line 109
    :cond_0
    :try_start_0
    new-instance v4, Ljava/net/DatagramSocket;

    invoke-direct {v4}, Ljava/net/DatagramSocket;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 110
    :try_start_1
    invoke-virtual {p0, v4}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->protect(Ljava/net/DatagramSocket;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v5, :cond_1

    .line 119
    :try_start_2
    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 110
    goto :goto_3

    .line 111
    :cond_1
    :try_start_3
    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    const/16 v3, 0x35

    invoke-virtual {v4, v2, v3}, Ljava/net/DatagramSocket;->connect(Ljava/net/InetAddress;I)V

    .line 112
    const/16 v2, 0x4b0

    invoke-virtual {v4, v2}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 113
    new-instance v2, Ljava/net/DatagramPacket;

    iget-object v3, p1, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->dns:[B

    iget-object v5, p1, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->dns:[B

    array-length v5, v5

    invoke-direct {v2, v3, v5}, Ljava/net/DatagramPacket;-><init>([BI)V

    invoke-virtual {v4, v2}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    .line 114
    const/16 v2, 0x1000

    new-array v3, v2, [B

    .line 115
    new-instance v5, Ljava/net/DatagramPacket;

    invoke-direct {v5, v3, v2}, Ljava/net/DatagramPacket;-><init>([BI)V

    .line 116
    invoke-virtual {v4, v5}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    .line 117
    invoke-virtual {v5}, Ljava/net/DatagramPacket;->getLength()I

    move-result v2

    invoke-static {v3, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    .line 118
    invoke-static {p1, v2}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->matches(Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;[B)Z

    move-result v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v3, :cond_2

    .line 119
    :try_start_4
    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    .line 118
    return-object v2

    .line 119
    :cond_2
    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_2

    .line 109
    :catchall_0
    move-exception v2

    :try_start_5
    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_6
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    .line 119
    :catch_0
    move-exception v2

    .line 107
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 121
    :cond_3
    :goto_3
    invoke-static {p1, v2}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->error(Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;I)[B

    move-result-object p1

    return-object p1
.end method

.method private send(Ljava/io/FileOutputStream;[B)V
    .locals 1

    .line 103
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopping:Z

    if-eqz v0, :cond_0

    return-void

    .line 104
    :cond_0
    monitor-enter p1

    :try_start_0
    invoke-virtual {p1, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_1

    :catch_0
    move-exception p2

    :goto_0
    :try_start_1
    monitor-exit p1

    .line 105
    return-void

    .line 104
    :goto_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p2
.end method

.method private declared-synchronized shutdown()V
    .locals 3

    monitor-enter p0

    .line 124
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopping:Z

    const/4 v1, 0x0

    sput-boolean v1, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->active:Z

    .line 125
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->timer:Ljava/util/concurrent/ScheduledExecutorService;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->timer:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    iput-object v2, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->timer:Ljava/util/concurrent/ScheduledExecutorService;

    .line 126
    :cond_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->pool:Ljava/util/concurrent/ThreadPoolExecutor;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->pool:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v1}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    iput-object v2, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->pool:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 127
    :cond_1
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->tun:Landroid/os/ParcelFileDescriptor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    :try_start_1
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->tun:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :goto_0
    :try_start_2
    iput-object v2, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->tun:Landroid/os/ParcelFileDescriptor;

    .line 128
    :cond_2
    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopForeground(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 129
    monitor-exit p0

    return-void

    .line 123
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method static start(Landroid/content/Context;)Z
    .locals 3

    .line 34
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/jmgo/setting/recovery/RegionGuardVpnService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 35
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 36
    :goto_0
    const/4 p0, 0x1

    return p0

    .line 37
    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->error:Ljava/lang/String;

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method synthetic lambda$loop$1$com-jmgo-setting-recovery-RegionGuardVpnService(Ljava/io/FileOutputStream;[B)V
    .locals 0

    .line 82
    invoke-direct {p0, p1, p2}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->send(Ljava/io/FileOutputStream;[B)V

    return-void
.end method

.method synthetic lambda$loop$3$com-jmgo-setting-recovery-RegionGuardVpnService(Ljava/io/FileOutputStream;Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;)V
    .locals 1

    .line 96
    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->resolve(Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;)[B

    move-result-object v0

    invoke-static {p2, v0}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->reply(Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;[B)[B

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->send(Ljava/io/FileOutputStream;[B)V

    return-void
.end method

.method synthetic lambda$onStartCommand$0$com-jmgo-setting-recovery-RegionGuardVpnService(Landroid/os/ParcelFileDescriptor;Ljava/util/concurrent/ThreadPoolExecutor;)V
    .locals 0

    .line 73
    invoke-direct {p0, p1, p2}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->loop(Landroid/os/ParcelFileDescriptor;Ljava/util/concurrent/ThreadPoolExecutor;)V

    return-void
.end method

.method public onDestroy()V
    .locals 0

    .line 131
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->shutdown()V

    invoke-super {p0}, Landroid/net/VpnService;->onDestroy()V

    return-void
.end method

.method public onRevoke()V
    .locals 1

    .line 130
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->enable(Landroid/content/Context;Z)V

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->shutdown()V

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopSelf()V

    invoke-super {p0}, Landroid/net/VpnService;->onRevoke()V

    return-void
.end method

.method public declared-synchronized onStartCommand(Landroid/content/Intent;II)I
    .locals 7

    monitor-enter p0

    .line 57
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->notification()Landroid/app/Notification;

    move-result-object p1

    const/16 p2, 0xefd

    invoke-virtual {p0, p2, p1}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->startForeground(ILandroid/app/Notification;)V

    .line 58
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->enabled(Landroid/content/Context;)Z

    move-result p1

    const/4 p2, 0x2

    if-eqz p1, :cond_3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->prepare(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_0

    goto/16 :goto_0

    .line 59
    :cond_0
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->tun:Landroid/os/ParcelFileDescriptor;

    const/4 p3, 0x1

    if-eqz p1, :cond_1

    sget-boolean p1, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->active:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    monitor-exit p0

    return p3

    .line 61
    :cond_1
    const/4 p1, 0x0

    :try_start_1
    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopping:Z

    .line 62
    new-instance p1, Landroid/net/VpnService$Builder;

    invoke-direct {p1, p0}, Landroid/net/VpnService$Builder;-><init>(Landroid/net/VpnService;)V

    const-string v0, "Settings+ Region Guard"

    invoke-virtual {p1, v0}, Landroid/net/VpnService$Builder;->setSession(Ljava/lang/String;)Landroid/net/VpnService$Builder;

    move-result-object p1

    const/16 v0, 0x5dc

    invoke-virtual {p1, v0}, Landroid/net/VpnService$Builder;->setMtu(I)Landroid/net/VpnService$Builder;

    move-result-object p1

    const-string v0, "10.111.222.2"

    .line 63
    const/16 v1, 0x20

    invoke-virtual {p1, v0, v1}, Landroid/net/VpnService$Builder;->addAddress(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    move-result-object p1

    const-string v0, "10.111.222.1"

    invoke-virtual {p1, v0}, Landroid/net/VpnService$Builder;->addDnsServer(Ljava/lang/String;)Landroid/net/VpnService$Builder;

    move-result-object p1

    const-string v0, "10.111.222.1"

    .line 64
    invoke-virtual {p1, v0, v1}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    move-result-object p1

    const-string v0, "10.111.222.3"

    invoke-virtual {p1, v0, v1}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    move-result-object p1

    const-string v0, "120.76.102.51"

    invoke-virtual {p1, v0, v1}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    move-result-object p1

    sget v0, Landroid/system/OsConstants;->AF_INET6:I

    .line 65
    invoke-virtual {p1, v0}, Landroid/net/VpnService$Builder;->allowFamily(I)Landroid/net/VpnService$Builder;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/net/VpnService$Builder;->setBlocking(Z)Landroid/net/VpnService$Builder;

    move-result-object p1

    .line 66
    invoke-virtual {p1}, Landroid/net/VpnService$Builder;->establish()Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->tun:Landroid/os/ParcelFileDescriptor;

    .line 67
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->tun:Landroid/os/ParcelFileDescriptor;

    if-eqz p1, :cond_2

    .line 68
    new-instance p1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v0, 0x40

    invoke-direct {v6, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    const/4 v1, 0x4

    const/4 v2, 0x4

    const-wide/16 v3, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->pool:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 69
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->tun:Landroid/os/ParcelFileDescriptor;

    .line 70
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->pool:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 71
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->timer:Ljava/util/concurrent/ScheduledExecutorService;

    .line 72
    sput-boolean p3, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->active:Z

    const-string v1, ""

    sput-object v1, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->error:Ljava/lang/String;

    .line 73
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1, v0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda3;-><init>(Lcom/jmgo/setting/recovery/RegionGuardVpnService;Landroid/os/ParcelFileDescriptor;Ljava/util/concurrent/ThreadPoolExecutor;)V

    const-string p1, "RegionGuard-TUN"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->reader:Ljava/lang/Thread;

    .line 74
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->reader:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 75
    monitor-exit p0

    return p3

    .line 67
    :cond_2
    :try_start_2
    new-instance p1, Ljava/io/IOException;

    const-string p3, "VPN establish returned null"

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 76
    :catch_0
    move-exception p1

    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->error:Ljava/lang/String;

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->shutdown()V

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopSelf()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return p2

    .line 58
    :cond_3
    :goto_0
    :try_start_4
    const-string p1, "VPN permission required or disabled"

    sput-object p1, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->error:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->stopSelf()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return p2

    .line 56
    :catchall_0
    move-exception p1

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1
.end method
