.class final Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;
.super Ljava/lang/Object;
.source "RegionGuardTcp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/RegionGuardTcp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Key"
.end annotation


# instance fields
.field final dport:I

.field final dst:I

.field final sport:I

.field final src:I


# direct methods
.method constructor <init>(IIII)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->src:I

    iput p2, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->dst:I

    iput p3, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->sport:I

    iput p4, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->dport:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 22
    instance-of v0, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;

    iget v0, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->src:I

    iget v2, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->src:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->dst:I

    iget v2, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->dst:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->sport:I

    iget v2, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->sport:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->dport:I

    iget p1, p1, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->dport:I

    if-ne v0, p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 6

    .line 21
    iget v0, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->src:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->dst:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->sport:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;->dport:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v2, v4, v0

    const/4 v0, 0x3

    aput-object v3, v4, v0

    invoke-static {v4}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
