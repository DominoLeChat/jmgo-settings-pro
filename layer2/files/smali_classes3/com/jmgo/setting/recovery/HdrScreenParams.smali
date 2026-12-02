.class public final Lcom/jmgo/setting/recovery/HdrScreenParams;
.super Ljava/lang/Object;
.source "HdrScreenParams.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;,
        Lcom/jmgo/setting/recovery/HdrScreenParams$Backend;
    }
.end annotation


# static fields
.field public static final KEY:I = 0x564

.field public static final MAX_GAIN:I = 0x14

.field public static final MAX_SIZE:I = 0x12c

.field public static final MIN_GAIN:I = 0x5

.field public static final MIN_SIZE:I = 0x3c

.field public static final MODE_DYNAMIC:I = 0x2

.field public static final MODE_KEY:I = 0x502

.field public static final SIZE_STEP:I = 0xa


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adjust(Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;ZI)Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;
    .locals 2

    .line 25
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    const/4 v1, 0x1

    if-eq p2, v1, :cond_0

    const/4 v1, -0x1

    if-eq p2, v1, :cond_0

    goto :goto_1

    .line 26
    :cond_0
    iget v1, p0, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->size:I

    iget p0, p0, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->gain:I

    .line 27
    if-eqz p1, :cond_1

    mul-int/lit8 p2, p2, 0xa

    add-int/2addr v1, p2

    const/16 p1, 0x12c

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 p2, 0x3c

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_0

    .line 28
    :cond_1
    const/16 p1, 0x14

    add-int/2addr p0, p2

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p1, 0x5

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 29
    :goto_0
    new-instance p1, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;

    invoke-direct {p1, v1, p0, v0}, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;-><init>(IILcom/jmgo/setting/recovery/HdrScreenParams$1;)V

    return-object p1

    .line 25
    :cond_2
    :goto_1
    return-object v0
.end method

.method public static confirmed(Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;)Z
    .locals 0

    .line 46
    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->wire()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->wire()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;
    .locals 3

    .line 18
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    const-string v1, "[0-9]{1,3}:[0-9]{1,2}"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 19
    :cond_0
    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 20
    const/4 v1, 0x0

    aget-object v1, p0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    aget-object p0, p0, v2

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 21
    const/16 v2, 0x3c

    if-lt v1, v2, :cond_1

    const/16 v2, 0x12c

    if-gt v1, v2, :cond_1

    const/4 v2, 0x5

    if-lt p0, v2, :cond_1

    const/16 v2, 0x14

    if-gt p0, v2, :cond_1

    new-instance v2, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;

    invoke-direct {v2, v1, p0, v0}, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;-><init>(IILcom/jmgo/setting/recovery/HdrScreenParams$1;)V

    move-object v0, v2

    :cond_1
    return-object v0

    .line 18
    :cond_2
    :goto_0
    return-object v0
.end method

.method public static readDynamic(Lcom/jmgo/setting/recovery/HdrScreenParams$Backend;)Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 37
    invoke-interface {p0}, Lcom/jmgo/setting/recovery/HdrScreenParams$Backend;->mode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-interface {p0}, Lcom/jmgo/setting/recovery/HdrScreenParams$Backend;->read()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/HdrScreenParams;->parse(Ljava/lang/String;)Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static request(Lcom/jmgo/setting/recovery/HdrScreenParams$Backend;ZI)Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 41
    invoke-static {p0}, Lcom/jmgo/setting/recovery/HdrScreenParams;->readDynamic(Lcom/jmgo/setting/recovery/HdrScreenParams$Backend;)Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/jmgo/setting/recovery/HdrScreenParams;->adjust(Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;ZI)Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;

    move-result-object p1

    .line 42
    const/4 p2, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->wire()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->wire()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-interface {p0}, Lcom/jmgo/setting/recovery/HdrScreenParams$Backend;->mode()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 43
    :cond_0
    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->wire()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/jmgo/setting/recovery/HdrScreenParams$Backend;->write(Ljava/lang/String;)I

    move-result p0

    if-gez p0, :cond_1

    move-object p1, p2

    :cond_1
    return-object p1

    .line 42
    :cond_2
    :goto_0
    return-object p2
.end method

.method public static supported(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 10
    const-string v0, "KD11CN"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "1.1.52.6"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
