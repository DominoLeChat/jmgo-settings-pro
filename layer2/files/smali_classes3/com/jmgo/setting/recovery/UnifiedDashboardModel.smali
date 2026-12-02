.class public final Lcom/jmgo/setting/recovery/UnifiedDashboardModel;
.super Ljava/lang/Object;
.source "UnifiedDashboardModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/UnifiedDashboardModel$Placed;
    }
.end annotation


# static fields
.field public static final COLUMNS:I = 0x4

.field public static final DEFAULT_TOP:[Ljava/lang/String;

.field public static final HISTORY:Ljava/lang/String; = "history"


# instance fields
.field private final items:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 18
    const-string v6, "stock:2"

    const-string v7, "stock:6"

    const-string v0, "stock:4"

    const-string v1, "stock:7"

    const-string v2, "stock:3"

    const-string v3, "stock:8"

    const-string v4, "stock:1"

    const-string v5, "stock:5"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->DEFAULT_TOP:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    .line 37
    if-eqz p1, :cond_3

    .line 38
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 39
    invoke-static {v0}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->check(Ljava/lang/String;)V

    .line 40
    const-string v1, "empty"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 41
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Duplicate dashboard entity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 42
    :cond_1
    :goto_1
    iget-object v1, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 43
    goto :goto_0

    .line 44
    :cond_2
    return-void

    .line 37
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "null items"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static check(Ljava/lang/String;)V
    .locals 3

    .line 93
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 94
    const-string v0, "empty"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "history"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 95
    :cond_0
    const-string v0, "stock:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x6

    if-eqz v0, :cond_1

    .line 97
    :try_start_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 98
    nop

    .line 99
    const/4 v2, 0x1

    if-lt v0, v2, :cond_1

    const/16 v2, 0x8

    if-gt v0, v2, :cond_1

    return-void

    .line 98
    :catch_0
    move-exception v0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown stock entity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 101
    :cond_1
    const-string v0, "metric:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 103
    const/4 v0, 0x7

    :try_start_1
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 104
    nop

    .line 105
    if-ltz v0, :cond_2

    if-ge v0, v1, :cond_2

    return-void

    .line 104
    :catch_1
    move-exception v0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown metric: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 107
    :cond_2
    const-string v0, "quick:[A-Z_]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 108
    const-string v0, "oem:[A-Za-z0-9_.]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 109
    const-string v0, "app:[A-Za-z_][A-Za-z0-9_.]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 110
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown dashboard entity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 109
    :cond_4
    :goto_0
    return-void

    .line 94
    :cond_5
    :goto_1
    return-void

    .line 93
    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Null/empty entity"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static defaults()Lcom/jmgo/setting/recovery/UnifiedDashboardModel;
    .locals 5

    .line 79
    const/4 v0, 0x6

    new-array v1, v0, [Ljava/lang/String;

    .line 80
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "metric:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 81
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->DEFAULT_TOP:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->fromLegacy([Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/UnifiedDashboardModel;

    move-result-object v0

    return-object v0
.end method

.method public static fromLegacy([Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/UnifiedDashboardModel;
    .locals 10

    .line 46
    if-eqz p0, :cond_c

    if-eqz p1, :cond_c

    array-length v0, p0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_c

    array-length v0, p1

    const/4 v1, 0x6

    if-ne v0, v1, :cond_c

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 49
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 50
    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const-string v5, "empty"

    if-ge v4, v2, :cond_2

    aget-object v6, p0, v4

    .line 51
    if-nez v6, :cond_0

    move-object v6, v5

    .line 52
    :cond_0
    invoke-static {v6}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->check(Ljava/lang/String;)V

    .line 55
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    invoke-interface {v1, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    goto :goto_1

    .line 56
    :cond_1
    move-object v5, v6

    :goto_1
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 50
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 58
    :cond_2
    const-string p0, "history"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 59
    array-length p0, p1

    move v2, v3

    :goto_2
    if-ge v2, p0, :cond_b

    aget-object v4, p1, v2

    .line 60
    if-eqz v4, :cond_4

    const-string v6, "metric:"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 61
    invoke-static {v4}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->check(Ljava/lang/String;)V

    .line 62
    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    .line 63
    :cond_3
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    .line 64
    :cond_4
    if-eqz v4, :cond_8

    const-string v6, "pair:"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 65
    const/4 v6, 0x5

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, "\\|"

    const/4 v8, -0x1

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    .line 66
    array-length v7, v6

    const/4 v8, 0x2

    if-ne v7, v8, :cond_7

    .line 67
    array-length v4, v6

    move v7, v3

    :goto_3
    if-ge v7, v4, :cond_6

    aget-object v8, v6, v7

    .line 68
    invoke-static {v8}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->check(Ljava/lang/String;)V

    .line 69
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    invoke-interface {v1, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    move-object v8, v5

    .line 70
    :cond_5
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 67
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 72
    :cond_6
    goto :goto_5

    .line 66
    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid pair "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 72
    :cond_8
    if-eqz v4, :cond_a

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    goto :goto_4

    .line 74
    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Legacy unsupported: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 73
    :cond_a
    :goto_4
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 59
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_2

    .line 76
    :cond_b
    new-instance p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;-><init>(Ljava/util/List;)V

    return-object p0

    .line 47
    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Legacy schema must have 8 + 6"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static span(Ljava/lang/String;)I
    .locals 1

    .line 88
    const-string v0, "history"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x4

    return p0

    .line 89
    :cond_0
    if-eqz p0, :cond_1

    const-string v0, "metric:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x2

    return p0

    .line 90
    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private unique(Ljava/lang/String;I)V
    .locals 2

    .line 113
    const-string v0, "empty"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 114
    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 115
    if-eq v0, p2, :cond_2

    iget-object v1, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 116
    :cond_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Duplicate dashboard entity: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 114
    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 117
    :cond_3
    return-void
.end method


# virtual methods
.method public contains(Ljava/lang/String;)Z
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public get(I)Ljava/lang/String;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public indexOf(Ljava/lang/String;)I
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public insert(ILjava/lang/String;)V
    .locals 1

    .line 119
    invoke-static {p2}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->check(Ljava/lang/String;)V

    const/4 v0, -0x1

    invoke-direct {p0, p2, v0}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->unique(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, p2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 120
    return-void
.end method

.method public layout()Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/jmgo/setting/recovery/UnifiedDashboardModel$Placed;",
            ">;"
        }
    .end annotation

    .line 132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 133
    nop

    .line 134
    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    move v8, v3

    :goto_0
    iget-object v4, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v8, v4, :cond_2

    .line 135
    iget-object v4, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->span(Ljava/lang/String;)I

    move-result v9

    .line 136
    add-int v4, v2, v9

    const/4 v10, 0x4

    if-le v4, v10, :cond_0

    add-int/lit8 v3, v3, 0x1

    move v11, v1

    goto :goto_1

    :cond_0
    move v11, v2

    :goto_1
    move v12, v3

    .line 137
    new-instance v13, Lcom/jmgo/setting/recovery/UnifiedDashboardModel$Placed;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    move-object v2, v13

    move v4, v8

    move v5, v12

    move v6, v11

    move v7, v9

    invoke-direct/range {v2 .. v7}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel$Placed;-><init>(Ljava/lang/String;IIII)V

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 138
    add-int/2addr v11, v9

    .line 139
    if-ne v11, v10, :cond_1

    add-int/lit8 v12, v12, 0x1

    move v2, v1

    goto :goto_2

    :cond_1
    move v2, v11

    :goto_2
    move v3, v12

    .line 134
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 141
    :cond_2
    return-object v0
.end method

.method public move(II)V
    .locals 1

    .line 126
    if-ne p1, p2, :cond_0

    return-void

    .line 127
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 128
    iget-object v0, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, p2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 129
    return-void
.end method

.method public occupied()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 149
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 150
    iget-object v1, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "empty"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 151
    :cond_1
    return-object v0
.end method

.method public remove(I)Ljava/lang/String;
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public replace(ILjava/lang/String;)V
    .locals 1

    .line 122
    invoke-static {p2}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->check(Ljava/lang/String;)V

    invoke-direct {p0, p2, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->unique(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, p2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 123
    return-void
.end method

.method public rowCount()I
    .locals 3

    .line 144
    nop

    .line 145
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->layout()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jmgo/setting/recovery/UnifiedDashboardModel$Placed;

    iget v2, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardModel$Placed;->row:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_0

    .line 146
    :cond_0
    return v1
.end method

.method public size()I
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public snapshot()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->items:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public spanAt(I)I
    .locals 0

    .line 86
    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->get(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->span(Ljava/lang/String;)I

    move-result p1

    return p1
.end method
