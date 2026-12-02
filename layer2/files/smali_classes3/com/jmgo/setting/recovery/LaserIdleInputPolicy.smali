.class public final Lcom/jmgo/setting/recovery/LaserIdleInputPolicy;
.super Ljava/lang/Object;
.source "LaserIdleInputPolicy.java"


# static fields
.field public static final EVENT_GAP_MS:J = 0xbb8L

.field public static final HARD_CHAIN_MS:J = 0x7530L


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static scrollIsHumanInput(JJJ)Z
    .locals 4

    .line 42
    const-wide/16 v0, 0x0

    cmp-long v2, p4, v0

    const/4 v3, 0x0

    if-ltz v2, :cond_4

    cmp-long v2, p0, v0

    if-lez v2, :cond_4

    cmp-long v0, p2, v0

    if-gez v0, :cond_0

    goto :goto_0

    .line 43
    :cond_0
    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    .line 44
    cmp-long v0, p4, p2

    if-gez v0, :cond_1

    return v3

    .line 45
    :cond_1
    sub-long p2, p4, p2

    const-wide/16 v0, 0xbb8

    cmp-long p2, p2, v0

    if-lez p2, :cond_2

    return v3

    .line 46
    :cond_2
    sub-long/2addr p4, p0

    const-wide/16 p0, 0x7530

    cmp-long p0, p4, p0

    if-gtz p0, :cond_3

    const/4 v3, 0x1

    :cond_3
    return v3

    .line 42
    :cond_4
    :goto_0
    return v3
.end method

.method public static shouldTurnOff(IJ)Z
    .locals 6

    .line 25
    const/4 v0, 0x5

    const/4 v1, 0x0

    if-eq p0, v0, :cond_0

    const/16 v0, 0xa

    if-eq p0, v0, :cond_0

    const/16 v0, 0xf

    if-eq p0, v0, :cond_0

    const/16 v0, 0x1e

    if-eq p0, v0, :cond_0

    .line 26
    return v1

    .line 27
    :cond_0
    int-to-long v2, p0

    const-wide/32 v4, 0xea60

    mul-long/2addr v2, v4

    cmp-long p0, p1, v2

    if-ltz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method
