.class public final Lcom/jmgo/setting/recovery/RegionGuardHttp;
.super Ljava/lang/Object;
.source "RegionGuardHttp.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;
    }
.end annotation


# static fields
.field static final MAX_REQUEST:I = 0x4000


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static failure()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;
    .locals 5

    .line 19
    new-instance v0, Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    const-string v1, "{\"error\":\"locally filtered\"}"

    const/4 v2, 0x0

    const/16 v3, 0x1f7

    const-string v4, "Service Unavailable"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    return-object v0
.end method

.method static invalid()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;
    .locals 5

    .line 20
    new-instance v0, Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    const-string v1, "{}"

    const/4 v2, 0x0

    const/16 v3, 0x190

    const-string v4, "Bad Request"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    return-object v0
.end method

.method static parse([B)Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;
    .locals 15

    .line 23
    array-length v0, p0

    const/16 v1, 0x4000

    if-le v0, v1, :cond_0

    invoke-static {}, Lcom/jmgo/setting/recovery/RegionGuardHttp;->invalid()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    move-result-object p0

    return-object p0

    .line 24
    :cond_0
    new-instance v0, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 25
    const-string v2, "\r\n\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 26
    const/4 v3, 0x0

    if-gez v2, :cond_2

    array-length p0, p0

    if-ne p0, v1, :cond_1

    invoke-static {}, Lcom/jmgo/setting/recovery/RegionGuardHttp;->invalid()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    move-result-object v3

    :cond_1
    return-object v3

    .line 27
    :cond_2
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v4, "\r\n"

    const/4 v5, -0x1

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 28
    aget-object v4, v0, v1

    const-string v6, " "

    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 29
    array-length v5, v4

    const/4 v6, 0x3

    if-ne v5, v6, :cond_1a

    aget-object v5, v4, v1

    const-string v6, "GET"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    aget-object v5, v4, v1

    const-string v7, "POST"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1a

    :cond_3
    const/4 v5, 0x2

    aget-object v5, v4, v5

    const-string v7, "HTTP/1.1"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    goto/16 :goto_8

    .line 30
    :cond_4
    nop

    .line 31
    const/4 v5, 0x1

    move-object v8, v3

    const/4 v7, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    array-length v11, v0

    if-ge v7, v11, :cond_e

    .line 32
    aget-object v11, v0, v7

    const/16 v12, 0x3a

    invoke-virtual {v11, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    .line 33
    if-lez v12, :cond_d

    invoke-virtual {v11, v1}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-static {v13}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v13

    if-eqz v13, :cond_5

    goto :goto_4

    .line 34
    :cond_5
    invoke-virtual {v11, v1, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 35
    const-string v12, "host"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7

    if-eqz v8, :cond_6

    invoke-static {}, Lcom/jmgo/setting/recovery/RegionGuardHttp;->invalid()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    move-result-object p0

    return-object p0

    :cond_6
    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 36
    :cond_7
    const-string v12, "transfer-encoding"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_c

    const-string v12, "expect"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_8

    goto :goto_3

    .line 37
    :cond_8
    const-string v12, "content-length"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_b

    .line 38
    if-nez v10, :cond_a

    const-string v9, "[0-9]{1,5}"

    invoke-virtual {v11, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_9

    goto :goto_1

    .line 39
    :cond_9
    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    const/4 v10, 0x1

    goto :goto_2

    .line 38
    :cond_a
    :goto_1
    invoke-static {}, Lcom/jmgo/setting/recovery/RegionGuardHttp;->invalid()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    move-result-object p0

    return-object p0

    .line 31
    :cond_b
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 36
    :cond_c
    :goto_3
    invoke-static {}, Lcom/jmgo/setting/recovery/RegionGuardHttp;->invalid()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    move-result-object p0

    return-object p0

    .line 33
    :cond_d
    :goto_4
    invoke-static {}, Lcom/jmgo/setting/recovery/RegionGuardHttp;->invalid()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    move-result-object p0

    return-object p0

    .line 42
    :cond_e
    if-eqz v8, :cond_19

    rsub-int v0, v2, 0x4000

    add-int/lit8 v0, v0, -0x4

    if-le v9, v0, :cond_f

    goto/16 :goto_7

    .line 43
    :cond_f
    array-length v0, p0

    add-int/lit8 v2, v2, 0x4

    add-int/2addr v2, v9

    if-ge v0, v2, :cond_10

    return-object v3

    .line 44
    :cond_10
    array-length p0, p0

    if-le p0, v2, :cond_11

    invoke-static {}, Lcom/jmgo/setting/recovery/RegionGuardHttp;->invalid()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    move-result-object p0

    return-object p0

    .line 45
    :cond_11
    const-string p0, "120.76.102.51:9999"

    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    const-string p0, "gateway.sorstek.com"

    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    const-string p0, "gateway.sorstek.com:80"

    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    const-string p0, "dev.gateway.sorstek.com"

    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    const-string p0, "dev.gateway.sorstek.com:80"

    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    const-string p0, "dev.sorstek.com"

    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    const-string p0, "hy.sorstek.com"

    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    invoke-static {}, Lcom/jmgo/setting/recovery/RegionGuardHttp;->failure()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    move-result-object p0

    return-object p0

    .line 46
    :cond_12
    aget-object p0, v4, v5

    .line 47
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    const-string v0, "//"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    const/16 v0, 0x23

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_13

    goto :goto_6

    .line 48
    :cond_13
    const/16 v0, 0x3f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_14

    goto :goto_5

    :cond_14
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 49
    :goto_5
    aget-object v0, v4, v1

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "OK"

    const/16 v3, 0xc8

    if-eqz v0, :cond_15

    if-nez v9, :cond_15

    const-string v0, "/microservice-tmu/tmu/regional/v1/check"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 50
    new-instance p0, Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    const-string v0, "{\"resultCode\":0,\"description\":\"\",\"vo\":true,\"strongLock\":false}"

    invoke-direct {p0, v3, v2, v0, v5}, Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    return-object p0

    .line 51
    :cond_15
    aget-object v0, v4, v1

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    if-nez v9, :cond_17

    const-string v0, "/machine/channel_transregional_check"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    const-string v0, "/machine/industry_transregional_check"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_17

    .line 52
    :cond_16
    new-instance p0, Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    const-string v0, "{\"code\":100,\"data\":{\"check_result\":true,\"msg\":\"\"},\"msg\":\"\"}"

    invoke-direct {p0, v3, v2, v0, v5}, Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    return-object p0

    .line 53
    :cond_17
    invoke-static {}, Lcom/jmgo/setting/recovery/RegionGuardHttp;->failure()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    move-result-object p0

    return-object p0

    .line 47
    :cond_18
    :goto_6
    invoke-static {}, Lcom/jmgo/setting/recovery/RegionGuardHttp;->invalid()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    move-result-object p0

    return-object p0

    .line 42
    :cond_19
    :goto_7
    invoke-static {}, Lcom/jmgo/setting/recovery/RegionGuardHttp;->invalid()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    move-result-object p0

    return-object p0

    .line 29
    :cond_1a
    :goto_8
    invoke-static {}, Lcom/jmgo/setting/recovery/RegionGuardHttp;->invalid()Lcom/jmgo/setting/recovery/RegionGuardHttp$Reply;

    move-result-object p0

    return-object p0
.end method
