.class public final Lio/github/jmgotemp/DmdThresholdCompat;
.super Ljava/lang/Object;
.source "DmdThresholdCompat.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static shutdown([D)D
    .locals 6

    .line 7
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    if-nez p0, :cond_0

    return-wide v0

    .line 9
    :cond_0
    array-length v2, p0

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-ne v2, v3, :cond_1

    .line 11
    aget-wide v2, p0, v4

    goto :goto_0

    .line 12
    :cond_1
    array-length v2, p0

    const/4 v3, 0x3

    if-eq v2, v3, :cond_2

    array-length v2, p0

    const/4 v3, 0x4

    if-ne v2, v3, :cond_4

    :cond_2
    aget-wide v2, p0, v4

    const-wide/high16 v4, 0x401c000000000000L    # 7.0

    cmpl-double v2, v2, v4

    if-nez v2, :cond_4

    .line 14
    const/4 v2, 0x1

    aget-wide v2, p0, v2

    .line 19
    :goto_0
    invoke-static {v2, v3}, Ljava/lang/Double;->isFinite(D)Z

    move-result p0

    if-eqz p0, :cond_3

    const-wide/high16 v4, 0x4034000000000000L    # 20.0

    cmpl-double p0, v2, v4

    if-ltz p0, :cond_3

    const-wide v4, 0x4062c00000000000L    # 150.0

    cmpg-double p0, v2, v4

    if-gtz p0, :cond_3

    .line 20
    move-wide v0, v2

    goto :goto_1

    :cond_3
    nop

    .line 19
    :goto_1
    return-wide v0

    .line 16
    :cond_4
    return-wide v0
.end method
