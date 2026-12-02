.class Lcom/jmgo/setting/recovery/FineVolumeBridge$3;
.super Ljava/lang/Object;
.source "FineVolumeBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/FineVolumeBridge;->beginHold(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$code:I

.field final synthetic val$token:I


# direct methods
.method constructor <init>(II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 384
    iput p1, p0, Lcom/jmgo/setting/recovery/FineVolumeBridge$3;->val$code:I

    iput p2, p0, Lcom/jmgo/setting/recovery/FineVolumeBridge$3;->val$token:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 386
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$100()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 387
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$200()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$700()I

    move-result v1

    iget v2, p0, Lcom/jmgo/setting/recovery/FineVolumeBridge$3;->val$code:I

    if-ne v1, v2, :cond_9

    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$800()I

    move-result v1

    iget v2, p0, Lcom/jmgo/setting/recovery/FineVolumeBridge$3;->val$code:I

    if-ne v1, v2, :cond_9

    iget v1, p0, Lcom/jmgo/setting/recovery/FineVolumeBridge$3;->val$token:I

    .line 388
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$900()I

    move-result v2

    if-eq v1, v2, :cond_0

    goto/16 :goto_3

    .line 389
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 390
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$1000()J

    move-result-wide v3

    sub-long v3, v1, v3

    const-wide/16 v5, 0x1f40

    cmp-long v3, v3, v5

    if-gez v3, :cond_8

    .line 391
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$1100()I

    move-result v3

    const/16 v4, 0x6e

    if-lt v3, v4, :cond_1

    goto/16 :goto_2

    .line 395
    :cond_1
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$1300()Landroid/media/AudioManager;

    move-result-object v3

    invoke-static {v3}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$1400(Landroid/media/AudioManager;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_7

    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$500()Landroid/media/audiofx/DynamicsProcessing;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 396
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$500()Landroid/media/audiofx/DynamicsProcessing;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing;->getEnabled()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$500()Landroid/media/audiofx/DynamicsProcessing;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/audiofx/DynamicsProcessing;->hasControl()Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    .line 400
    :cond_2
    iget v3, p0, Lcom/jmgo/setting/recovery/FineVolumeBridge$3;->val$code:I

    const/16 v5, 0x18

    if-ne v3, v5, :cond_3

    .line 401
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$400()I

    move-result v3

    invoke-static {v3}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->plus(I)I

    move-result v3

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$400()I

    move-result v3

    invoke-static {v3}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->minus(I)I

    move-result v3

    .line 402
    :goto_0
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$400()I

    move-result v5

    if-ne v3, v5, :cond_4

    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$1200()V

    monitor-exit v0

    return-void

    .line 403
    :cond_4
    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$1602(J)J

    .line 404
    invoke-static {v3}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$1700(I)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-static {v4}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$1500(Z)V

    monitor-exit v0

    return-void

    .line 405
    :cond_5
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$1800()V

    .line 406
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$1108()I

    .line 407
    const-string v1, "JMGO_FINE_VOLUME"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HOLD_STEP repeat="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$1100()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " virtual="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 408
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$400()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 407
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$1900()Ljava/lang/Runnable;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$2000()Landroid/os/Handler;

    move-result-object v1

    const-wide/16 v2, 0x49

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 410
    :cond_6
    monitor-exit v0

    .line 411
    return-void

    .line 397
    :cond_7
    :goto_1
    const-string v1, "JMGO_FINE_VOLUME"

    const-string v2, "HOLD_ROUTE_OR_DSP_LOST"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    invoke-static {v4}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$1500(Z)V

    monitor-exit v0

    return-void

    .line 392
    :cond_8
    :goto_2
    const-string v1, "JMGO_FINE_VOLUME"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HOLD_CAP_STOP count="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$1100()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->access$1200()V

    monitor-exit v0

    return-void

    .line 388
    :cond_9
    :goto_3
    monitor-exit v0

    return-void

    .line 410
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
