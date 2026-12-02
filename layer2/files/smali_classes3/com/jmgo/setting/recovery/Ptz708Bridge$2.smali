.class Lcom/jmgo/setting/recovery/Ptz708Bridge$2;
.super Ljava/lang/Object;
.source "Ptz708Bridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/Ptz708Bridge;->onKeyEvent(Landroid/content/Context;Landroid/view/KeyEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$sm:Ljava/lang/String;

.field final synthetic val$sv:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 254
    iput-object p1, p0, Lcom/jmgo/setting/recovery/Ptz708Bridge$2;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/Ptz708Bridge$2;->val$sv:Ljava/lang/String;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/Ptz708Bridge$2;->val$sm:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 255
    const-class v0, Lcom/jmgo/setting/recovery/Ptz708Bridge;

    monitor-enter v0

    .line 256
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->access$100()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->access$200()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 257
    :cond_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/Ptz708Bridge$2;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/Ptz708Bridge$2;->val$sv:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/SerialLightController;->dispatchRepeat(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/jmgo/setting/recovery/Ptz708Bridge$2;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/Ptz708Bridge$2;->val$sm:Ljava/lang/String;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/Ptz708Bridge$2;->val$sv:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->access$300(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    :cond_1
    invoke-static {}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->access$400()Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/Ptz708Bridge$2;->val$sv:Ljava/lang/String;

    invoke-static {v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatInterval(Ljava/lang/String;)J

    move-result-wide v2

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 259
    monitor-exit v0

    .line 260
    return-void

    .line 256
    :cond_2
    :goto_0
    monitor-exit v0

    return-void

    .line 259
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
