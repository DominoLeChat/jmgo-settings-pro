.class public final Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;
.super Ljava/lang/Object;
.source "UnifiedDashboardBoard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;
    }
.end annotation


# static fields
.field public static final COLS:I = 0x4

.field private static final COVERED:Ljava/lang/String; = "covered"

.field private static final EMPTY:Ljava/lang/String; = "empty"

.field public static final ROWS:I = 0x6

.field public static final SIZE:I = 0x18


# instance fields
.field private cells:[Ljava/lang/String;


# direct methods
.method public constructor <init>([Ljava/lang/String;)V
    .locals 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    if-eqz p1, :cond_0

    array-length v0, p1

    const/16 v1, 0x18

    if-ne v0, v1, :cond_0

    .line 28
    invoke-virtual {p1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    .line 29
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->validate()V

    .line 30
    return-void

    .line 27
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Need exactly 24 cells"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private checkUnique(Ljava/lang/String;I)V
    .locals 2

    .line 119
    const-string v0, "empty"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 120
    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x18

    if-ge v0, v1, :cond_3

    .line 121
    if-eq v0, p2, :cond_2

    iget-object v1, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 122
    :cond_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Duplicate "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 120
    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 123
    :cond_3
    return-void
.end method

.method private static clear([Ljava/lang/String;I)V
    .locals 3

    .line 66
    aget-object v0, p0, p1

    invoke-static {v0}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->span(Ljava/lang/String;)I

    move-result v0

    .line 67
    move v1, p1

    :goto_0
    add-int v2, p1, v0

    if-ge v1, v2, :cond_0

    const-string v2, "empty"

    aput-object v2, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 68
    :cond_0
    return-void
.end method

.method public static decode(Ljava/lang/String;)Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;
    .locals 4

    .line 163
    if-eqz p0, :cond_1

    const-string v0, "jmgo-fixed-grid-v2\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 165
    const-string v0, "\n"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 166
    array-length v0, p0

    const/16 v1, 0x1a

    if-ne v0, v1, :cond_0

    const/16 v0, 0x19

    aget-object v0, p0, v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 168
    const/16 v0, 0x18

    new-array v1, v0, [Ljava/lang/String;

    .line 169
    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {p0, v2, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 170
    new-instance p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;-><init>([Ljava/lang/String;)V

    return-object p0

    .line 167
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Broken grid size"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 164
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unsupported grid schema"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static defaults()Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;
    .locals 1

    .line 48
    invoke-static {}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->defaults()Lcom/jmgo/setting/recovery/UnifiedDashboardModel;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->fromModel(Lcom/jmgo/setting/recovery/UnifiedDashboardModel;)Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    move-result-object v0

    return-object v0
.end method

.method private static firstAvailable([Ljava/lang/String;I)I
    .locals 2

    .line 51
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x18

    if-ge v0, v1, :cond_1

    .line 52
    invoke-static {p0, v0, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->fits([Ljava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    .line 51
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 53
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static fits([Ljava/lang/String;II)Z
    .locals 3

    .line 56
    const/4 v0, 0x0

    if-ltz p1, :cond_3

    add-int v1, p1, p2

    const/16 v2, 0x18

    if-gt v1, v2, :cond_3

    rem-int/lit8 v2, p1, 0x4

    add-int/2addr v2, p2

    const/4 p2, 0x4

    if-le v2, p2, :cond_0

    goto :goto_1

    .line 57
    :cond_0
    nop

    :goto_0
    if-ge p1, v1, :cond_2

    const-string p2, "empty"

    aget-object v2, p0, p1

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    return v0

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 58
    :cond_2
    const/4 p0, 0x1

    return p0

    .line 56
    :cond_3
    :goto_1
    return v0
.end method

.method public static fromModel(Lcom/jmgo/setting/recovery/UnifiedDashboardModel;)Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;
    .locals 7

    .line 32
    const/16 v0, 0x18

    new-array v1, v0, [Ljava/lang/String;

    .line 33
    const-string v2, "empty"

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 34
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->snapshot()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "_reserved_"

    if-eqz v3, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 35
    invoke-static {v3}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->check(Ljava/lang/String;)V

    .line 36
    invoke-static {v3}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->span(Ljava/lang/String;)I

    move-result v5

    .line 37
    invoke-static {v1, v5}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->firstAvailable([Ljava/lang/String;I)I

    move-result v5

    .line 38
    if-ltz v5, :cond_1

    .line 41
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    aput-object v4, v1, v5

    goto :goto_1

    .line 42
    :cond_0
    invoke-static {v1, v5, v3}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->write([Ljava/lang/String;ILjava/lang/String;)V

    .line 43
    :goto_1
    goto :goto_0

    .line 38
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Old dashboard will not fit 4x6: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 44
    :cond_2
    const/4 p0, 0x0

    :goto_2
    if-ge p0, v0, :cond_4

    aget-object v3, v1, p0

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    aput-object v2, v1, p0

    :cond_3
    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    .line 45
    :cond_4
    new-instance p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;-><init>([Ljava/lang/String;)V

    return-object p0
.end method

.method private static write([Ljava/lang/String;ILjava/lang/String;)V
    .locals 2

    .line 61
    invoke-static {p2}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->span(Ljava/lang/String;)I

    move-result v0

    .line 62
    aput-object p2, p0, p1

    .line 63
    add-int/lit8 p2, p1, 0x1

    :goto_0
    add-int v1, p1, v0

    if-ge p2, v1, :cond_0

    const-string v1, "covered"

    aput-object v1, p0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 64
    :cond_0
    return-void
.end method


# virtual methods
.method public anchorAt(I)I
    .locals 5

    .line 100
    const/4 v0, -0x1

    if-ltz p1, :cond_5

    const/16 v1, 0x18

    if-lt p1, v1, :cond_0

    goto :goto_2

    .line 101
    :cond_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    aget-object v1, v1, p1

    const-string v2, "covered"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return p1

    .line 102
    :cond_1
    add-int/lit8 v1, p1, -0x1

    :goto_0
    add-int/lit8 v3, p1, -0x3

    if-lt v1, v3, :cond_4

    if-ltz v1, :cond_4

    .line 103
    div-int/lit8 v3, v1, 0x4

    div-int/lit8 v4, p1, 0x4

    if-eq v3, v4, :cond_2

    goto :goto_1

    .line 104
    :cond_2
    iget-object v3, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    aget-object v3, v3, v1

    const-string v4, "empty"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    aget-object v3, v3, v1

    .line 105
    invoke-static {v3}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->span(Ljava/lang/String;)I

    move-result v3

    sub-int v4, p1, v1

    if-le v3, v4, :cond_3

    return v1

    .line 102
    :cond_3
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 107
    :cond_4
    :goto_1
    return v0

    .line 100
    :cond_5
    :goto_2
    return v0
.end method

.method public get(I)Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public isAnchor(I)Z
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    aget-object p1, v0, p1

    const-string v0, "covered"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public move(II)Z
    .locals 7

    .line 141
    const/4 v0, 0x1

    if-ne p1, p2, :cond_0

    return v0

    .line 142
    :cond_0
    const/4 v1, 0x0

    if-ltz p1, :cond_7

    if-ltz p2, :cond_7

    const/16 v2, 0x18

    if-ge p1, v2, :cond_7

    if-ge p2, v2, :cond_7

    .line 143
    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->isAnchor(I)Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {p0, p2}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->isAnchor(I)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 144
    :cond_1
    iget-object v2, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    aget-object v2, v2, p1

    iget-object v3, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    aget-object v3, v3, p2

    .line 145
    const-string v4, "empty"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    return v1

    .line 146
    :cond_2
    iget-object v5, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    invoke-virtual {v5}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    .line 147
    invoke-static {v5, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->clear([Ljava/lang/String;I)V

    .line 148
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    invoke-static {v5, p2}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->clear([Ljava/lang/String;I)V

    .line 149
    :cond_3
    invoke-static {v2}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->span(Ljava/lang/String;)I

    move-result v6

    invoke-static {v5, p2, v6}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->fits([Ljava/lang/String;II)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 150
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    invoke-static {v3}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->span(Ljava/lang/String;)I

    move-result v6

    invoke-static {v5, p1, v6}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->fits([Ljava/lang/String;II)Z

    move-result v6

    if-nez v6, :cond_4

    goto :goto_0

    .line 152
    :cond_4
    invoke-static {v5, p2, v2}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->write([Ljava/lang/String;ILjava/lang/String;)V

    .line 153
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    invoke-static {v5, p1, v3}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->write([Ljava/lang/String;ILjava/lang/String;)V

    .line 154
    :cond_5
    new-instance p1, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-direct {p1, v5}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;-><init>([Ljava/lang/String;)V

    iget-object p1, p1, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    iput-object p1, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    .line 155
    return v0

    .line 151
    :cond_6
    :goto_0
    return v1

    .line 143
    :cond_7
    :goto_1
    return v1
.end method

.method public occupied(Ljava/lang/String;)Z
    .locals 5

    .line 110
    iget-object v0, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 111
    :cond_1
    return v2
.end method

.method public remove(I)Z
    .locals 1

    .line 138
    const-string v0, "empty"

    invoke-virtual {p0, p1, v0}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->replace(ILjava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public replace(ILjava/lang/String;)Z
    .locals 4

    .line 126
    const/4 v0, 0x0

    if-ltz p1, :cond_3

    const/16 v1, 0x18

    if-ge p1, v1, :cond_3

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->isAnchor(I)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 127
    :cond_0
    invoke-static {p2}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->check(Ljava/lang/String;)V

    .line 128
    invoke-direct {p0, p2, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->checkUnique(Ljava/lang/String;I)V

    .line 129
    iget-object v1, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    invoke-virtual {v1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 130
    const-string v2, "empty"

    aget-object v3, v1, p1

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {v1, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->clear([Ljava/lang/String;I)V

    .line 131
    :cond_1
    invoke-static {p2}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->span(Ljava/lang/String;)I

    move-result v2

    invoke-static {v1, p1, v2}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->fits([Ljava/lang/String;II)Z

    move-result v2

    if-nez v2, :cond_2

    return v0

    .line 132
    :cond_2
    invoke-static {v1, p1, p2}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->write([Ljava/lang/String;ILjava/lang/String;)V

    .line 133
    new-instance p1, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-direct {p1, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;-><init>([Ljava/lang/String;)V

    .line 134
    iget-object p1, p1, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    iput-object p1, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    .line 135
    const/4 p1, 0x1

    return p1

    .line 126
    :cond_3
    :goto_0
    return v0
.end method

.method public serialize()Ljava/lang/String;
    .locals 6

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "jmgo-fixed-grid-v2\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 159
    iget-object v1, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 160
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public snapshot()[Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public tiles()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;",
            ">;"
        }
    .end annotation

    .line 114
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 115
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x18

    if-ge v1, v2, :cond_1

    invoke-virtual {p0, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->isAnchor(I)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-direct {v2, v3, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 116
    :cond_1
    return-object v0
.end method

.method public validate()V
    .locals 11

    .line 70
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 71
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x18

    if-ge v2, v3, :cond_9

    .line 72
    iget-object v3, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    aget-object v3, v3, v2

    .line 73
    const-string v4, "covered"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "empty"

    const/4 v7, 0x4

    if-eqz v5, :cond_3

    .line 74
    nop

    .line 75
    const/4 v3, 0x1

    move v5, v3

    :goto_1
    if-ge v5, v7, :cond_1

    sub-int v8, v2, v5

    if-ltz v8, :cond_1

    .line 76
    nop

    .line 77
    div-int/lit8 v9, v8, 0x4

    div-int/lit8 v10, v2, 0x4

    if-ne v9, v10, :cond_0

    iget-object v9, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    aget-object v9, v9, v8

    .line 78
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_0

    iget-object v9, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    aget-object v9, v9, v8

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_0

    iget-object v9, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    aget-object v8, v9, v8

    .line 79
    invoke-static {v8}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->span(Ljava/lang/String;)I

    move-result v8

    if-le v8, v5, :cond_0

    goto :goto_2

    .line 75
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 81
    :cond_1
    move v3, v1

    :goto_2
    if-eqz v3, :cond_2

    goto/16 :goto_5

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Orphan covered cell "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 84
    :cond_3
    invoke-static {v3}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->check(Ljava/lang/String;)V

    .line 85
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_3

    .line 86
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Duplicate "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 87
    :cond_5
    :goto_3
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    .line 88
    invoke-static {v3}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->span(Ljava/lang/String;)I

    move-result v3

    .line 89
    rem-int/lit8 v5, v2, 0x4

    add-int/2addr v5, v3

    if-gt v5, v7, :cond_7

    .line 90
    add-int/lit8 v5, v2, 0x1

    :goto_4
    add-int v6, v2, v3

    if-ge v5, v6, :cond_8

    .line 91
    iget-object v6, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->cells:[Ljava/lang/String;

    aget-object v6, v6, v5

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 90
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 92
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Missing cover "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 89
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Straddled card "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 71
    :cond_8
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 95
    :cond_9
    return-void
.end method
