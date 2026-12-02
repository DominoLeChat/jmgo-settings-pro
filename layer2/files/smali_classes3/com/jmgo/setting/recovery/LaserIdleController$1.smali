.class Lcom/jmgo/setting/recovery/LaserIdleController$1;
.super Ljava/lang/Object;
.source "LaserIdleController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/LaserIdleController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 71
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->access$000()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->access$100()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 72
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->access$200()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "JMGO_LASER_IDLE"

    const-string v2, "POLL_FAILED"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 73
    :goto_0
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->access$000()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/jmgo/setting/recovery/LaserIdleController;->access$300()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x2ee0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 74
    :cond_1
    return-void

    .line 71
    :cond_2
    :goto_1
    return-void
.end method
