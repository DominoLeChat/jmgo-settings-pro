.class public final Lcom/jmgo/setting/recovery/AxisFocusNavigator;
.super Ljava/lang/Object;
.source "AxisFocusNavigator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;
    }
.end annotation


# static fields
.field public static final DOWN:I = 0x14

.field public static final LEFT:I = 0x15

.field public static final RIGHT:I = 0x16

.field public static final UP:I = 0x13


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static naturalAxis(Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;I)I
    .locals 1

    .line 17
    if-ltz p1, :cond_1

    const/16 v0, 0x18

    if-ge p1, v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->isAnchor(I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 19
    :cond_0
    rem-int/lit8 v0, p1, 0x4

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->span(Ljava/lang/String;)I

    move-result p0

    .line 20
    add-int/lit8 p0, p0, -0x1

    div-int/lit8 p0, p0, 0x2

    add-int/2addr v0, p0

    return v0

    .line 18
    :cond_1
    :goto_0
    const/4 p0, -0x1

    return p0
.end method

.method public static next(Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;III)Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;
    .locals 8

    .line 23
    const/4 v0, 0x0

    if-eqz p0, :cond_12

    if-ltz p1, :cond_12

    const/16 v1, 0x18

    if-ge p1, v1, :cond_12

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->isAnchor(I)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_9

    .line 25
    :cond_0
    div-int/lit8 v1, p1, 0x4

    rem-int/lit8 v2, p1, 0x4

    .line 26
    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->span(Ljava/lang/String;)I

    move-result v3

    .line 27
    const/16 v4, 0x13

    const/4 v5, 0x1

    const/4 v6, 0x4

    if-eq p3, v4, :cond_9

    const/16 v7, 0x14

    if-ne p3, v7, :cond_1

    goto :goto_4

    .line 51
    :cond_1
    const/16 p2, 0x15

    if-eq p3, p2, :cond_3

    const/16 v4, 0x16

    if-ne p3, v4, :cond_2

    goto :goto_0

    .line 61
    :cond_2
    return-object v0

    .line 55
    :cond_3
    :goto_0
    if-ne p3, p2, :cond_4

    sub-int/2addr v2, v5

    goto :goto_1

    :cond_4
    add-int/2addr v2, v3

    .line 56
    :goto_1
    if-ltz v2, :cond_8

    if-lt v2, v6, :cond_5

    goto :goto_3

    .line 57
    :cond_5
    mul-int/2addr v1, v6

    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->anchorAt(I)I

    move-result p0

    .line 58
    if-ltz p0, :cond_7

    if-ne p0, p1, :cond_6

    goto :goto_2

    .line 59
    :cond_6
    new-instance p1, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;

    invoke-direct {p1, p0, v2}, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;-><init>(II)V

    return-object p1

    .line 58
    :cond_7
    :goto_2
    return-object v0

    .line 56
    :cond_8
    :goto_3
    return-object v0

    .line 28
    :cond_9
    :goto_4
    if-ne p3, v4, :cond_a

    const/4 p3, -0x1

    goto :goto_5

    :cond_a
    move p3, v5

    :goto_5
    add-int/2addr v1, p3

    .line 29
    if-ltz v1, :cond_11

    const/4 p3, 0x6

    if-lt v1, p3, :cond_b

    goto :goto_8

    .line 32
    :cond_b
    if-lt p2, v2, :cond_c

    add-int p3, v2, v3

    if-ge p2, p3, :cond_c

    .line 33
    goto :goto_6

    :cond_c
    sub-int/2addr v3, v5

    div-int/lit8 v3, v3, 0x2

    add-int p2, v2, v3

    .line 34
    :goto_6
    mul-int/2addr v1, v6

    add-int p3, v1, p2

    invoke-virtual {p0, p3}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->anchorAt(I)I

    move-result p3

    .line 35
    if-ltz p3, :cond_d

    if-eq p3, p1, :cond_d

    new-instance p0, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;

    invoke-direct {p0, p3, p2}, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;-><init>(II)V

    return-object p0

    .line 38
    :cond_d
    nop

    :goto_7
    if-ge v5, v6, :cond_10

    .line 39
    sub-int p3, p2, v5

    add-int v2, p2, v5

    .line 40
    if-ltz p3, :cond_e

    .line 41
    add-int v3, v1, p3

    invoke-virtual {p0, v3}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->anchorAt(I)I

    move-result v3

    .line 42
    if-ltz v3, :cond_e

    if-eq v3, p1, :cond_e

    new-instance p0, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;

    invoke-direct {p0, v3, p3}, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;-><init>(II)V

    return-object p0

    .line 44
    :cond_e
    if-ge v2, v6, :cond_f

    .line 45
    add-int p3, v1, v2

    invoke-virtual {p0, p3}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->anchorAt(I)I

    move-result p3

    .line 46
    if-ltz p3, :cond_f

    if-eq p3, p1, :cond_f

    new-instance p0, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;

    invoke-direct {p0, p3, v2}, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;-><init>(II)V

    return-object p0

    .line 38
    :cond_f
    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    .line 49
    :cond_10
    return-object v0

    .line 29
    :cond_11
    :goto_8
    return-object v0

    .line 24
    :cond_12
    :goto_9
    return-object v0
.end method
