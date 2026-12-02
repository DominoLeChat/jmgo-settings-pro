.class public final Lcom/jmgo/setting/recovery/WirelessAdb5558Service;
.super Landroid/app/Service;
.source "WirelessAdb5558Service.java"


# static fields
.field private static final CHANNEL:Ljava/lang/String; = "jmgo_owner_adb5558"

.field private static final TAG:Ljava/lang/String; = "JMGO_ADB5558_3826"


# instance fields
.field private final running:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private volatile server:Ljava/net/ServerSocket;

.field private volatile worker:Ljava/lang/Thread;


# direct methods
.method public static synthetic $r8$lambda$urTlRKOmIvRZuEGMgRNKPqQbbcY(Lcom/jmgo/setting/recovery/WirelessAdb5558Service;)V
    .locals 0

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->acceptLoop()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 19
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 22
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private acceptLoop()V
    .locals 7

    .line 83
    const-string v0, "JMGO_ADB5558_3826"

    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/WirelessAdb5558;->isEnabled(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 84
    invoke-static {}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->tlsPort()I

    move-result v3

    if-gtz v3, :cond_0

    const-wide/16 v3, 0x7d0

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    goto :goto_0

    .line 85
    :cond_0
    :try_start_1
    new-instance v3, Ljava/net/ServerSocket;

    const/16 v4, 0x15b6

    const/16 v5, 0x10

    invoke-direct {v3, v4, v5}, Ljava/net/ServerSocket;-><init>(II)V
    :try_end_1
    .catch Ljava/net/BindException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/net/SocketException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 86
    :try_start_2
    iput-object v3, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->server:Ljava/net/ServerSocket;

    const-string v4, "LISTENING_5558_TLS_PASSTHROUGH"

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    :goto_1
    iget-object v4, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/WirelessAdb5558;->isEnabled(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 88
    invoke-virtual {v3}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v4

    new-instance v5, Ljava/lang/Thread;

    new-instance v6, Lcom/jmgo/setting/recovery/WirelessAdb5558Service$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0, v4}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/WirelessAdb5558Service;Ljava/net/Socket;)V

    const-string v4, "adb5558-client"

    invoke-direct {v5, v6, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v4, 0x1

    invoke-virtual {v5, v4}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v5}, Ljava/lang/Thread;->start()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 89
    goto :goto_1

    .line 90
    :cond_1
    :try_start_3
    invoke-virtual {v3}, Ljava/net/ServerSocket;->close()V
    :try_end_3
    .catch Ljava/net/BindException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/net/SocketException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    .line 85
    :catchall_0
    move-exception v4

    :try_start_4
    invoke-virtual {v3}, Ljava/net/ServerSocket;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v3

    :try_start_5
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v4
    :try_end_5
    .catch Ljava/net/BindException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/net/SocketException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 92
    :catch_0
    move-exception v3

    :try_start_6
    iget-object v3, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "LISTENER_INTERRUPTED"

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_3
    goto :goto_0

    .line 90
    :catch_1
    move-exception v3

    .line 91
    const-string v3, "PORT_5558_BUSY"

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v3, 0xbb8

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_3

    .line 96
    :cond_3
    :goto_4
    iget-object v0, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->server:Ljava/net/ServerSocket;

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->stopSelf()V

    goto :goto_5

    .line 95
    :catchall_2
    move-exception v3

    :try_start_7
    const-string v4, "PROXY_FAILED"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4

    .line 94
    :catch_2
    move-exception v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_4

    .line 97
    :goto_5
    return-void

    .line 96
    :catchall_3
    move-exception v0

    iget-object v3, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->server:Ljava/net/ServerSocket;

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->stopSelf()V

    throw v0
.end method

.method private acceptOne(Ljava/net/Socket;)V
    .locals 6

    .line 65
    nop

    .line 67
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->tlsPort()I

    move-result v1

    .line 68
    if-lez v1, :cond_0

    .line 69
    new-instance v2, Ljava/net/Socket;

    const-string v3, "127.0.0.1"

    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Ljava/net/Socket;-><init>(Ljava/net/InetAddress;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 70
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p1, v0}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    invoke-virtual {v2, v0}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 71
    nop

    .line 72
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lcom/jmgo/setting/recovery/WirelessAdb5558Service$$ExternalSyntheticLambda2;

    invoke-direct {v3, p1, v2}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service$$ExternalSyntheticLambda2;-><init>(Ljava/net/Socket;Ljava/net/Socket;)V

    const-string v4, "adb5558-c2s"

    invoke-direct {v1, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 73
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/jmgo/setting/recovery/WirelessAdb5558Service$$ExternalSyntheticLambda3;

    invoke-direct {v4, v2, p1}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service$$ExternalSyntheticLambda3;-><init>(Ljava/net/Socket;Ljava/net/Socket;)V

    const-string v5, "adb5558-s2c"

    invoke-direct {v3, v4, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 74
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v3, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    invoke-virtual {v1}, Ljava/lang/Thread;->join()V

    invoke-virtual {v3}, Ljava/lang/Thread;->join()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 77
    :try_start_2
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 78
    :goto_0
    :try_start_3
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_3

    :catch_1
    move-exception p1

    goto :goto_3

    .line 75
    :catch_2
    move-exception v0

    goto :goto_1

    .line 68
    :cond_0
    :try_start_4
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "ADB TLS unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 77
    :catchall_0
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    goto :goto_4

    .line 75
    :catch_3
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    :goto_1
    :try_start_5
    const-string v1, "JMGO_ADB5558_3826"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CLIENT_END "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 77
    :try_start_6
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    goto :goto_2

    :catch_4
    move-exception p1

    .line 78
    :goto_2
    if-eqz v2, :cond_1

    :try_start_7
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    .line 80
    :cond_1
    :goto_3
    return-void

    .line 77
    :catchall_1
    move-exception v0

    :goto_4
    :try_start_8
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5

    goto :goto_5

    :catch_5
    move-exception p1

    .line 78
    :goto_5
    if-eqz v2, :cond_2

    :try_start_9
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_6

    goto :goto_6

    :catch_6
    move-exception p1

    .line 79
    :cond_2
    :goto_6
    throw v0
.end method

.method static synthetic lambda$acceptOne$0(Ljava/net/Socket;Ljava/net/Socket;)V
    .locals 0

    .line 72
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->pump(Ljava/net/Socket;Ljava/net/Socket;)V

    return-void
.end method

.method static synthetic lambda$acceptOne$1(Ljava/net/Socket;Ljava/net/Socket;)V
    .locals 0

    .line 73
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->pump(Ljava/net/Socket;Ljava/net/Socket;)V

    return-void
.end method

.method private static pump(Ljava/net/Socket;Ljava/net/Socket;)V
    .locals 4

    .line 58
    :try_start_0
    invoke-virtual {p0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 59
    const/16 v1, 0x4000

    new-array v1, v1, [B

    .line 60
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 62
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Ljava/net/Socket;->shutdownOutput()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    goto :goto_2

    :catchall_0
    move-exception p0

    :try_start_2
    invoke-virtual {p1}, Ljava/net/Socket;->shutdownOutput()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    :goto_1
    throw p0

    .line 61
    :catch_2
    move-exception p0

    .line 62
    :try_start_3
    invoke-virtual {p1}, Ljava/net/Socket;->shutdownOutput()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 63
    :goto_2
    return-void
.end method

.method private static tlsPort()I
    .locals 5

    .line 45
    nop

    .line 47
    const/4 v0, -0x1

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/lang/ProcessBuilder;

    const-string v3, "/system/bin/getprop"

    const-string v4, "service.adb.tls.port"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 49
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 50
    if-nez v3, :cond_1

    .line 54
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 50
    :cond_0
    return v0

    .line 51
    :cond_1
    :try_start_3
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 52
    const/16 v3, 0x400

    if-lt v2, v3, :cond_2

    const v3, 0xffff

    if-gt v2, v3, :cond_2

    const/16 v3, 0x15b6

    if-eq v2, v3, :cond_2

    move v0, v2

    .line 54
    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 52
    :cond_3
    return v0

    .line 49
    :catchall_0
    move-exception v3

    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    :try_start_5
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 53
    :catchall_2
    move-exception v2

    .line 54
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 53
    :cond_4
    return v0
.end method


# virtual methods
.method synthetic lambda$acceptLoop$2$com-jmgo-setting-recovery-WirelessAdb5558Service(Ljava/net/Socket;)V
    .locals 0

    .line 88
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->acceptOne(Ljava/net/Socket;)V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 25
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 5

    .line 27
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 28
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 29
    const-string v1, "jmgo_owner_adb5558"

    if-eqz v0, :cond_0

    .line 30
    new-instance v2, Landroid/app/NotificationChannel;

    const-string v3, "ADB Wi-Fi 5558"

    const/4 v4, 0x2

    invoke-direct {v2, v1, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 31
    :cond_0
    nop

    .line 32
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 33
    const v1, 0x1080088

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v2, "Settings+ \u00b7 ADB 5558"

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 34
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s839:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 35
    const/16 v1, 0x15b6

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->startForeground(ILandroid/app/Notification;)V

    .line 36
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 100
    iget-object v0, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->server:Ljava/net/ServerSocket;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 101
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->worker:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 102
    :cond_1
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 103
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1

    .line 38
    invoke-static {p0}, Lcom/jmgo/setting/recovery/WirelessAdb5558;->isEnabled(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->stopSelf()V

    const/4 p1, 0x2

    return p1

    .line 39
    :cond_0
    iget-object p1, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 40
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/jmgo/setting/recovery/WirelessAdb5558Service$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/WirelessAdb5558Service;)V

    const-string v0, "settingsplus-adb5558"

    invoke-direct {p1, p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->worker:Ljava/lang/Thread;

    iget-object p1, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->worker:Ljava/lang/Thread;

    invoke-virtual {p1, p3}, Ljava/lang/Thread;->setDaemon(Z)V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->worker:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 42
    :cond_1
    return p3
.end method
