.class public Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;
.super Lcom/jmgo/vendor/middleware/dlp/IEventListener$Stub;
.source "JmGOEventListener.java"


# static fields
.field private static final DEBUG:Z = true

.field private static final TAG:Ljava/lang/String;

.field public static final TYPE_EVENT:I = 0x2

.field private static mInstance:Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;

.field private static final mLock:Ljava/lang/Object;


# instance fields
.field private mHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    const-class v0, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->TAG:Ljava/lang/String;

    .line 13
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->mLock:Ljava/lang/Object;

    .line 14
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->mInstance:Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/dlp/IEventListener$Stub;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;
    .locals 2

    .line 19
    const-class v0, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;

    monitor-enter v0

    .line 20
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->mInstance:Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;

    if-nez v1, :cond_0

    .line 21
    new-instance v1, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;

    invoke-direct {v1}, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;-><init>()V

    sput-object v1, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->mInstance:Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;

    .line 23
    :cond_0
    sget-object v1, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->mInstance:Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;

    monitor-exit v0

    return-object v1

    .line 24
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method public onEvent(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 45
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 46
    :try_start_0
    iget-object v1, p0, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->mHandler:Landroid/os/Handler;

    if-eqz v1, :cond_0

    .line 47
    invoke-virtual {v1, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 50
    :cond_0
    sget-object v1, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->TAG:Ljava/lang/String;

    const-string v2, "----onEvent--mHandler=null---"

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    :goto_0
    monitor-exit v0

    .line 53
    return-void

    .line 52
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public registerHandler(ILandroid/os/Handler;)V
    .locals 3
    .param p1, "type"    # I
    .param p2, "handler"    # Landroid/os/Handler;

    .line 28
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "----registerHandler-----"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "--handler--"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 30
    :try_start_0
    iput-object p2, p0, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->mHandler:Landroid/os/Handler;

    .line 31
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->getInstance()Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->addClient(Landroid/os/IBinder;)Z

    .line 32
    monitor-exit v0

    .line 33
    return-void

    .line 32
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public unregisterHandler(ILandroid/os/Handler;)V
    .locals 2
    .param p1, "type"    # I
    .param p2, "handler"    # Landroid/os/Handler;

    .line 36
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->TAG:Ljava/lang/String;

    const-string v1, "----unregisterHandler-----"

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 38
    const/4 v1, 0x0

    :try_start_0
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->mHandler:Landroid/os/Handler;

    .line 39
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->getInstance()Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->removeClient(Landroid/os/IBinder;)Z

    .line 40
    monitor-exit v0

    .line 41
    return-void

    .line 40
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
