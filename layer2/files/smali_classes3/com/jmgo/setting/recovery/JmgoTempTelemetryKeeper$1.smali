.class Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper$1;
.super Ljava/lang/Object;
.source "JmgoTempTelemetryKeeper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 27
    const-class v0, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;

    monitor-enter v0

    .line 28
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->access$000()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->access$100()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->access$200()Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    goto :goto_1

    .line 30
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->access$200()Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->access$100()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 31
    instance-of v2, v1, Lorg/json/JSONObject;

    if-eqz v2, :cond_1

    .line 32
    check-cast v1, Lorg/json/JSONObject;

    .line 33
    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->access$300()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->get(Landroid/content/Context;)Lcom/jmgo/setting/recovery/JmgoTempEventStore;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->sample(Lorg/json/JSONObject;)V

    .line 34
    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->access$300()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->get(Landroid/content/Context;)Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->record(Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 36
    :catchall_0
    move-exception v1

    :try_start_2
    const-string v2, "JMGO_M4_History"

    const-string v3, "journal sample skipped"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    nop

    .line 37
    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->access$000()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->access$400()Landroid/os/Handler;

    move-result-object v1

    const-wide/16 v2, 0x1388

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 38
    :cond_2
    monitor-exit v0

    .line 39
    return-void

    .line 28
    :cond_3
    :goto_1
    monitor-exit v0

    return-void

    .line 38
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method
