.class public final Lcom/jmgo/setting/recovery/RegionGuardPackets;
.super Ljava/lang/Object;
.source "RegionGuardPackets.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;
    }
.end annotation


# static fields
.field static final DNS_IP:I = 0xa6fde01

.field static final DROP_IP:I = 0x784c6633

.field static final MAX_DNS:I = 0x5c0


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blocked(Ljava/lang/String;)Z
    .locals 1

    .line 44
    const-string v0, "sorstek.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".sorstek.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static checksum([BIIJ)I
    .locals 5

    .line 74
    nop

    .line 75
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_1

    add-int v2, p1, v1

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    add-int/lit8 v4, v1, 0x1

    if-ge v4, p2, :cond_0

    add-int/lit8 v2, v2, 0x1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    or-int/2addr v2, v3

    int-to-long v2, v2

    add-long/2addr p3, v2

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 76
    :cond_1
    :goto_2
    const/16 p0, 0x10

    ushr-long p0, p3, p0

    const-wide/16 v0, 0x0

    cmp-long p2, p0, v0

    if-eqz p2, :cond_2

    const-wide/32 v0, 0xffff

    and-long p2, p3, v0

    add-long p3, p2, p0

    goto :goto_2

    .line 77
    :cond_2
    not-long p0, p3

    long-to-int p1, p0

    const p0, 0xffff

    and-int/2addr p0, p1

    return p0
.end method

.method static drop([BI)Z
    .locals 2

    .line 12
    const/16 v0, 0x14

    const/4 v1, 0x0

    if-lt p1, v0, :cond_0

    aget-byte p1, p0, v1

    const/4 v0, 0x4

    ushr-int/2addr p1, v0

    and-int/lit8 p1, p1, 0xf

    if-ne p1, v0, :cond_0

    const/16 p1, 0x10

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u32([BI)I

    move-result p0

    const p1, 0x784c6633

    if-ne p0, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method static error(Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;I)[B
    .locals 3

    .line 47
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->dns:[B

    iget v1, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->end:I

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    .line 48
    iget-object p0, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->dns:[B

    const/4 v1, 0x2

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u16([BI)I

    move-result p0

    and-int/lit16 p0, p0, 0x100

    const v2, 0x8080

    or-int/2addr p0, v2

    and-int/lit8 p1, p1, 0xf

    or-int/2addr p0, p1

    invoke-static {v0, v1, p0}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    .line 49
    const/4 p0, 0x6

    const/4 p1, 0x0

    invoke-static {v0, p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    const/16 p0, 0x8

    invoke-static {v0, p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    const/16 p0, 0xa

    invoke-static {v0, p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    .line 50
    return-object v0
.end method

.method static matches(Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;[B)Z
    .locals 7

    .line 64
    array-length v0, p1

    iget v1, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->end:I

    const/4 v2, 0x0

    if-lt v0, v1, :cond_5

    invoke-static {p1, v2}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u16([BI)I

    move-result v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->dns:[B

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u16([BI)I

    move-result v1

    if-ne v0, v1, :cond_5

    const/4 v0, 0x2

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_5

    const/4 v0, 0x4

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u16([BI)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_1

    .line 65
    :cond_0
    const/16 v0, 0xc

    :goto_0
    iget v3, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->end:I

    if-ge v0, v3, :cond_4

    .line 66
    iget-object v3, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->dns:[B

    aget-byte v3, v3, v0

    and-int/lit16 v3, v3, 0xff

    aget-byte v4, p1, v0

    and-int/lit16 v4, v4, 0xff

    .line 67
    const/16 v5, 0x5a

    const/16 v6, 0x41

    if-lt v3, v6, :cond_1

    if-gt v3, v5, :cond_1

    add-int/lit8 v3, v3, 0x20

    .line 68
    :cond_1
    if-lt v4, v6, :cond_2

    if-gt v4, v5, :cond_2

    add-int/lit8 v4, v4, 0x20

    .line 69
    :cond_2
    if-eq v3, v4, :cond_3

    return v2

    .line 65
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 71
    :cond_4
    return v1

    .line 64
    :cond_5
    :goto_1
    return v2
.end method

.method static parse([BI)Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;
    .locals 13

    .line 18
    const/16 v0, 0x28

    const/4 v1, 0x0

    if-lt p1, v0, :cond_11

    const/4 v0, 0x0

    aget-byte v2, p0, v0

    const/4 v3, 0x4

    ushr-int/2addr v2, v3

    and-int/lit8 v2, v2, 0xf

    if-eq v2, v3, :cond_0

    goto/16 :goto_8

    .line 19
    :cond_0
    aget-byte v2, p0, v0

    and-int/lit8 v2, v2, 0xf

    mul-int/lit8 v2, v2, 0x4

    const/4 v4, 0x2

    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u16([BI)I

    move-result v5

    .line 20
    const/16 v6, 0x14

    if-lt v2, v6, :cond_10

    add-int/lit8 v7, v2, 0x14

    if-gt v7, p1, :cond_10

    if-gt v5, p1, :cond_10

    if-lt v5, v7, :cond_10

    const/4 p1, 0x6

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u16([BI)I

    move-result p1

    and-int/lit16 p1, p1, 0x3fff

    if-nez p1, :cond_10

    const/16 p1, 0x9

    aget-byte p1, p0, p1

    const/16 v7, 0x11

    if-ne p1, v7, :cond_10

    .line 21
    const/16 p1, 0x10

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u32([BI)I

    move-result p1

    const v7, 0xa6fde01

    if-ne p1, v7, :cond_10

    add-int/lit8 p1, v2, 0x2

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u16([BI)I

    move-result p1

    const/16 v7, 0x35

    if-eq p1, v7, :cond_1

    goto/16 :goto_7

    .line 22
    :cond_1
    add-int/lit8 p1, v2, 0x4

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u16([BI)I

    move-result p1

    .line 23
    if-lt p1, v6, :cond_f

    add-int v6, v2, p1

    if-ne v6, v5, :cond_f

    add-int/lit8 p1, p1, -0x8

    const/16 v5, 0x5c0

    if-le p1, v5, :cond_2

    goto/16 :goto_6

    .line 24
    :cond_2
    add-int/lit8 p1, v2, 0x8

    invoke-static {p0, p1, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v11

    .line 25
    aget-byte p1, v11, v4

    and-int/lit16 p1, p1, 0xf8

    if-nez p1, :cond_e

    invoke-static {v11, v3}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u16([BI)I

    move-result p1

    const/4 v4, 0x1

    if-eq p1, v4, :cond_3

    goto/16 :goto_5

    .line 26
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v5, 0xc

    const/16 v6, 0xc

    .line 27
    :goto_0
    array-length v7, v11

    if-ge v6, v7, :cond_d

    .line 28
    add-int/lit8 v7, v6, 0x1

    aget-byte v6, v11, v6

    and-int/lit16 v6, v6, 0xff

    .line 29
    if-nez v6, :cond_6

    .line 30
    add-int/lit8 v10, v7, 0x4

    array-length v0, v11

    if-gt v10, v0, :cond_5

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    .line 31
    :cond_4
    new-instance v0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;

    invoke-static {p0, v5}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u32([BI)I

    move-result v8

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u16([BI)I

    move-result v9

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;-><init>(III[BLjava/lang/String;)V

    return-object v0

    .line 30
    :cond_5
    :goto_1
    return-object v1

    .line 33
    :cond_6
    const/16 v8, 0x3f

    if-gt v6, v8, :cond_c

    add-int v8, v7, v6

    array-length v9, v11

    if-gt v8, v9, :cond_c

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    add-int/2addr v8, v6

    add-int/2addr v8, v4

    const/16 v9, 0xfe

    if-le v8, v9, :cond_7

    goto :goto_4

    .line 34
    :cond_7
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    const/16 v9, 0x2e

    if-lez v8, :cond_8

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 35
    :cond_8
    const/4 v8, 0x0

    :goto_2
    if-ge v8, v6, :cond_b

    .line 36
    add-int/lit8 v10, v7, 0x1

    aget-byte v7, v11, v7

    and-int/lit16 v7, v7, 0xff

    .line 37
    const/16 v12, 0x21

    if-lt v7, v12, :cond_a

    const/16 v12, 0x7e

    if-gt v7, v12, :cond_a

    if-ne v7, v9, :cond_9

    goto :goto_3

    .line 38
    :cond_9
    int-to-char v7, v7

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 35
    add-int/lit8 v8, v8, 0x1

    move v7, v10

    goto :goto_2

    .line 37
    :cond_a
    :goto_3
    return-object v1

    .line 40
    :cond_b
    move v6, v7

    goto :goto_0

    .line 33
    :cond_c
    :goto_4
    return-object v1

    .line 41
    :cond_d
    return-object v1

    .line 25
    :cond_e
    :goto_5
    return-object v1

    .line 23
    :cond_f
    :goto_6
    return-object v1

    .line 21
    :cond_10
    :goto_7
    return-object v1

    .line 18
    :cond_11
    :goto_8
    return-object v1
.end method

.method static put16([BII)V
    .locals 1

    .line 10
    ushr-int/lit8 v0, p2, 0x8

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    return-void
.end method

.method static put32([BII)V
    .locals 1

    .line 11
    ushr-int/lit8 v0, p2, 0x10

    invoke-static {p0, p1, v0}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    return-void
.end method

.method static redirected(Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;)[B
    .locals 4

    .line 54
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->error(Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;I)[B

    move-result-object v0

    .line 55
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->dns:[B

    iget v2, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->end:I

    const/4 v3, 0x4

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u16([BI)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->dns:[B

    iget p0, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->end:I

    add-int/lit8 p0, p0, -0x2

    invoke-static {v1, p0}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u16([BI)I

    move-result p0

    if-eq p0, v2, :cond_0

    goto :goto_0

    .line 56
    :cond_0
    array-length p0, v0

    .line 57
    add-int/lit8 v1, p0, 0x10

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    .line 58
    const/4 v1, 0x6

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    const v1, 0xc00c

    invoke-static {v0, p0, v1}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    .line 59
    add-int/lit8 v1, p0, 0x2

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    add-int/lit8 v1, p0, 0x4

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    add-int/lit8 v1, p0, 0x6

    const/16 v2, 0x1e

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put32([BII)V

    .line 60
    add-int/lit8 v1, p0, 0xa

    invoke-static {v0, v1, v3}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    add-int/lit8 p0, p0, 0xc

    const v1, 0xa6fde03

    invoke-static {v0, p0, v1}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put32([BII)V

    .line 61
    return-object v0

    .line 55
    :cond_1
    :goto_0
    return-object v0
.end method

.method static reply(Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;[B)[B
    .locals 9

    .line 80
    array-length v0, p1

    const/16 v1, 0x5c0

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-le v0, v1, :cond_0

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->error(Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;I)[B

    move-result-object p1

    aget-byte v0, p1, v2

    or-int/2addr v0, v2

    int-to-byte v0, v0

    aput-byte v0, p1, v2

    .line 81
    :cond_0
    array-length v0, p1

    const/16 v1, 0x1c

    add-int/2addr v0, v1

    new-array v4, v0, [B

    const/16 v5, 0x45

    aput-byte v5, v4, v3

    .line 82
    invoke-static {v4, v2, v0}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    const/16 v0, 0x40

    const/16 v2, 0x8

    aput-byte v0, v4, v2

    const/16 v0, 0x9

    const/16 v5, 0x11

    aput-byte v5, v4, v0

    .line 83
    const/16 v0, 0xc

    const v6, 0xa6fde01

    invoke-static {v4, v0, v6}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put32([BII)V

    iget v0, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->source:I

    const/16 v6, 0x10

    invoke-static {v4, v6, v0}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put32([BII)V

    .line 84
    const-wide/16 v7, 0x0

    const/16 v0, 0x14

    invoke-static {v4, v3, v0, v7, v8}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->checksum([BIIJ)I

    move-result v7

    const/16 v8, 0xa

    invoke-static {v4, v8, v7}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    .line 85
    const/16 v7, 0x35

    invoke-static {v4, v0, v7}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    const/16 v7, 0x16

    iget v8, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->port:I

    invoke-static {v4, v7, v8}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    array-length v7, p1

    add-int/2addr v7, v2

    const/16 v8, 0x18

    invoke-static {v4, v8, v7}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    .line 86
    array-length v7, p1

    invoke-static {p1, v3, v4, v1, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 87
    iget v1, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->source:I

    ushr-int/2addr v1, v6

    const v3, 0xe870

    add-int/2addr v1, v3

    iget p0, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->source:I

    const v3, 0xffff

    and-int/2addr p0, v3

    add-int/2addr v1, p0

    add-int/2addr v1, v5

    add-int/2addr v1, v2

    array-length p0, p1

    add-int/2addr v1, p0

    int-to-long v5, v1

    .line 88
    array-length p0, p1

    add-int/2addr p0, v2

    invoke-static {v4, v0, p0, v5, v6}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->checksum([BIIJ)I

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move v3, p0

    :goto_0
    const/16 p0, 0x1a

    invoke-static {v4, p0, v3}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->put16([BII)V

    .line 89
    return-object v4
.end method

.method static u16([BI)I
    .locals 1

    .line 8
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method static u32([BI)I
    .locals 1

    .line 9
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u16([BI)I

    move-result v0

    shl-int/lit8 v0, v0, 0x10

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardPackets;->u16([BI)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method
