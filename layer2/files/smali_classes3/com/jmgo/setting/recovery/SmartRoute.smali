.class public final Lcom/jmgo/setting/recovery/SmartRoute;
.super Ljava/lang/Object;
.source "SmartRoute.java"


# static fields
.field private static final APERTURES:[I

.field private static final LIGHTS:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 5
    const/16 v0, 0xf

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/jmgo/setting/recovery/SmartRoute;->APERTURES:[I

    .line 6
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/jmgo/setting/recovery/SmartRoute;->LIGHTS:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7
        0x7
        0x7
        0x7
        0x7
        0x6
        0x5
        0x5
        0x5
        0x5
        0x5
        0x5
        0x4
        0x3
        0x2
    .end array-data

    :array_1
    .array-data 4
        0x1
        0x2
        0x3
        0x4
        0x5
        0x5
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xa
        0xa
        0xa
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adjacent(II)I
    .locals 2

    .line 17
    const/4 v0, -0x1

    if-ltz p0, :cond_2

    invoke-static {}, Lcom/jmgo/setting/recovery/SmartRoute;->size()I

    move-result v1

    if-lt p0, v1, :cond_0

    goto :goto_0

    .line 18
    :cond_0
    const/4 v1, 0x1

    if-lez p1, :cond_1

    move v0, v1

    :cond_1
    add-int/2addr p0, v0

    .line 19
    invoke-static {}, Lcom/jmgo/setting/recovery/SmartRoute;->size()I

    move-result p1

    sub-int/2addr p1, v1

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    .line 17
    :cond_2
    :goto_0
    return v0
.end method

.method public static aperture(I)I
    .locals 1

    .line 9
    sget-object v0, Lcom/jmgo/setting/recovery/SmartRoute;->APERTURES:[I

    aget p0, v0, p0

    return p0
.end method

.method public static brightness(I)I
    .locals 1

    .line 10
    sget-object v0, Lcom/jmgo/setting/recovery/SmartRoute;->LIGHTS:[I

    aget p0, v0, p0

    return p0
.end method

.method public static changesOneAxis(II)Z
    .locals 4

    .line 22
    const/4 v0, 0x0

    if-ltz p0, :cond_2

    if-ltz p1, :cond_2

    invoke-static {}, Lcom/jmgo/setting/recovery/SmartRoute;->size()I

    move-result v1

    if-ge p0, v1, :cond_2

    invoke-static {}, Lcom/jmgo/setting/recovery/SmartRoute;->size()I

    move-result v1

    if-ge p1, v1, :cond_2

    sub-int v1, p1, p0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 23
    :cond_0
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SmartRoute;->brightness(I)I

    move-result v1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SmartRoute;->brightness(I)I

    move-result v3

    sub-int/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    .line 24
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SmartRoute;->aperture(I)I

    move-result p1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SmartRoute;->aperture(I)I

    move-result p0

    sub-int/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p0

    .line 25
    add-int/2addr v1, p0

    if-ne v1, v2, :cond_1

    move v0, v2

    :cond_1
    return v0

    .line 22
    :cond_2
    :goto_0
    return v0
.end method

.method public static indexOf(II)I
    .locals 2

    .line 12
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/jmgo/setting/recovery/SmartRoute;->APERTURES:[I

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 13
    sget-object v1, Lcom/jmgo/setting/recovery/SmartRoute;->APERTURES:[I

    aget v1, v1, v0

    if-ne v1, p0, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/SmartRoute;->LIGHTS:[I

    aget v1, v1, v0

    if-ne v1, p1, :cond_0

    return v0

    .line 12
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 14
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static irisTransition(II)Z
    .locals 0

    .line 64
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SmartRoute;->aperture(I)I

    move-result p0

    invoke-static {p1}, Lcom/jmgo/setting/recovery/SmartRoute;->aperture(I)I

    move-result p1

    if-eq p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static nextFromAny(III)[I
    .locals 9

    .line 36
    const/4 v0, 0x2

    const/4 v1, 0x0

    if-lt p0, v0, :cond_b

    const/4 v0, 0x7

    if-gt p0, v0, :cond_b

    const/4 v0, 0x1

    if-lt p1, v0, :cond_b

    const/16 v2, 0xa

    if-gt p1, v2, :cond_b

    if-nez p2, :cond_0

    goto/16 :goto_3

    .line 37
    :cond_0
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SmartRoute;->indexOf(II)I

    move-result v2

    .line 38
    if-ltz v2, :cond_1

    .line 39
    invoke-static {v2, p2}, Lcom/jmgo/setting/recovery/SmartRoute;->adjacent(II)I

    move-result p0

    .line 40
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SmartRoute;->aperture(I)I

    move-result p1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SmartRoute;->brightness(I)I

    move-result p0

    filled-new-array {p1, p0}, [I

    move-result-object p0

    return-object p0

    .line 42
    :cond_1
    nop

    .line 43
    nop

    .line 44
    const/4 v2, 0x0

    const/4 v3, -0x1

    const v4, 0x7fffffff

    move v5, v2

    :goto_0
    invoke-static {}, Lcom/jmgo/setting/recovery/SmartRoute;->size()I

    move-result v6

    if-ge v5, v6, :cond_7

    .line 45
    invoke-static {v5}, Lcom/jmgo/setting/recovery/SmartRoute;->aperture(I)I

    move-result v6

    invoke-static {v5}, Lcom/jmgo/setting/recovery/SmartRoute;->brightness(I)I

    move-result v7

    .line 46
    if-lez p2, :cond_3

    if-gt v6, p0, :cond_2

    if-lt v7, p1, :cond_2

    move v8, v0

    goto :goto_1

    :cond_2
    move v8, v2

    goto :goto_1

    .line 47
    :cond_3
    if-lt v6, p0, :cond_4

    if-gt v7, p1, :cond_4

    move v8, v0

    goto :goto_1

    :cond_4
    move v8, v2

    .line 48
    :goto_1
    if-nez v8, :cond_5

    goto :goto_2

    .line 49
    :cond_5
    sub-int/2addr v6, p0

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    sub-int/2addr v7, p1

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    add-int/2addr v6, v7

    .line 50
    if-ge v6, v4, :cond_6

    .line 51
    nop

    .line 52
    move v3, v5

    move v4, v6

    .line 44
    :cond_6
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 55
    :cond_7
    if-gez v3, :cond_8

    return-object v1

    .line 56
    :cond_8
    invoke-static {v3}, Lcom/jmgo/setting/recovery/SmartRoute;->aperture(I)I

    move-result p2

    invoke-static {v3}, Lcom/jmgo/setting/recovery/SmartRoute;->brightness(I)I

    move-result v0

    .line 59
    if-eq p2, p0, :cond_9

    invoke-static {p2, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p2

    add-int/2addr p0, p2

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0

    .line 60
    :cond_9
    if-eq v0, p1, :cond_a

    invoke-static {v0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p2

    add-int/2addr p1, p2

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0

    .line 61
    :cond_a
    return-object v1

    .line 36
    :cond_b
    :goto_3
    return-object v1
.end method

.method public static size()I
    .locals 1

    .line 8
    sget-object v0, Lcom/jmgo/setting/recovery/SmartRoute;->APERTURES:[I

    array-length v0, v0

    return v0
.end method
