.class Lcom/jmgo/setting/recovery/RemoteKeyBridge$1;
.super Ljava/lang/Object;
.source "RemoteKeyBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/RemoteKeyBridge;->beginAutoRepeat(Landroid/content/Context;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$key:I

.field final synthetic val$val:Ljava/lang/String;


# direct methods
.method constructor <init>(ILandroid/content/Context;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 410
    iput p1, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$1;->val$key:I

    iput-object p2, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$1;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$1;->val$val:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 412
    const-class v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;

    monitor-enter v0

    .line 413
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->access$000()I

    move-result v1

    iget v2, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$1;->val$key:I

    if-ne v1, v2, :cond_1

    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->access$100()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 414
    :cond_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$1;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$1;->val$val:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatStep(Landroid/content/Context;Ljava/lang/String;)V

    .line 415
    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->access$200()Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$1;->val$val:Ljava/lang/String;

    invoke-static {v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatInterval(Ljava/lang/String;)J

    move-result-wide v2

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 416
    monitor-exit v0

    .line 417
    return-void

    .line 413
    :cond_1
    :goto_0
    monitor-exit v0

    return-void

    .line 416
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
