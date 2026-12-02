.class public final Lcom/jmgo/setting/recovery/RegionGuardTcp;
.super Ljava/lang/Object;
.source "RegionGuardTcp.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;,
        Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;,
        Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;
    }
.end annotation


# static fields
.field static final ACK:I = 0x10

.field private static final EMPTY:[B

.field static final FIN:I = 0x1

.field static final IDLE_MS:J = 0x4e20L

.field static final LOCAL:I = 0xa6fde03

.field static final MAX_FLOWS:I = 0x40

.field static final PSH:I = 0x8

.field static final RETRANSMIT_MS:J = 0x2bcL

.field static final RETRIES:I = 0x5

.field static final RST:I = 0x4

.field static final SYN:I = 0x2


# instance fields
.field final flows:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;",
            "Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;",
            ">;"
        }
    .end annotation
.end field

.field final handled:Ljava/util/concurrent/atomic/AtomicLong;

.field final random:Ljava/util/Random;

.field final sink:Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/jmgo/setting/recovery/RegionGuardTcp;->EMPTY:[B

    return-void
.end method

.method constructor <init>(Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;Ljava/util/concurrent/atomic/AtomicLong;)V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp;->random:Ljava/util/Random;

    .line 16
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp;->flows:Ljava/util/LinkedHashMap;

    .line 17
    iput-object p1, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp;->sink:Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp;->handled:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method private ack(Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;)V
    .locals 7

    .line 49
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp;->sink:Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;

    iget-object v1, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->key:Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;

    iget v2, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->serverNext:I

    iget v3, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->clientNext:I

    sget-object v5, Lcom/jmgo/setting/recovery/RegionGuardTcp;->EMPTY:[B

    const/4 v6, 0x0

    const/16 v4, 0x10

    invoke-static/range {v1 .. v6}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->segment(Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;III[BZ)[B

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;->send([B)V

    return-void
.end method

.method private next(Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;J)V
    .locals 10

    .line 56
    iget-boolean v0, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->responded:Z

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->pending:[B

    if-nez v0, :cond_2

    iget-boolean v0, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->ourFin:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 57
    :cond_0
    iget-object v0, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->response:[B

    array-length v0, v0

    iget v1, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->offset:I

    sub-int/2addr v0, v1

    .line 58
    if-lez v0, :cond_1

    .line 59
    iget v1, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->mss:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 60
    iget-object v1, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->response:[B

    iget v2, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->offset:I

    iget v3, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->offset:I

    add-int/2addr v3, v0

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    iget v1, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->offset:I

    add-int/2addr v1, v0

    iput v1, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->offset:I

    .line 61
    const/16 v6, 0x18

    move-object v4, p0

    move-object v5, p1

    move-wide v8, p2

    invoke-direct/range {v4 .. v9}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->tracked(Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;I[BJ)V

    .line 62
    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->ourFin:Z

    const/16 v3, 0x11

    sget-object v4, Lcom/jmgo/setting/recovery/RegionGuardTcp;->EMPTY:[B

    move-object v1, p0

    move-object v2, p1

    move-wide v5, p2

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->tracked(Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;I[BJ)V

    .line 63
    :goto_0
    return-void

    .line 56
    :cond_2
    :goto_1
    return-void
.end method

.method static p16([BII)V
    .locals 0

    .line 34
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    return-void
.end method

.method static p32([BII)V
    .locals 0

    .line 35
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put32([BII)V

    return-void
.end method

.method static segment(Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;III[BZ)[B
    .locals 14

    .line 37
    move-object v0, p0

    move-object/from16 v1, p4

    const/16 v2, 0x18

    const/16 v3, 0x14

    if-eqz p5, :cond_0

    const/16 v4, 0x18

    goto :goto_0

    :cond_0
    const/16 v4, 0x14

    .line 38
    :goto_0
    add-int/lit8 v5, v4, 0x14

    array-length v6, v1

    add-int/2addr v6, v5

    new-array v7, v6, [B

    const/16 v8, 0x45

    const/4 v9, 0x0

    aput-byte v8, v7, v9

    const/16 v8, 0x8

    const/16 v10, 0x40

    aput-byte v10, v7, v8

    const/16 v8, 0x9

    const/4 v10, 0x6

    aput-byte v10, v7, v8

    const/4 v8, 0x2

    invoke-static {v7, v8, v6}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->p16([BII)V

    .line 39
    const/16 v6, 0xc

    iget v11, v0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->dst:I

    invoke-static {v7, v6, v11}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->p32([BII)V

    iget v6, v0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->src:I

    const/16 v11, 0x10

    invoke-static {v7, v11, v6}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->p32([BII)V

    const-wide/16 v12, 0x0

    invoke-static {v7, v9, v3, v12, v13}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->checksum([BIIJ)I

    move-result v6

    const/16 v12, 0xa

    invoke-static {v7, v12, v6}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->p16([BII)V

    .line 40
    iget v6, v0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->dport:I

    invoke-static {v7, v3, v6}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->p16([BII)V

    const/16 v6, 0x16

    iget v12, v0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->sport:I

    invoke-static {v7, v6, v12}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->p16([BII)V

    move v6, p1

    invoke-static {v7, v2, p1}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->p32([BII)V

    const/16 v2, 0x1c

    move/from16 v6, p2

    invoke-static {v7, v2, v6}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->p32([BII)V

    .line 41
    div-int/lit8 v2, v4, 0x4

    const/4 v6, 0x4

    shl-int/2addr v2, v6

    int-to-byte v2, v2

    const/16 v12, 0x20

    aput-byte v2, v7, v12

    const/16 v2, 0x21

    move/from16 v12, p3

    int-to-byte v12, v12

    aput-byte v12, v7, v2

    const/16 v2, 0x22

    const/16 v12, 0x4000

    invoke-static {v7, v2, v12}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->p16([BII)V

    .line 42
    if-eqz p5, :cond_1

    const/16 v2, 0x28

    aput-byte v8, v7, v2

    const/16 v2, 0x29

    aput-byte v6, v7, v2

    const/16 v2, 0x2a

    const/16 v6, 0x5b4

    invoke-static {v7, v2, v6}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->p16([BII)V

    .line 43
    :cond_1
    array-length v2, v1

    invoke-static {v1, v9, v7, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 44
    iget v2, v0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->dst:I

    ushr-int/2addr v2, v11

    iget v5, v0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->dst:I

    const v6, 0xffff

    and-int/2addr v5, v6

    add-int/2addr v2, v5

    iget v5, v0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->src:I

    ushr-int/2addr v5, v11

    add-int/2addr v2, v5

    iget v0, v0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->src:I

    and-int/2addr v0, v6

    add-int/2addr v2, v0

    add-int/2addr v2, v10

    add-int/2addr v2, v4

    array-length v0, v1

    add-int/2addr v2, v0

    int-to-long v5, v2

    .line 45
    array-length v0, v1

    add-int/2addr v4, v0

    invoke-static {v7, v3, v4, v5, v6}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->checksum([BIIJ)I

    move-result v0

    const/16 v1, 0x24

    invoke-static {v7, v1, v0}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->p16([BII)V

    .line 46
    return-object v7
.end method

.method private tracked(Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;I[BJ)V
    .locals 8

    .line 51
    iget-object v0, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->key:Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;

    iget v1, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->serverNext:I

    iget v2, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->clientNext:I

    and-int/lit8 v3, p2, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v3, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    move v3, p2

    move-object v4, p3

    invoke-static/range {v0 .. v5}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->segment(Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;III[BZ)[B

    move-result-object v0

    .line 52
    iget v1, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->serverNext:I

    array-length p3, p3

    and-int/lit8 p2, p2, 0x3

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    :goto_1
    add-int/2addr p3, v6

    add-int/2addr v1, p3

    iput v1, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->serverNext:I

    .line 53
    iput-object v0, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->pending:[B

    iget p2, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->serverNext:I

    iput p2, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->pendingEnd:I

    iput-wide p4, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->sendAt:J

    iput v7, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->tries:I

    iget-object p1, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp;->sink:Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;

    invoke-interface {p1, v0}, Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;->send([B)V

    .line 54
    return-void
.end method

.method static u16([BI)I
    .locals 0

    .line 32
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u16([BI)I

    move-result p0

    return p0
.end method

.method static u32([BI)I
    .locals 0

    .line 33
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u32([BI)I

    move-result p0

    return p0
.end method


# virtual methods
.method declared-synchronized accept([BIJ)Z
    .locals 23

    move-object/from16 v7, p0

    move-object/from16 v0, p1

    move/from16 v1, p2

    move-wide/from16 v8, p3

    monitor-enter p0

    .line 65
    const/16 v2, 0x14

    const/4 v3, 0x0

    if-lt v1, v2, :cond_2a

    :try_start_0
    aget-byte v4, v0, v3

    const/4 v10, 0x4

    ushr-int/2addr v4, v10

    and-int/lit8 v4, v4, 0xf

    if-eq v4, v10, :cond_0

    goto/16 :goto_f

    .line 66
    :cond_0
    const/16 v4, 0x10

    invoke-static {v0, v4}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->u32([BI)I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    const v5, 0x784c6633

    const v6, 0xa6fde03

    if-eq v4, v6, :cond_1

    if-eq v4, v5, :cond_1

    monitor-exit p0

    return v3

    .line 69
    :cond_1
    const/16 v11, 0x9

    :try_start_1
    aget-byte v11, v0, v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v12, 0x6

    const/4 v13, 0x1

    if-eq v11, v12, :cond_2

    monitor-exit p0

    return v13

    .line 70
    :cond_2
    :try_start_2
    aget-byte v11, v0, v3

    and-int/lit8 v11, v11, 0xf

    mul-int/lit8 v11, v11, 0x4

    const/4 v14, 0x2

    invoke-static {v0, v14}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->u16([BI)I

    move-result v15

    .line 71
    if-lt v11, v2, :cond_29

    add-int/lit8 v14, v11, 0x14

    if-gt v14, v1, :cond_29

    if-gt v15, v1, :cond_29

    if-lt v15, v14, :cond_29

    invoke-static {v0, v12}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->u16([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0x3fff

    if-eqz v1, :cond_3

    goto/16 :goto_e

    .line 72
    :cond_3
    invoke-static {v0, v11}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->u16([BI)I

    move-result v1

    add-int/lit8 v12, v11, 0x2

    invoke-static {v0, v12}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->u16([BI)I

    move-result v12

    add-int/lit8 v16, v11, 0xc

    aget-byte v16, v0, v16

    ushr-int/lit8 v16, v16, 0x4

    and-int/lit8 v16, v16, 0xf

    mul-int/lit8 v3, v16, 0x4

    .line 73
    if-lt v3, v2, :cond_28

    add-int v2, v11, v3

    if-gt v2, v15, :cond_28

    if-nez v1, :cond_4

    goto/16 :goto_d

    .line 74
    :cond_4
    new-instance v10, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;

    const/16 v5, 0xc

    invoke-static {v0, v5}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->u32([BI)I

    move-result v5

    invoke-direct {v10, v5, v4, v1, v12}, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;-><init>(IIII)V

    .line 75
    add-int/lit8 v1, v11, 0x4

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->u32([BI)I

    move-result v1

    add-int/lit8 v5, v11, 0x8

    invoke-static {v0, v5}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->u32([BI)I

    move-result v5

    add-int/lit8 v18, v11, 0xd

    aget-byte v6, v0, v18

    and-int/lit16 v6, v6, 0xff

    sub-int/2addr v15, v11

    sub-int/2addr v15, v3

    .line 76
    and-int/lit8 v3, v6, 0x4

    if-eqz v3, :cond_5

    iget-object v0, v7, Lcom/jmgo/setting/recovery/RegionGuardTcp;->flows:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, v10}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return v13

    .line 77
    :cond_5
    const v3, 0xa6fde03

    if-ne v4, v3, :cond_6

    const/16 v3, 0x50

    if-eq v12, v3, :cond_7

    :cond_6
    const v3, 0x784c6633

    if-ne v4, v3, :cond_25

    const/16 v3, 0x270f

    if-eq v12, v3, :cond_7

    goto/16 :goto_a

    .line 82
    :cond_7
    :try_start_3
    iget-object v3, v7, Lcom/jmgo/setting/recovery/RegionGuardTcp;->flows:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v10}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;

    .line 83
    and-int/lit8 v4, v6, 0x2

    if-eqz v4, :cond_14

    and-int/lit8 v4, v6, 0x10

    if-nez v4, :cond_14

    .line 84
    if-eqz v3, :cond_9

    iget-boolean v4, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->established:Z

    if-nez v4, :cond_9

    add-int/lit8 v4, v1, 0x1

    iget v5, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->clientNext:I

    if-ne v4, v5, :cond_9

    iget-object v0, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->pending:[B

    if-eqz v0, :cond_8

    iget-object v0, v7, Lcom/jmgo/setting/recovery/RegionGuardTcp;->sink:Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;

    iget-object v1, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->pending:[B

    invoke-interface {v0, v1}, Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;->send([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_8
    monitor-exit p0

    return v13

    .line 85
    :cond_9
    if-eqz v3, :cond_a

    :try_start_4
    iget-object v3, v7, Lcom/jmgo/setting/recovery/RegionGuardTcp;->flows:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v10}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    :cond_a
    invoke-virtual {v7, v8, v9}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->tick(J)V

    .line 87
    iget-object v3, v7, Lcom/jmgo/setting/recovery/RegionGuardTcp;->flows:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->size()I

    move-result v3

    const/16 v11, 0x40

    if-lt v3, v11, :cond_b

    iget-object v0, v7, Lcom/jmgo/setting/recovery/RegionGuardTcp;->sink:Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;

    add-int/lit8 v19, v1, 0x1

    sget-object v21, Lcom/jmgo/setting/recovery/RegionGuardTcp;->EMPTY:[B

    const/16 v22, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x14

    move-object/from16 v17, v10

    invoke-static/range {v17 .. v22}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->segment(Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;III[BZ)[B

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;->send([B)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return v13

    .line 88
    :cond_b
    :try_start_5
    new-instance v12, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;

    add-int/lit8 v3, v1, 0x1

    iget-object v1, v7, Lcom/jmgo/setting/recovery/RegionGuardTcp;->random:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextInt()I

    move-result v4

    move-object v1, v12

    move v15, v2

    move-object v2, v10

    move-wide/from16 v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;-><init>(Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;IIJ)V

    .line 89
    nop

    :goto_0
    if-ge v14, v15, :cond_13

    .line 90
    aget-byte v1, v0, v14

    and-int/lit16 v1, v1, 0xff

    if-nez v1, :cond_c

    goto :goto_3

    :cond_c
    if-ne v1, v13, :cond_d

    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    .line 91
    :cond_d
    add-int/lit8 v2, v14, 0x1

    if-lt v2, v15, :cond_f

    :cond_e
    :goto_1
    goto :goto_3

    :cond_f
    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    const/4 v3, 0x2

    if-lt v2, v3, :cond_e

    add-int v4, v14, v2

    if-le v4, v15, :cond_10

    goto :goto_1

    .line 92
    :cond_10
    if-ne v1, v3, :cond_11

    const/4 v1, 0x4

    if-ne v2, v1, :cond_12

    add-int/lit8 v14, v14, 0x2

    invoke-static {v0, v14}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->u16([BI)I

    move-result v2

    const/16 v5, 0x5b4

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v11, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v12, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->mss:I

    goto :goto_2

    :cond_11
    const/4 v1, 0x4

    .line 93
    :cond_12
    :goto_2
    nop

    .line 94
    move v14, v4

    goto :goto_0

    .line 95
    :cond_13
    :goto_3
    iget-object v0, v7, Lcom/jmgo/setting/recovery/RegionGuardTcp;->flows:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, v10, v12}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/jmgo/setting/recovery/RegionGuardTcp;->EMPTY:[B

    const/16 v3, 0x12

    move-object/from16 v1, p0

    move-object v2, v12

    move-wide/from16 v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->tracked(Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;I[BJ)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return v13

    .line 83
    :cond_14
    move v11, v2

    .line 97
    if-nez v3, :cond_17

    .line 98
    and-int/lit8 v0, v6, 0x10

    if-eqz v0, :cond_15

    :try_start_6
    iget-object v0, v7, Lcom/jmgo/setting/recovery/RegionGuardTcp;->sink:Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;

    sget-object v21, Lcom/jmgo/setting/recovery/RegionGuardTcp;->EMPTY:[B

    const/16 v22, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x4

    move-object/from16 v17, v10

    move/from16 v18, v5

    invoke-static/range {v17 .. v22}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->segment(Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;III[BZ)[B

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;->send([B)V

    goto :goto_5

    .line 99
    :cond_15
    iget-object v0, v7, Lcom/jmgo/setting/recovery/RegionGuardTcp;->sink:Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;

    add-int/2addr v1, v15

    and-int/lit8 v2, v6, 0x1

    if-eqz v2, :cond_16

    const/4 v3, 0x1

    goto :goto_4

    :cond_16
    const/4 v3, 0x0

    :goto_4
    add-int v19, v1, v3

    sget-object v21, Lcom/jmgo/setting/recovery/RegionGuardTcp;->EMPTY:[B

    const/16 v22, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x14

    move-object/from16 v17, v10

    invoke-static/range {v17 .. v22}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->segment(Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;III[BZ)[B

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;->send([B)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 100
    :goto_5
    monitor-exit p0

    return v13

    .line 102
    :cond_17
    :try_start_7
    iput-wide v8, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->last:J
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 103
    and-int/lit8 v2, v6, 0x10

    if-nez v2, :cond_18

    monitor-exit p0

    return v13

    .line 104
    :cond_18
    :try_start_8
    iget-boolean v2, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->established:Z

    const/4 v4, 0x0

    if-nez v2, :cond_1b

    .line 105
    iget v2, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->serverNext:I

    if-ne v5, v2, :cond_1a

    iget v2, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->clientNext:I

    if-eq v1, v2, :cond_19

    goto :goto_6

    .line 106
    :cond_19
    iput-boolean v13, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->established:Z

    iput-object v4, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->pending:[B
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_7

    .line 105
    :cond_1a
    :goto_6
    monitor-exit p0

    return v13

    .line 107
    :cond_1b
    :try_start_9
    iget-object v2, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->pending:[B

    if-eqz v2, :cond_1c

    iget v2, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->pendingEnd:I

    if-ne v5, v2, :cond_1c

    .line 108
    iput-object v4, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->pending:[B

    iget-boolean v2, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->ourFin:Z

    if-eqz v2, :cond_1d

    iput-boolean v13, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->finAck:Z

    goto :goto_7

    .line 109
    :cond_1c
    iget v2, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->serverNext:I

    sub-int/2addr v5, v2

    if-lez v5, :cond_1d

    invoke-direct {v7, v3}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->ack(Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    monitor-exit p0

    return v13

    .line 110
    :cond_1d
    :goto_7
    if-lez v15, :cond_21

    .line 112
    :try_start_a
    iget v2, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->clientNext:I

    if-ne v1, v2, :cond_20

    iget-boolean v2, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->responded:Z

    if-nez v2, :cond_20

    .line 113
    iget-object v2, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->request:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    add-int/2addr v2, v15

    const/16 v4, 0x4000

    if-le v2, v4, :cond_1e

    .line 114
    iget v0, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->clientNext:I

    add-int/2addr v0, v15

    iput v0, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->clientNext:I

    invoke-static {}, Lcom/jmgo/setting/recovery/RegionGuardHttp;->invalid()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    move-result-object v0

    iget-object v0, v0, Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;->bytes:[B

    iput-object v0, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->response:[B

    iput-boolean v13, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->responded:Z

    goto :goto_8

    .line 116
    :cond_1e
    iget-object v2, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->request:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v2, v0, v11, v15}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    iget v0, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->clientNext:I

    add-int/2addr v0, v15

    iput v0, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->clientNext:I

    .line 117
    iget-object v0, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->request:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/RegionGuardHttp;->parse([B)Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    move-result-object v0

    .line 118
    if-eqz v0, :cond_20

    .line 119
    iget-object v2, v0, Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;->bytes:[B

    iput-object v2, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->response:[B

    iput-boolean v13, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->responded:Z

    .line 120
    iget-boolean v0, v0, Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;->regional:Z

    if-eqz v0, :cond_1f

    iget-object v0, v7, Lcom/jmgo/setting/recovery/RegionGuardTcp;->handled:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 121
    :cond_1f
    iget-object v0, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->request:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 125
    :cond_20
    :goto_8
    invoke-direct {v7, v3}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->ack(Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;)V

    .line 127
    :cond_21
    and-int/lit8 v0, v6, 0x1

    if-eqz v0, :cond_22

    add-int/2addr v1, v15

    iget v2, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->clientNext:I

    if-ne v1, v2, :cond_22

    .line 128
    iget v0, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->clientNext:I

    add-int/2addr v0, v13

    iput v0, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->clientNext:I

    iput-boolean v13, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->peerFin:Z

    invoke-direct {v7, v3}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->ack(Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;)V

    .line 129
    iget-boolean v0, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->responded:Z

    if-nez v0, :cond_23

    iput-boolean v13, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->responded:Z

    invoke-static {}, Lcom/jmgo/setting/recovery/RegionGuardHttp;->invalid()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    move-result-object v0

    iget-object v0, v0, Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;->bytes:[B

    iput-object v0, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->response:[B

    iget-object v0, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->request:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    goto :goto_9

    .line 130
    :cond_22
    if-eqz v0, :cond_23

    invoke-direct {v7, v3}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->ack(Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;)V

    .line 131
    :cond_23
    :goto_9
    iget-boolean v0, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->finAck:Z

    if-eqz v0, :cond_24

    iget-boolean v0, v3, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->peerFin:Z

    if-eqz v0, :cond_24

    iget-object v0, v7, Lcom/jmgo/setting/recovery/RegionGuardTcp;->flows:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, v10}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    monitor-exit p0

    return v13

    .line 132
    :cond_24
    :try_start_b
    invoke-direct {v7, v3, v8, v9}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->next(Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;J)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 133
    monitor-exit p0

    return v13

    .line 78
    :cond_25
    :goto_a
    and-int/lit8 v0, v6, 0x10

    if-eqz v0, :cond_26

    :try_start_c
    iget-object v0, v7, Lcom/jmgo/setting/recovery/RegionGuardTcp;->sink:Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;

    sget-object v21, Lcom/jmgo/setting/recovery/RegionGuardTcp;->EMPTY:[B

    const/16 v22, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x4

    move-object/from16 v17, v10

    move/from16 v18, v5

    invoke-static/range {v17 .. v22}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->segment(Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;III[BZ)[B

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;->send([B)V

    goto :goto_c

    .line 79
    :cond_26
    iget-object v0, v7, Lcom/jmgo/setting/recovery/RegionGuardTcp;->sink:Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;

    add-int/2addr v1, v15

    and-int/lit8 v2, v6, 0x3

    if-eqz v2, :cond_27

    const/4 v3, 0x1

    goto :goto_b

    :cond_27
    const/4 v3, 0x0

    :goto_b
    add-int v19, v1, v3

    sget-object v21, Lcom/jmgo/setting/recovery/RegionGuardTcp;->EMPTY:[B

    const/16 v22, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x14

    move-object/from16 v17, v10

    invoke-static/range {v17 .. v22}, Lcom/jmgo/setting/recovery/RegionGuardTcp;->segment(Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;III[BZ)[B

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;->send([B)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 80
    :goto_c
    monitor-exit p0

    return v13

    .line 73
    :cond_28
    :goto_d
    monitor-exit p0

    return v13

    .line 71
    :cond_29
    :goto_e
    monitor-exit p0

    return v13

    .line 64
    :catchall_0
    move-exception v0

    :try_start_d
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    throw v0

    .line 65
    :cond_2a
    :goto_f
    monitor-exit p0

    const/4 v0, 0x0

    return v0
.end method

.method declared-synchronized tick(J)V
    .locals 7

    monitor-enter p0

    .line 136
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp;->flows:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 137
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 138
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;

    .line 139
    iget-wide v2, v1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->last:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0x4e20

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 140
    :cond_0
    iget-object v2, v1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->pending:[B

    if-eqz v2, :cond_2

    iget-wide v2, v1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->sendAt:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0x2bc

    cmp-long v6, v2, v4

    if-ltz v6, :cond_2

    .line 141
    iget v2, v1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->tries:I

    const/4 v3, 0x5

    if-lt v2, v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 142
    :cond_1
    iget v2, v1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->tries:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->tries:I

    iput-wide p1, v1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->sendAt:J

    iget-object v2, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp;->sink:Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;

    iget-object v1, v1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->pending:[B

    invoke-interface {v2, v1}, Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;->send([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 144
    :cond_2
    goto :goto_0

    .line 145
    :cond_3
    monitor-exit p0

    return-void

    .line 135
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
