.class public final Lcom/jmgo/setting/recovery/PickerKeyGate;
.super Ljava/lang/Object;
.source "PickerKeyGate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;
    }
.end annotation


# static fields
.field public static final ACCEPT:I = 0x0

.field public static final DUPLICATE_IGNORED:I = 0x3

.field private static final MAX_AGE_MS:J = 0xfaL

.field private static final MAX_STAMPS:I = 0x10

.field public static final REPEAT_IGNORED:I = 0x2

.field public static final UP_OR_OTHER:I = 0x1


# instance fields
.field private final seen:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/PickerKeyGate;->seen:Ljava/util/ArrayDeque;

    return-void
.end method


# virtual methods
.method public declared-synchronized check(IIIJJIIJ)I
    .locals 14

    move-object v1, p0

    monitor-enter p0

    .line 33
    if-eqz p1, :cond_0

    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 34
    :cond_0
    if-lez p3, :cond_1

    monitor-exit p0

    const/4 v0, 0x2

    return v0

    .line 36
    :cond_1
    const-wide/16 v2, 0x0

    cmp-long v0, p4, v2

    const/4 v12, 0x0

    if-lez v0, :cond_8

    cmp-long v0, p6, v2

    if-gtz v0, :cond_2

    goto/16 :goto_3

    .line 37
    :cond_2
    :goto_0
    :try_start_0
    iget-object v0, v1, Lcom/jmgo/setting/recovery/PickerKeyGate;->seen:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, v1, Lcom/jmgo/setting/recovery/PickerKeyGate;->seen:Ljava/util/ArrayDeque;

    .line 38
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;

    iget-wide v2, v0, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;->seenAt:J

    cmp-long v0, p10, v2

    if-ltz v0, :cond_3

    iget-object v0, v1, Lcom/jmgo/setting/recovery/PickerKeyGate;->seen:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;

    iget-wide v2, v0, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;->seenAt:J

    sub-long v2, p10, v2

    const-wide/16 v4, 0xfa

    cmp-long v0, v2, v4

    if-lez v0, :cond_4

    .line 39
    :cond_3
    iget-object v0, v1, Lcom/jmgo/setting/recovery/PickerKeyGate;->seen:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    .line 40
    :cond_4
    iget-object v0, v1, Lcom/jmgo/setting/recovery/PickerKeyGate;->seen:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;

    .line 41
    move/from16 v5, p2

    move/from16 v6, p8

    move/from16 v7, p9

    move-wide/from16 v8, p4

    move-wide/from16 v10, p6

    invoke-virtual/range {v4 .. v11}, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;->same(IIIJJ)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_5

    .line 42
    monitor-exit p0

    const/4 v0, 0x3

    return v0

    .line 43
    :cond_5
    goto :goto_1

    .line 44
    :cond_6
    :try_start_1
    iget-object v0, v1, Lcom/jmgo/setting/recovery/PickerKeyGate;->seen:Ljava/util/ArrayDeque;

    new-instance v13, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;

    move-object v2, v13

    move/from16 v3, p2

    move/from16 v4, p8

    move/from16 v5, p9

    move-wide/from16 v6, p4

    move-wide/from16 v8, p6

    move-wide/from16 v10, p10

    invoke-direct/range {v2 .. v11}, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;-><init>(IIIJJJ)V

    invoke-virtual {v0, v13}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 45
    :goto_2
    iget-object v0, v1, Lcom/jmgo/setting/recovery/PickerKeyGate;->seen:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/16 v2, 0x10

    if-le v0, v2, :cond_7

    iget-object v0, v1, Lcom/jmgo/setting/recovery/PickerKeyGate;->seen:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 46
    :cond_7
    monitor-exit p0

    return v12

    .line 32
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 36
    :cond_8
    :goto_3
    monitor-exit p0

    return v12
.end method
