.class public final Lcom/jmgo/setting/recovery/PhoneTransferServer;
.super Ljava/lang/Object;
.source "PhoneTransferServer.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field public static final MAX_FILE:J = 0x10000000L

.field private static final MAX_TEXT:I = 0x2000

.field private static final TAG:Ljava/lang/String; = "JMGO_PHONE_TRANSFER"

.field private static final TTL_MS:J = 0x927c0L


# instance fields
.field private final acceptThread:Ljava/lang/Thread;

.field private final address:Ljava/lang/String;

.field private final app:Landroid/content/Context;

.field private volatile currentClient:Ljava/net/Socket;

.field private final deadline:J

.field private volatile filesReceived:I

.field private volatile lastFile:Ljava/lang/String;

.field private volatile latestText:Ljava/lang/String;

.field private final live:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final socket:Ljava/net/ServerSocket;

.field private volatile status:Ljava/lang/String;

.field private final token:Ljava/lang/String;

.field private final uploadBusy:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public static synthetic $r8$lambda$PfQZ3W9ADqHkZH8u2c5OUZcLiXE(Lcom/jmgo/setting/recovery/PhoneTransferServer;)V
    .locals 0

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->acceptLoop()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->live:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 53
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->uploadBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 56
    const-string v0, ""

    iput-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->latestText:Ljava/lang/String;

    .line 57
    iput-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->lastFile:Ljava/lang/String;

    .line 58
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s500:Ljava/lang/String;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->status:Ljava/lang/String;

    .line 59
    iput v2, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->filesReceived:I

    .line 73
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->app:Landroid/content/Context;

    .line 74
    invoke-static {}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->wifiAddress()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->address:Ljava/lang/String;

    .line 75
    const/16 p1, 0x10

    new-array v0, p1, [B

    .line 76
    new-instance v3, Ljava/security/SecureRandom;

    invoke-direct {v3}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v3, v0}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 77
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 78
    move v4, v2

    :goto_0
    if-ge v4, p1, :cond_0

    aget-byte v5, v0, v4

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v5, v5, 0xff

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v7, "%02x"

    invoke-static {v6, v7, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 79
    :cond_0
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->token:Ljava/lang/String;

    .line 80
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const-wide/32 v5, 0x927c0

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->deadline:J

    .line 81
    new-instance p1, Ljava/net/ServerSocket;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->address:Ljava/lang/String;

    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    const/16 v3, 0x8

    invoke-direct {p1, v2, v3, v0}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->socket:Ljava/net/ServerSocket;

    .line 82
    iget-object p1, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->socket:Ljava/net/ServerSocket;

    const/16 v0, 0x384

    invoke-virtual {p1, v0}, Ljava/net/ServerSocket;->setSoTimeout(I)V

    .line 83
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/jmgo/setting/recovery/PhoneTransferServer$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/PhoneTransferServer$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/PhoneTransferServer;)V

    const-string v2, "jmgo-phone-pairing"

    invoke-direct {p1, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->acceptThread:Ljava/lang/Thread;

    .line 84
    iget-object p1, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->acceptThread:Ljava/lang/Thread;

    invoke-virtual {p1, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 85
    iget-object p1, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->acceptThread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 86
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "PAIRING_STARTED port="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->socket:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " expires=10m"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "JMGO_PHONE_TRANSFER"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    return-void
.end method

.method private acceptLoop()V
    .locals 4

    .line 98
    const-string v0, "JMGO_PHONE_TRANSFER"

    :goto_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 100
    :try_start_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->socket:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v1

    .line 101
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->isOpen()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/net/Socket;->close()V

    goto :goto_2

    .line 104
    :cond_0
    const/16 v2, 0x3a98

    invoke-virtual {v1, v2}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 105
    iput-object v1, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->currentClient:Ljava/net/Socket;
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 106
    const/4 v2, 0x0

    :try_start_1
    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->serve(Ljava/net/Socket;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 107
    :try_start_2
    iput-object v2, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->currentClient:Ljava/net/Socket;

    .line 108
    invoke-virtual {v1}, Ljava/net/Socket;->close()V

    .line 109
    goto :goto_1

    .line 107
    :catchall_0
    move-exception v3

    iput-object v2, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->currentClient:Ljava/net/Socket;

    .line 108
    invoke-virtual {v1}, Ljava/net/Socket;->close()V

    .line 109
    throw v3
    :try_end_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 113
    :catchall_1
    move-exception v1

    .line 114
    const-string v2, "TRANSFER_REQUEST_FAILED"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    .line 111
    :catch_0
    move-exception v1

    .line 112
    iget-object v2, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->live:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "TRANSFER_ACCEPT_FAILED "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 110
    :catch_1
    move-exception v1

    .line 115
    :cond_1
    :goto_1
    goto :goto_0

    .line 117
    :cond_2
    :goto_2
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->close()V

    .line 118
    return-void
.end method

.method private static constantTime(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 310
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 311
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    xor-int/2addr v1, v2

    .line 312
    move v2, v0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 313
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    xor-int/2addr v3, v4

    or-int/2addr v1, v3

    .line 312
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 314
    :cond_1
    if-nez v1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private static header(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 131
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method

.method private html()Ljava/lang/String;
    .locals 3

    .line 333
    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->token:Ljava/lang/String;

    .line 335
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s501:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s502:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static line(Ljava/io/InputStream;I)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 122
    :goto_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_3

    .line 123
    const/16 v3, 0xa

    if-ne v1, v3, :cond_0

    goto :goto_1

    .line 124
    :cond_0
    const/16 v2, 0xd

    if-eq v1, v2, :cond_1

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 125
    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v1

    if-gt v1, p1, :cond_2

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Header line too large"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 127
    :cond_3
    :goto_1
    if-eq v1, v2, :cond_4

    .line 128
    const-string p0, "ISO-8859-1"

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 127
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Connection closed while reading headers"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static query(Ljava/lang/String;)Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 299
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 300
    const-string v1, "&"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    .line 301
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    .line 302
    :cond_0
    const-string v5, "="

    const/4 v6, 0x2

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 303
    array-length v5, v4

    if-eq v5, v6, :cond_1

    goto :goto_1

    .line 304
    :cond_1
    aget-object v5, v4, v2

    const-string v6, "UTF-8"

    invoke-static {v5, v6}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x1

    aget-object v4, v4, v7

    .line 305
    invoke-static {v4, v6}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 304
    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 307
    :cond_2
    return-object v0
.end method

.method private static reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 317
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p3, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p3

    .line 318
    const/16 v0, 0xc8

    if-ne p1, v0, :cond_0

    const-string v0, "OK"

    goto :goto_0

    :cond_0
    const/16 v0, 0x193

    if-ne p1, v0, :cond_1

    const-string v0, "Forbidden"

    goto :goto_0

    :cond_1
    const/16 v0, 0x194

    if-ne p1, v0, :cond_2

    const-string v0, "Not Found"

    goto :goto_0

    :cond_2
    const-string v0, "Error"

    .line 319
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP/1.1 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\r\nContent-Type: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "; charset=UTF-8\r\nContent-Length: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length p2, p3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\r\nConnection: close\r\nCache-Control: no-store\r\nReferrer-Policy: no-referrer\r\nX-Content-Type-Options: nosniff\r\nX-Frame-Options: DENY\r\nContent-Security-Policy: default-src \'none\'; style-src \'unsafe-inline\'; script-src \'unsafe-inline\'; connect-src \'self\'; base-uri \'none\'; form-action \'self\'\r\n\r\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 328
    sget-object p2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 329
    invoke-virtual {p0, p3}, Ljava/io/OutputStream;->write([B)V

    .line 330
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 331
    return-void
.end method

.method public static safeName(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 287
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x80

    if-le v1, v2, :cond_0

    goto :goto_3

    .line 290
    :cond_0
    const-string v1, "."

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, ".."

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "/"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 291
    const-string v2, "\\"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    .line 293
    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 294
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isISOControl(C)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x3a

    if-ne v2, v3, :cond_2

    goto :goto_1

    .line 293
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 294
    :cond_3
    :goto_1
    return-object v0

    .line 296
    :cond_4
    return-object p0

    .line 292
    :cond_5
    :goto_2
    return-object v0

    .line 287
    :cond_6
    :goto_3
    return-object v0
.end method

.method private saveFile(Ljava/io/InputStream;JLjava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 249
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_5

    .line 250
    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 251
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 253
    invoke-static {p4}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->uniqueName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 254
    const-string v2, "_display_name"

    invoke-virtual {v1, v2, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    const-string p4, "mime_type"

    invoke-static {p5}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->validMime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {v1, p4, p5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p5, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, "/SettingsPlus/"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string p5, "relative_path"

    invoke-virtual {v1, p5, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    const/4 p4, 0x1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    const-string v2, "is_pending"

    invoke-virtual {v1, v2, p5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 258
    sget-object p5, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0, p5, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p5

    .line 259
    if-eqz p5, :cond_4

    .line 260
    nop

    .line 262
    const/4 v1, 0x0

    :try_start_0
    const-string v3, "w"

    invoke-virtual {v0, p5, v3}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 263
    if-eqz v3, :cond_2

    .line 264
    :try_start_1
    invoke-static {p1, v3, p2, p3}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->transferExactly(Ljava/io/InputStream;Ljava/io/OutputStream;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 265
    if-eqz v3, :cond_0

    :try_start_2
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 266
    :cond_0
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    .line 267
    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, v2, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 268
    invoke-virtual {v0, p5, p1, v1, v1}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    if-lt p1, p4, :cond_1

    .line 270
    nop

    .line 272
    nop

    .line 274
    return-void

    .line 269
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Cannot publish Downloads item"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 262
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 263
    :cond_2
    :try_start_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Cannot write Downloads"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 262
    :goto_0
    if-eqz v3, :cond_3

    :try_start_4
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_5
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 272
    :catchall_2
    move-exception p1

    invoke-virtual {v0, p5, v1, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 273
    throw p1

    .line 259
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Cannot create MediaStore item"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 249
    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Android 10+ required for Downloads storage"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private serve(Ljava/net/Socket;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 135
    move-object/from16 v7, p0

    const-string v8, "JMGO_PHONE_TRANSFER"

    const-string v9, "text/plain"

    :try_start_0
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v0

    .line 136
    instance-of v1, v0, Ljava/net/Inet4Address;

    const/16 v2, 0x193

    if-eqz v1, :cond_18

    invoke-virtual {v0}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 139
    :cond_0
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/high16 v3, 0x10000

    invoke-direct {v0, v1, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 140
    const/16 v1, 0x800

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->line(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v3

    .line 141
    const-string v4, " "

    const/4 v5, 0x3

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 142
    array-length v4, v3

    const/16 v6, 0x190

    if-ne v4, v5, :cond_17

    const/4 v4, 0x2

    aget-object v4, v3, v4

    const-string v5, "HTTP/1."

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    goto/16 :goto_5

    .line 145
    :cond_1
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 146
    const/4 v10, 0x0

    move v5, v10

    .line 148
    :goto_0
    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->line(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v11

    .line 149
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    const/4 v13, 0x1

    if-eqz v12, :cond_14

    .line 156
    aget-object v1, v3, v13

    .line 157
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v11, 0x7d0

    if-le v5, v11, :cond_2

    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "URL too long"

    const/16 v2, 0x19e

    invoke-static {v0, v2, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 158
    :cond_2
    const/16 v5, 0x3f

    invoke-virtual {v1, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 159
    if-ltz v5, :cond_3

    invoke-virtual {v1, v10, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    goto :goto_1

    :cond_3
    move-object v11, v1

    .line 160
    :goto_1
    if-gez v5, :cond_4

    const-string v1, ""

    goto :goto_2

    :cond_4
    add-int/2addr v5, v13

    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    :goto_2
    invoke-static {v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->query(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    .line 161
    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->isOpen()Z

    move-result v5

    if-eqz v5, :cond_13

    iget-object v5, v7, Lcom/jmgo/setting/recovery/PhoneTransferServer;->token:Ljava/lang/String;

    const-string v12, "k"

    invoke-interface {v1, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v5, v12}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->constantTime(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    goto/16 :goto_4

    .line 164
    :cond_5
    const-string v5, "GET"

    aget-object v12, v3, v10

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/16 v12, 0xc8

    if-eqz v5, :cond_6

    const-string v5, "/"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 165
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "text/html"

    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->html()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v12, v1, v2}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    .line 166
    return-void

    .line 168
    :cond_6
    const-string v5, "POST"

    aget-object v3, v3, v10

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 169
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Method not allowed"

    const/16 v2, 0x195

    invoke-static {v0, v2, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    .line 170
    return-void

    .line 172
    :cond_7
    const-string v3, "origin"

    invoke-static {v4, v3}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->header(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 173
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_8

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "http://"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->shortAddress()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 174
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Wrong origin"

    invoke-static {v0, v2, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 176
    :cond_8
    const-string v2, "transfer-encoding"

    invoke-static {v4, v2}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->header(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9

    .line 177
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Transfer encoding not supported"

    invoke-static {v0, v6, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-void

    .line 181
    :cond_9
    :try_start_1
    const-string v2, "content-length"

    invoke-static {v4, v2}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->header(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v14
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 184
    nop

    .line 185
    const-wide/16 v2, 0x0

    cmp-long v2, v14, v2

    if-gez v2, :cond_a

    :try_start_2
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Invalid length"

    invoke-static {v0, v6, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 186
    :cond_a
    const-string v3, "/api/text"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/16 v5, 0x19d

    if-eqz v3, :cond_d

    .line 187
    const-wide/16 v1, 0x2000

    cmp-long v1, v14, v1

    if-lez v1, :cond_b

    .line 188
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Text too long"

    invoke-static {v0, v5, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 190
    :cond_b
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    long-to-int v2, v14

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 191
    invoke-static {v0, v1, v14, v15}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->transferExactly(Ljava/io/InputStream;Ljava/io/OutputStream;J)V

    .line 192
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 193
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 194
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Empty text"

    invoke-static {v0, v6, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 196
    :cond_c
    iput-object v0, v7, Lcom/jmgo/setting/recovery/PhoneTransferServer;->latestText:Ljava/lang/String;

    .line 197
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s503:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s504:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v7, Lcom/jmgo/setting/recovery/PhoneTransferServer;->status:Ljava/lang/String;

    .line 198
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TEXT_RECEIVED chars="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s505:Ljava/lang/String;

    invoke-static {v0, v12, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    .line 200
    return-void

    .line 202
    :cond_d
    const-string v3, "/api/file"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    .line 203
    if-eqz v2, :cond_11

    const-wide/32 v2, 0x10000000

    cmp-long v2, v14, v2

    if-lez v2, :cond_e

    goto/16 :goto_3

    .line 206
    :cond_e
    const-string v2, "name"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->safeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 207
    if-nez v11, :cond_f

    .line 208
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Invalid filename"

    invoke-static {v0, v6, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 210
    :cond_f
    iget-object v1, v7, Lcom/jmgo/setting/recovery/PhoneTransferServer;->uploadBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v10, v13}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_10

    .line 211
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Another file is transferring"

    const/16 v2, 0x199

    invoke-static {v0, v2, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    .line 214
    :cond_10
    :try_start_3
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s506:Ljava/lang/String;

    iput-object v1, v7, Lcom/jmgo/setting/recovery/PhoneTransferServer;->status:Ljava/lang/String;

    .line 215
    const-string v1, "content-type"

    invoke-static {v4, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->header(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v1, p0

    move-object v2, v0

    move-wide v3, v14

    move-object v5, v11

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->saveFile(Ljava/io/InputStream;JLjava/lang/String;Ljava/lang/String;)V

    .line 216
    iput-object v11, v7, Lcom/jmgo/setting/recovery/PhoneTransferServer;->lastFile:Ljava/lang/String;

    .line 217
    iget v0, v7, Lcom/jmgo/setting/recovery/PhoneTransferServer;->filesReceived:I

    add-int/2addr v0, v13

    iput v0, v7, Lcom/jmgo/setting/recovery/PhoneTransferServer;->filesReceived:I

    .line 218
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s507:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lcom/jmgo/setting/recovery/PhoneTransferServer;->status:Ljava/lang/String;

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FILE_RECEIVED bytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v7, Lcom/jmgo/setting/recovery/PhoneTransferServer;->filesReceived:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s508:Ljava/lang/String;

    invoke-static {v0, v12, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 221
    :try_start_4
    iget-object v0, v7, Lcom/jmgo/setting/recovery/PhoneTransferServer;->uploadBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v10}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 222
    return-void

    .line 221
    :catchall_0
    move-exception v0

    iget-object v1, v7, Lcom/jmgo/setting/recovery/PhoneTransferServer;->uploadBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v10}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v0

    .line 204
    :cond_11
    :goto_3
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "File limit 256 MB"

    invoke-static {v0, v5, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 224
    :cond_12
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Not found"

    const/16 v2, 0x194

    invoke-static {v0, v2, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    .line 234
    goto/16 :goto_8

    .line 182
    :catch_0
    move-exception v0

    .line 183
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Content-Length required"

    const/16 v2, 0x19b

    invoke-static {v0, v2, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 162
    :cond_13
    :goto_4
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Session expired or not paired"

    invoke-static {v0, v2, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 150
    :cond_14
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    add-int/2addr v5, v12

    .line 151
    const/16 v12, 0x2000

    if-le v5, v12, :cond_15

    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Headers too large"

    const/16 v2, 0x1af

    invoke-static {v0, v2, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 152
    :cond_15
    const/16 v12, 0x3a

    invoke-virtual {v11, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    .line 153
    if-ge v12, v13, :cond_16

    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Bad header"

    invoke-static {v0, v6, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 154
    :cond_16
    invoke-virtual {v11, v10, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v4, v13, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    goto/16 :goto_0

    .line 143
    :cond_17
    :goto_5
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Bad request"

    invoke-static {v0, v6, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 137
    :cond_18
    :goto_6
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Local Wi-Fi only"

    invoke-static {v0, v2, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    return-void

    .line 225
    :catchall_1
    move-exception v0

    .line 226
    iget-object v1, v7, Lcom/jmgo/setting/recovery/PhoneTransferServer;->live:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_19

    .line 227
    const-string v0, "TRANSFER_CANCELLED_BY_CLOSING_PANEL"

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    return-void

    .line 230
    :cond_19
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s509:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v7, Lcom/jmgo/setting/recovery/PhoneTransferServer;->status:Ljava/lang/String;

    .line 231
    const-string v1, "TRANSFER_HANDLER_FAILED"

    invoke-static {v8, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 232
    :try_start_5
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "Transfer failed"

    const/16 v2, 0x1f4

    invoke-static {v0, v2, v9, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_7

    .line 233
    :catchall_2
    move-exception v0

    :goto_7
    nop

    .line 235
    :goto_8
    return-void
.end method

.method private static transferExactly(Ljava/io/InputStream;Ljava/io/OutputStream;J)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 237
    const/high16 v0, 0x10000

    new-array v1, v0, [B

    .line 238
    nop

    .line 239
    :goto_0
    const-wide/16 v2, 0x0

    cmp-long v2, p2, v2

    if-lez v2, :cond_2

    .line 240
    int-to-long v2, v0

    invoke-static {v2, v3, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    .line 241
    if-ltz v2, :cond_1

    .line 242
    if-nez v2, :cond_0

    goto :goto_0

    .line 243
    :cond_0
    invoke-virtual {p1, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 244
    int-to-long v2, v2

    sub-long/2addr p2, v2

    .line 245
    goto :goto_0

    .line 241
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Incomplete body"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 246
    :cond_2
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 247
    return-void
.end method

.method private static uniqueName(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 281
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 282
    const/16 v1, 0x2e

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 283
    if-lez v1, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-lt v1, v2, :cond_0

    goto :goto_0

    .line 284
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 283
    :cond_1
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static validMime(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 276
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x64

    if-gt v0, v1, :cond_1

    const-string v0, "[a-zA-Z0-9._+-]+/[a-zA-Z0-9._+-]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 278
    :cond_0
    return-object p0

    .line 277
    :cond_1
    :goto_0
    const-string p0, "application/octet-stream"

    return-object p0
.end method

.method private static wifiAddress()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 62
    const-string v0, "wlan0"

    invoke-static {v0}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object v0

    .line 63
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 64
    invoke-virtual {v0}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v0

    .line 65
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 66
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/InetAddress;

    .line 67
    instance-of v2, v1, Ljava/net/Inet4Address;

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 68
    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 69
    :cond_0
    goto :goto_0

    .line 70
    :cond_1
    new-instance v0, Ljava/io/IOException;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s510:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 63
    :cond_2
    new-instance v0, Ljava/io/IOException;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s511:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public close()V
    .locals 3

    .line 359
    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->live:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 360
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->socket:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 363
    :goto_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->currentClient:Ljava/net/Socket;

    .line 364
    if-eqz v0, :cond_0

    :try_start_1
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 365
    :cond_0
    :goto_1
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s512:Ljava/lang/String;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->status:Ljava/lang/String;

    .line 366
    const-string v0, "JMGO_PHONE_TRANSFER"

    const-string v1, "PAIRING_CLOSED"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    :cond_1
    return-void
.end method

.method public isOpen()Z
    .locals 4

    .line 96
    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->live:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->deadline:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public receivedCount()I
    .locals 1

    .line 95
    iget v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->filesReceived:I

    return v0
.end method

.method public receivedFile()Ljava/lang/String;
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->lastFile:Ljava/lang/String;

    return-object v0
.end method

.method public receivedText()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->latestText:Ljava/lang/String;

    return-object v0
.end method

.method public shortAddress()Ljava/lang/String;
    .locals 2

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->address:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->socket:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public status()Ljava/lang/String;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->status:Ljava/lang/String;

    return-object v0
.end method

.method public url()Ljava/lang/String;
    .locals 2

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->address:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->socket:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/?k="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/PhoneTransferServer;->token:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
