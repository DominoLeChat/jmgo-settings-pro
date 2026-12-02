.class public Lcom/jmgo/vendor/middleware/HippoManager;
.super Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;
.source "HippoManager.java"


# static fields
.field private static mInstance:Lcom/jmgo/vendor/middleware/HippoManager;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 10
    invoke-direct {p0, p1}, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;-><init>(Landroid/content/Context;)V

    .line 11
    return-void
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/HippoManager;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    const-class v0, Lcom/jmgo/vendor/middleware/HippoManager;

    monitor-enter v0

    .line 14
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/HippoManager;->mInstance:Lcom/jmgo/vendor/middleware/HippoManager;

    if-nez v1, :cond_0

    .line 15
    new-instance v1, Lcom/jmgo/vendor/middleware/HippoManager;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/HippoManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jmgo/vendor/middleware/HippoManager;->mInstance:Lcom/jmgo/vendor/middleware/HippoManager;

    .line 17
    :cond_0
    sget-object v1, Lcom/jmgo/vendor/middleware/HippoManager;->mInstance:Lcom/jmgo/vendor/middleware/HippoManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 13
    .end local p0    # "context":Landroid/content/Context;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
