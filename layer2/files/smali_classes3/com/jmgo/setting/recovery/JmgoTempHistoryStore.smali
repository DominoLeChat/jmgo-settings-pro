.class public final Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "JmgoTempHistoryStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;
    }
.end annotation


# static fields
.field public static final DAY_SECONDS:J = 0x15180L

.field private static final DISK:Ljava/util/concurrent/ExecutorService;

.field public static final HOUR_SECONDS:J = 0xe10L

.field private static final TAG:Ljava/lang/String; = "JmgoHistory7d"

.field private static final UI:Landroid/os/Handler;

.field public static final WEEK_SECONDS:J = 0x93a80L

.field private static singleton:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;


# instance fields
.field private lastPruned:J

.field private lastSubmitted:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 22
    new-instance v0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->DISK:Ljava/util/concurrent/ExecutorService;

    .line 25
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->UI:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 29
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "jmgo_temp_history_7d.db"

    invoke-direct {p0, p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 27
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->lastSubmitted:J

    .line 28
    iput-wide v0, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->lastPruned:J

    .line 29
    return-void
.end method

.method public static declared-synchronized get(Landroid/content/Context;)Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;
    .locals 2

    const-class v0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;

    monitor-enter v0

    .line 31
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->singleton:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;

    if-nez v1, :cond_0

    new-instance v1, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->singleton:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;

    .line 32
    :cond_0
    sget-object p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->singleton:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 30
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static synthetic lambda$readRecent$2(Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;Lorg/json/JSONArray;)V
    .locals 0

    .line 138
    invoke-interface {p0, p1}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;->onHistory(Lorg/json/JSONArray;)V

    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 23
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "jmgo-history-sqlite"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method private static laser(Lorg/json/JSONObject;)Ljava/lang/Double;
    .locals 6

    .line 46
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 47
    :cond_0
    const-string v1, "laser_max"

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->n(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v1

    .line 48
    if-eqz v1, :cond_1

    return-object v1

    .line 49
    :cond_1
    const-string v1, "lasers"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 50
    if-nez p0, :cond_2

    return-object v0

    .line 51
    :cond_2
    nop

    .line 52
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_5

    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isFinite(D)Z

    move-result v4

    if-eqz v4, :cond_4

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    :goto_1
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 53
    :cond_5
    return-object v0
.end method

.method private static n(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;
    .locals 3

    .line 41
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 42
    :cond_0
    const-wide/high16 v1, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p0, p1, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide p0

    .line 43
    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    :cond_1
    return-object v0

    .line 41
    :cond_2
    :goto_0
    return-object v0
.end method

.method private prune(Landroid/database/sqlite/SQLiteDatabase;J)V
    .locals 4

    .line 85
    iget-wide v0, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->lastPruned:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    iget-wide v0, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->lastPruned:J

    sub-long v0, p2, v0

    const-wide/16 v2, 0x384

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    return-void

    .line 86
    :cond_0
    const-wide/32 v0, 0x93a80

    sub-long v0, p2, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const-wide/16 v1, 0xa

    add-long/2addr v1, p2

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "samples"

    const-string v2, "ts < ? OR ts > ?"

    invoke-virtual {p1, v1, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 87
    iput-wide p2, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->lastPruned:J

    .line 88
    return-void
.end method

.method private static selectedRow(J[DZZ)Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 90
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ts"

    invoke-virtual {v0, v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p0, "_gap"

    invoke-virtual {v0, p0, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 91
    const/4 p0, 0x0

    aget-wide v1, p2, p0

    invoke-static {v1, v2}, Ljava/lang/Double;->isFinite(D)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "dmd"

    aget-wide v1, p2, p0

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 92
    :cond_0
    const/4 p0, 0x1

    aget-wide v1, p2, p0

    invoke-static {v1, v2}, Ljava/lang/Double;->isFinite(D)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    aget-wide v1, p2, p0

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;

    move-result-object p0

    const-string p1, "l"

    invoke-virtual {v0, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 93
    :cond_1
    const/4 p0, 0x2

    aget-wide v1, p2, p0

    invoke-static {v1, v2}, Ljava/lang/Double;->isFinite(D)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "temp"

    aget-wide v1, p2, p0

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 94
    :cond_2
    const/4 p0, 0x3

    aget-wide v1, p2, p0

    invoke-static {v1, v2}, Ljava/lang/Double;->isFinite(D)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "fan1"

    aget-wide v1, p2, p0

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 95
    :cond_3
    const/4 p0, 0x4

    aget-wide v1, p2, p0

    invoke-static {v1, v2}, Ljava/lang/Double;->isFinite(D)Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "fan2"

    aget-wide v1, p2, p0

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 96
    :cond_4
    const/4 p0, 0x5

    aget-wide v1, p2, p0

    invoke-static {v1, v2}, Ljava/lang/Double;->isFinite(D)Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "load"

    aget-wide v1, p2, p0

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 97
    :cond_5
    const/4 p0, 0x6

    aget-wide v1, p2, p0

    invoke-static {v1, v2}, Ljava/lang/Double;->isFinite(D)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "fpct"

    aget-wide v1, p2, p0

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 98
    :cond_6
    const-string p0, "thr"

    invoke-virtual {v0, p0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 99
    return-object v0
.end method


# virtual methods
.method synthetic lambda$pruneAsync$4$com-jmgo-setting-recovery-JmgoTempHistoryStore()V
    .locals 5

    .line 142
    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-direct {p0, v0, v1, v2}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->prune(Landroid/database/sqlite/SQLiteDatabase;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "JmgoHistory7d"

    const-string v2, "Prune failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method synthetic lambda$readRecent$3$com-jmgo-setting-recovery-JmgoTempHistoryStore(JLcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;)V
    .locals 25

    .line 106
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 108
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    .line 109
    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 110
    move-object/from16 v4, p0

    :try_start_1
    invoke-direct {v4, v0, v2, v3}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->prune(Landroid/database/sqlite/SQLiteDatabase;J)V

    .line 111
    sub-long v5, v2, p1

    .line 114
    const-wide/16 v7, 0xc7

    add-long v7, p1, v7

    const-wide/16 v9, 0xc8

    div-long/2addr v7, v9

    const-wide/16 v9, 0x1

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    .line 115
    nop

    .line 116
    nop

    .line 117
    const/4 v9, 0x7

    new-array v10, v9, [D

    .line 118
    const-string v11, "SELECT ts,dmd,laser,cpu_temp,fan1,fan2,load,fpct,thr FROM samples WHERE ts>=? AND ts<=? ORDER BY ts ASC"

    .line 119
    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v12

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v12, v2}, [Ljava/lang/String;

    move-result-object v2

    .line 118
    invoke-virtual {v0, v11, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-wide/16 v11, 0x0

    const/4 v0, 0x0

    const-wide/high16 v13, -0x8000000000000000L

    move v15, v0

    move/from16 v16, v15

    move-object v3, v10

    move-wide v9, v11

    move-wide/from16 v17, v9

    .line 120
    :goto_0
    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v19

    if-eqz v19, :cond_9

    .line 121
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    .line 122
    cmp-long v21, v17, v11

    const/16 v22, 0x1

    if-lez v21, :cond_1

    cmp-long v21, v19, v17

    if-lez v21, :cond_0

    sub-long v17, v19, v17

    const-wide/16 v23, 0x10

    cmp-long v17, v17, v23

    if-lez v17, :cond_1

    :cond_0
    move/from16 v17, v22

    goto :goto_1

    .line 123
    :cond_1
    move/from16 v17, v0

    :goto_1
    nop

    .line 124
    sub-long v23, v19, v5

    div-long v23, v23, v7

    .line 125
    cmp-long v18, v23, v13

    if-eqz v18, :cond_3

    .line 126
    cmp-long v13, v9, v11

    if-lez v13, :cond_2

    move/from16 v13, v16

    invoke-static {v9, v10, v3, v15, v13}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->selectedRow(J[DZZ)Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v1, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 127
    :cond_2
    move/from16 v16, v0

    move-wide/from16 v13, v23

    goto :goto_2

    .line 125
    :cond_3
    move/from16 v9, v16

    .line 129
    :goto_2
    nop

    .line 130
    if-nez v16, :cond_5

    if-eqz v17, :cond_4

    goto :goto_3

    :cond_4
    move/from16 v16, v0

    goto :goto_4

    :cond_5
    :goto_3
    move/from16 v16, v22

    .line 131
    :goto_4
    move v9, v0

    :goto_5
    const/4 v10, 0x7

    if-ge v9, v10, :cond_7

    add-int/lit8 v15, v9, 0x1

    invoke-interface {v2, v15}, Landroid/database/Cursor;->isNull(I)Z

    move-result v17

    if-eqz v17, :cond_6

    const-wide/high16 v17, 0x7ff8000000000000L    # Double.NaN

    goto :goto_6

    :cond_6
    invoke-interface {v2, v15}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v17

    :goto_6
    aput-wide v17, v3, v9

    move v9, v15

    goto :goto_5

    .line 132
    :cond_7
    const/16 v9, 0x8

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    if-eqz v9, :cond_8

    move/from16 v15, v22

    goto :goto_7

    :cond_8
    move v15, v0

    .line 133
    :goto_7
    move-wide/from16 v9, v19

    move-wide/from16 v17, v9

    goto :goto_0

    .line 134
    :cond_9
    move/from16 v0, v16

    cmp-long v5, v9, v11

    if-lez v5, :cond_a

    invoke-static {v9, v10, v3, v15, v0}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->selectedRow(J[DZZ)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 135
    :cond_a
    if-eqz v2, :cond_b

    :try_start_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 136
    :cond_b
    goto :goto_a

    .line 118
    :catchall_0
    move-exception v0

    move-object v3, v0

    if-eqz v2, :cond_c

    :try_start_4
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_8

    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_5
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_8
    throw v3
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 136
    :catch_0
    move-exception v0

    goto :goto_9

    :catch_1
    move-exception v0

    move-object/from16 v4, p0

    :goto_9
    const-string v2, "JmgoHistory7d"

    const-string v3, "Persistent history read failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 137
    :goto_a
    nop

    .line 138
    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->UI:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda1;

    move-object/from16 v3, p3

    invoke-direct {v2, v3, v1}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;Lorg/json/JSONArray;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 139
    return-void
.end method

.method synthetic lambda$record$1$com-jmgo-setting-recovery-JmgoTempHistoryStore(Landroid/content/ContentValues;)V
    .locals 5

    .line 78
    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 79
    const-string v1, "samples"

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 80
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-direct {p0, v0, v1, v2}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->prune(Landroid/database/sqlite/SQLiteDatabase;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 81
    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "JmgoHistory7d"

    const-string v1, "Persistent sample write failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 82
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 35
    const-string v0, "CREATE TABLE samples (ts INTEGER PRIMARY KEY, dmd REAL, laser REAL, cpu_temp REAL, fan1 REAL, fan2 REAL, load REAL, fpct REAL, thr INTEGER NOT NULL)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 36
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    .line 38
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "No upgrade path without explicit data migration"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public pruneAsync()V
    .locals 2

    .line 142
    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->DISK:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 143
    return-void
.end method

.method public readRecent(JLcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;)V
    .locals 2

    .line 104
    const-wide/32 v0, 0x93a80

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    const-wide/16 v0, 0xe10

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    .line 105
    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->DISK:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda2;-><init>(Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;JLcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 140
    return-void
.end method

.method public declared-synchronized record(Lorg/json/JSONObject;)V
    .locals 9

    monitor-enter p0

    .line 57
    if-eqz p1, :cond_d

    :try_start_0
    const-string v0, "error"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 58
    :cond_0
    const-string v0, "ts"

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 59
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    div-long/2addr v5, v7

    .line 60
    cmp-long v0, v3, v1

    if-lez v0, :cond_c

    iget-wide v7, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->lastSubmitted:J

    cmp-long v0, v3, v7

    if-lez v0, :cond_c

    const-wide/32 v7, 0x93a80

    sub-long v7, v5, v7

    cmp-long v0, v3, v7

    if-ltz v0, :cond_c

    const-wide/16 v7, 0xa

    add-long/2addr v5, v7

    cmp-long v0, v3, v5

    if-lez v0, :cond_1

    goto/16 :goto_1

    .line 62
    :cond_1
    iget-wide v5, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->lastSubmitted:J

    cmp-long v0, v5, v1

    if-lez v0, :cond_2

    iget-wide v0, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->lastSubmitted:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long v0, v3, v0

    const-wide/16 v5, 0x5

    cmp-long v0, v0, v5

    if-gez v0, :cond_2

    monitor-exit p0

    return-void

    .line 63
    :cond_2
    :try_start_1
    const-string v0, "thermal"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 64
    if-nez v0, :cond_3

    monitor-exit p0

    return-void

    .line 65
    :cond_3
    :try_start_2
    new-instance v1, Landroid/content/ContentValues;

    const/16 v2, 0x9

    invoke-direct {v1, v2}, Landroid/content/ContentValues;-><init>(I)V

    .line 66
    const-string v2, "ts"

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v1, v2, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 67
    const-string v2, "dmd"

    invoke-static {v0, v2}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->n(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v2

    if-eqz v2, :cond_4

    const-string v5, "dmd"

    invoke-virtual {v1, v5, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 68
    :cond_4
    invoke-static {v0}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->laser(Lorg/json/JSONObject;)Ljava/lang/Double;

    move-result-object v0

    if-eqz v0, :cond_5

    const-string v2, "laser"

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 69
    :cond_5
    const-string v0, "temp"

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->n(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    if-eqz v0, :cond_6

    const-string v2, "cpu_temp"

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 70
    :cond_6
    const-string v0, "fan1"

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->n(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    if-eqz v0, :cond_7

    const-string v2, "fan1"

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 71
    :cond_7
    const-string v0, "fan2"

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->n(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    if-eqz v0, :cond_8

    const-string v2, "fan2"

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 72
    :cond_8
    const-string v0, "cpu_usage"

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->n(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    if-eqz v0, :cond_9

    const-string v2, "load"

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 73
    :cond_9
    const-string v0, "cpu_freq_pct"

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->n(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    if-eqz v0, :cond_a

    const-string v2, "fpct"

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 74
    :cond_a
    const-string v0, "thr"

    const-string v2, "throttled"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b

    const/4 p1, 0x1

    goto :goto_0

    :cond_b
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 75
    iput-wide v3, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->lastSubmitted:J

    .line 76
    sget-object p1, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->DISK:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, v1}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda3;-><init>(Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;Landroid/content/ContentValues;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 83
    monitor-exit p0

    return-void

    .line 60
    :cond_c
    :goto_1
    monitor-exit p0

    return-void

    .line 56
    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1

    .line 57
    :cond_d
    :goto_2
    monitor-exit p0

    return-void
.end method
