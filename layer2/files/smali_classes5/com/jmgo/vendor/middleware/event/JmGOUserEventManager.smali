.class public Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;
.super Ljava/lang/Object;
.source "JmGOUserEventManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "JmGOUserEventManager"

.field private static mInstance:Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;


# instance fields
.field private mService:Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 10
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;->mInstance:Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    return-void
.end method

.method public static getInstance()Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;
    .locals 1

    .line 25
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    const-class v0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;

    monitor-enter v0

    .line 18
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;->mInstance:Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;

    if-nez v1, :cond_0

    .line 19
    new-instance v1, Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;->mInstance:Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;

    .line 21
    :cond_0
    sget-object v1, Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;->mInstance:Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 17
    .end local p0    # "context":Landroid/content/Context;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private getRemoteService()Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;
    .locals 3

    .line 29
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;->mService:Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;

    if-nez v0, :cond_1

    .line 30
    invoke-static {}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getInstance()Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    move-result-object v0

    .line 31
    .local v0, "manager":Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;
    if-eqz v0, :cond_0

    .line 32
    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getUserEventManagerService()Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;->mService:Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;

    goto :goto_0

    .line 34
    :cond_0
    const-string v1, "JmGOUserEventManager"

    const-string v2, "getRemoteService ERROR"

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    .end local v0    # "manager":Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;->mService:Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;

    return-object v0
.end method


# virtual methods
.method public send(Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;)Z
    .locals 3
    .param p1, "eventData"    # Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;

    .line 42
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;->getRemoteService()Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;->send(Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 43
    :catch_0
    move-exception v0

    .line 44
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "send "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOUserEventManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventManager;->mService:Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;

    .line 46
    const/4 v1, 0x0

    return v1
.end method
