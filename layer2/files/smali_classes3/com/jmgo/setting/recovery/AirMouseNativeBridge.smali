.class final Lcom/jmgo/setting/recovery/AirMouseNativeBridge;
.super Ljava/lang/Object;
.source "AirMouseNativeBridge.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field private static final TAG:Ljava/lang/String; = "JMGO_V71_NATIVE_MOUSE"


# instance fields
.field private active:Z

.field private clicks:I

.field private moves:I

.field private final socket:Landroid/net/LocalSocket;

.field private final stream:Ljava/io/DataOutputStream;


# direct methods
.method private constructor <init>(Landroid/net/LocalSocket;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->socket:Landroid/net/LocalSocket;

    .line 23
    new-instance v0, Ljava/io/DataOutputStream;

    invoke-virtual {p1}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->stream:Ljava/io/DataOutputStream;

    .line 24
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->active:Z

    .line 25
    return-void
.end method

.method static open()Lcom/jmgo/setting/recovery/AirMouseNativeBridge;
    .locals 6

    .line 27
    const-string v0, "JMGO_V71_NATIVE_MOUSE"

    new-instance v1, Landroid/net/LocalSocket;

    invoke-direct {v1}, Landroid/net/LocalSocket;-><init>()V

    .line 29
    :try_start_0
    new-instance v2, Landroid/net/LocalSocketAddress;

    const-string v3, "jmgo_airmouse_native_v1"

    sget-object v4, Landroid/net/LocalSocketAddress$Namespace;->ABSTRACT:Landroid/net/LocalSocketAddress$Namespace;

    invoke-direct {v2, v3, v4}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;Landroid/net/LocalSocketAddress$Namespace;)V

    invoke-virtual {v1, v2}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    .line 32
    invoke-virtual {v1}, Landroid/net/LocalSocket;->getPeerCredentials()Landroid/net/Credentials;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Credentials;->getUid()I

    move-result v2

    .line 33
    const/16 v3, 0x3e8

    if-eq v2, v3, :cond_1

    const/16 v3, 0x7d0

    if-ne v2, v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/lang/SecurityException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unexpected native mouse UID "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 34
    :cond_1
    :goto_0
    new-instance v2, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    invoke-direct {v2, v1}, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;-><init>(Landroid/net/LocalSocket;)V

    .line 35
    const-string v3, "NATIVE_SOURCE_MOUSE_CONNECTED"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    return-object v2

    .line 37
    :catchall_0
    move-exception v2

    .line 38
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "NATIVE_INPUT_UNAVAILABLE: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    :try_start_1
    invoke-virtual {v1}, Landroid/net/LocalSocket;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 40
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private declared-synchronized send(CII)Z
    .locals 2

    monitor-enter p0

    .line 45
    :try_start_0
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->active:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    monitor-exit p0

    return v1

    .line 47
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->stream:Ljava/io/DataOutputStream;

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 48
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->stream:Ljava/io/DataOutputStream;

    invoke-virtual {p1, p2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 49
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->stream:Ljava/io/DataOutputStream;

    invoke-virtual {p1, p3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 50
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->stream:Ljava/io/DataOutputStream;

    invoke-virtual {p1}, Ljava/io/DataOutputStream;->flush()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 51
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 52
    :catch_0
    move-exception p1

    .line 53
    :try_start_2
    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->active:Z

    .line 54
    const-string p2, "JMGO_V71_NATIVE_MOUSE"

    const-string p3, "INPUT_BACKEND_LOST"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 55
    :try_start_3
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->socket:Landroid/net/LocalSocket;

    invoke-virtual {p1}, Landroid/net/LocalSocket;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catch_1
    move-exception p1

    .line 56
    :goto_0
    monitor-exit p0

    return v1

    .line 44
    :catchall_0
    move-exception p1

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method


# virtual methods
.method click()Z
    .locals 3

    .line 66
    const/16 v0, 0x43

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v1}, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->send(CII)Z

    move-result v0

    .line 67
    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "NATIVE_CLICK_SENT "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->clicks:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->clicks:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JMGO_V71_NATIVE_MOUSE"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    :cond_0
    return v0
.end method

.method public declared-synchronized close()V
    .locals 3

    monitor-enter p0

    .line 71
    :try_start_0
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->active:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 73
    :try_start_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->stream:Ljava/io/DataOutputStream;

    const/16 v2, 0x51

    invoke-virtual {v0, v2}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->stream:Ljava/io/DataOutputStream;

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeInt(I)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->stream:Ljava/io/DataOutputStream;

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeInt(I)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->stream:Ljava/io/DataOutputStream;

    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 74
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 76
    :cond_0
    :try_start_2
    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->active:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 77
    :try_start_3
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->socket:Landroid/net/LocalSocket;

    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catch_0
    move-exception v0

    .line 78
    :goto_1
    :try_start_4
    const-string v0, "JMGO_V71_NATIVE_MOUSE"

    const-string v1, "NATIVE_INPUT_CLOSED"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 79
    monitor-exit p0

    return-void

    .line 70
    :catchall_1
    move-exception v0

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0
.end method

.method connected()Z
    .locals 1

    .line 43
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->active:Z

    return v0
.end method

.method move(II)Z
    .locals 1

    .line 60
    if-nez p1, :cond_0

    if-nez p2, :cond_0

    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->active:Z

    return p1

    .line 61
    :cond_0
    const/16 v0, 0x4d

    invoke-direct {p0, v0, p1, p2}, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->send(CII)Z

    move-result p1

    .line 62
    if-eqz p1, :cond_1

    iget p2, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->moves:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->moves:I

    rem-int/lit16 p2, p2, 0xc8

    if-nez p2, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "NATIVE_MOVE_COUNT "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->moves:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "JMGO_V71_NATIVE_MOUSE"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    :cond_1
    return p1
.end method
