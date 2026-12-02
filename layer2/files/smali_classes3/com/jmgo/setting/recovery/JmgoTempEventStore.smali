.class public final Lcom/jmgo/setting/recovery/JmgoTempEventStore;
.super Ljava/lang/Object;
.source "JmgoTempEventStore.java"


# static fields
.field private static instance:Lcom/jmgo/setting/recovery/JmgoTempEventStore;


# instance fields
.field private final active:[Z

.field private initialized:Z

.field private lastTs:J

.field private final prefs:Landroid/content/SharedPreferences;

.field private final prefsContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    const/4 v0, 0x4

    new-array v0, v0, [Z

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->active:[Z

    .line 21
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->initialized:Z

    .line 23
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->prefsContext:Landroid/content/Context;

    .line 24
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->prefsContext:Landroid/content/Context;

    const-string v1, "jmgo_diag_m4"

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->prefs:Landroid/content/SharedPreferences;

    .line 25
    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method private declared-synchronized append(JLjava/lang/String;Ljava/lang/String;)V
    .locals 4

    monitor-enter p0

    .line 69
    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->events()Lorg/json/JSONArray;

    move-result-object v0

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    :try_start_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "ts"

    invoke-virtual {v2, v3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "key"

    invoke-virtual {v2, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "message"

    invoke-virtual {v2, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 72
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x63

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 73
    nop

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge p1, p2, :cond_1

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {v1, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 74
    :cond_1
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 75
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "events"

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 76
    :catch_0
    move-exception p1

    :goto_1
    nop

    .line 77
    monitor-exit p0

    return-void

    .line 68
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private check(ILjava/lang/String;ZJLjava/lang/String;)V
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->active:[Z

    aget-boolean v0, v0, p1

    if-ne v0, p3, :cond_0

    return-void

    .line 62
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->active:[Z

    aput-boolean p3, v0, p1

    .line 64
    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->initialized:Z

    if-eqz p1, :cond_4

    invoke-virtual {p0, p2}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->enabled(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    .line 65
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p3, :cond_2

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s259:Ljava/lang/String;

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s260:Ljava/lang/String;

    :goto_0
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p4, p5, p2, p1}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->append(JLjava/lang/String;Ljava/lang/String;)V

    .line 66
    if-eqz p3, :cond_3

    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->prefsContext:Landroid/content/Context;

    invoke-static {p1, p2, p6}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    :cond_3
    return-void

    .line 64
    :cond_4
    :goto_1
    return-void
.end method

.method public static declared-synchronized get(Landroid/content/Context;)Lcom/jmgo/setting/recovery/JmgoTempEventStore;
    .locals 2

    const-class v0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;

    monitor-enter v0

    .line 14
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->instance:Lcom/jmgo/setting/recovery/JmgoTempEventStore;

    if-nez v1, :cond_0

    new-instance v1, Lcom/jmgo/setting/recovery/JmgoTempEventStore;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->instance:Lcom/jmgo/setting/recovery/JmgoTempEventStore;

    .line 15
    :cond_0
    sget-object p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->instance:Lcom/jmgo/setting/recovery/JmgoTempEventStore;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 13
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method


# virtual methods
.method public enabled(Ljava/lang/String;Z)V
    .locals 3

    .line 27
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enabled_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public enabled(Ljava/lang/String;)Z
    .locals 3

    .line 26
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enabled_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public declared-synchronized events()Lorg/json/JSONArray;
    .locals 10

    monitor-enter p0

    .line 31
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "events"

    const-string v2, "[]"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 32
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 33
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    .line 34
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x64

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 35
    nop

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 36
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 37
    :cond_0
    const-string v6, "ts"

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 38
    const-wide/32 v8, 0x93a80

    sub-long v8, v2, v8

    cmp-long v8, v6, v8

    if-ltz v8, :cond_1

    const-wide/16 v8, 0xa

    add-long/2addr v8, v2

    cmp-long v6, v6, v8

    if-gtz v6, :cond_1

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 35
    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 40
    :cond_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-eq v2, v1, :cond_3

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "events"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 41
    :cond_3
    monitor-exit p0

    return-object v0

    .line 30
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 42
    :catch_0
    move-exception v0

    :try_start_1
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 30
    :goto_2
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public readable(I)Ljava/lang/String;
    .locals 10

    .line 79
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->events()Lorg/json/JSONArray;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 80
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "dd.MM HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 81
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    sub-int/2addr v4, p1

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    if-lt v3, v4, :cond_1

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_0

    goto :goto_1

    .line 82
    :cond_0
    new-instance v5, Ljava/util/Date;

    const-string v6, "ts"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    mul-long/2addr v6, v8

    invoke-direct {v5, v6, v7}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "   "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "message"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->eventText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 81
    :goto_1
    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    .line 84
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_2

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s261:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_2
    return-object p1
.end method

.method public declared-synchronized sample(Lorg/json/JSONObject;)V
    .locals 23

    move-object/from16 v8, p0

    move-object/from16 v0, p1

    monitor-enter p0

    .line 45
    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    .line 46
    :cond_0
    :try_start_0
    const-string v1, "ts"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    iget-wide v4, v8, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->lastTs:J

    cmp-long v1, v9, v4

    if-lez v1, :cond_9

    cmp-long v1, v9, v2

    if-gtz v1, :cond_1

    goto/16 :goto_6

    :cond_1
    iput-wide v9, v8, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->lastTs:J

    .line 47
    const-string v1, "thermal"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "limits"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 48
    if-eqz v1, :cond_8

    const-string v3, "fresh"

    const/4 v11, 0x1

    invoke-virtual {v1, v3, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_2

    goto/16 :goto_5

    .line 49
    :cond_2
    const-string v3, "laser_max"

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v1, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    if-nez v2, :cond_3

    move-wide v12, v4

    goto :goto_0

    :cond_3
    const-string v3, "laser_derate"

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    .line 50
    :goto_0
    const-string v3, "dmd"

    invoke-virtual {v1, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    if-nez v2, :cond_4

    move-wide/from16 v16, v4

    goto :goto_1

    :cond_4
    const-string v1, "dmd_shutdown"

    invoke-virtual {v2, v1, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    move-wide/from16 v16, v1

    .line 51
    :goto_1
    const-string v1, "temp"

    invoke-virtual {v0, v1, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v18

    .line 52
    const-string v1, "trip_passive0"

    const-wide v2, 0x405ec00000000000L    # 123.0

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v20

    .line 54
    const-string v3, "laser"

    invoke-static {v6, v7}, Ljava/lang/Double;->isFinite(D)Z

    move-result v1

    const/16 v22, 0x0

    if-eqz v1, :cond_5

    invoke-static {v12, v13}, Ljava/lang/Double;->isFinite(D)Z

    move-result v1

    if-eqz v1, :cond_5

    sub-double v1, v12, v6

    const-wide/high16 v4, 0x3ff8000000000000L    # 1.5

    cmpg-double v1, v1, v4

    if-gtz v1, :cond_5

    move v4, v11

    goto :goto_2

    :cond_5
    move/from16 v4, v22

    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s262:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s263:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u00b0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v2, 0x0

    move-object/from16 v1, p0

    move-wide v5, v9

    invoke-direct/range {v1 .. v7}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->check(ILjava/lang/String;ZJLjava/lang/String;)V

    .line 55
    const-string v3, "dmd"

    invoke-static {v14, v15}, Ljava/lang/Double;->isFinite(D)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->isFinite(D)Z

    move-result v1

    if-eqz v1, :cond_6

    sub-double v1, v16, v14

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    cmpg-double v1, v1, v4

    if-gtz v1, :cond_6

    move v4, v11

    goto :goto_3

    :cond_6
    move/from16 v4, v22

    :goto_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DMD "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v14, v15}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s263:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u00b0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v2, 0x1

    move-object/from16 v1, p0

    move-wide v5, v9

    invoke-direct/range {v1 .. v7}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->check(ILjava/lang/String;ZJLjava/lang/String;)V

    .line 56
    const-string v3, "cpu"

    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->isFinite(D)Z

    move-result v1

    if-eqz v1, :cond_7

    const-wide/high16 v1, 0x4024000000000000L    # 10.0

    sub-double v1, v20, v1

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    cmpl-double v1, v18, v1

    if-ltz v1, :cond_7

    move v4, v11

    goto :goto_4

    :cond_7
    move/from16 v4, v22

    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CPU "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u00b0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v2, 0x2

    move-object/from16 v1, p0

    move-wide v5, v9

    invoke-direct/range {v1 .. v7}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->check(ILjava/lang/String;ZJLjava/lang/String;)V

    .line 57
    const-string v3, "throttle"

    const-string v1, "throttled"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s264:Ljava/lang/String;

    const/4 v2, 0x3

    move-object/from16 v1, p0

    move-wide v5, v9

    invoke-direct/range {v1 .. v7}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->check(ILjava/lang/String;ZJLjava/lang/String;)V

    .line 58
    iput-boolean v11, v8, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->initialized:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    monitor-exit p0

    return-void

    .line 48
    :cond_8
    :goto_5
    monitor-exit p0

    return-void

    .line 46
    :cond_9
    :goto_6
    monitor-exit p0

    return-void

    .line 44
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public test()V
    .locals 4

    .line 86
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    const-string v2, "test"

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s265:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->append(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
