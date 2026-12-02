.class public final Lcom/jmgo/setting/recovery/PickerBackCloseGate;
.super Ljava/lang/Object;
.source "PickerBackCloseGate.java"


# static fields
.field private static final GUARD_MS:J = 0x28aL


# instance fields
.field private closedAt:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/PickerBackCloseGate;->closedAt:J

    return-void
.end method


# virtual methods
.method public declared-synchronized noteClosed(J)V
    .locals 2

    monitor-enter p0

    .line 11
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    :try_start_0
    iput-wide p1, p0, Lcom/jmgo/setting/recovery/PickerBackCloseGate;->closedAt:J

    goto :goto_0

    .line 10
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 12
    :cond_0
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized recent(J)Z
    .locals 4

    monitor-enter p0

    .line 14
    :try_start_0
    iget-wide v0, p0, Lcom/jmgo/setting/recovery/PickerBackCloseGate;->closedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    iget-wide v0, p0, Lcom/jmgo/setting/recovery/PickerBackCloseGate;->closedAt:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    iget-wide v0, p0, Lcom/jmgo/setting/recovery/PickerBackCloseGate;->closedAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x28a

    cmp-long p1, p1, v0

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    monitor-exit p0

    return p1

    .line 14
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
