.class public Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;
.super Ljava/lang/Object;
.source "JmGODlpManager.java"


# static fields
.field public static final MIDDLE_SERVICE_START:Ljava/lang/String; = "com.jmgo.middleservice.start"

.field private static final TAG:Ljava/lang/String; = "JmGODlpManager"

.field private static mInstance:Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mInstance:Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mContext:Landroid/content/Context;

    .line 31
    invoke-static {p1}, Lcom/jmgo/vendor/middleware/RetryManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/RetryManager;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    .line 32
    return-void
.end method

.method public static getInstance()Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;
    .locals 1

    .line 42
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;

    monitor-enter v0

    .line 35
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mInstance:Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;

    if-nez v1, :cond_0

    .line 36
    new-instance v1, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mInstance:Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;

    .line 38
    :cond_0
    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mInstance:Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 34
    .end local p0    # "context":Landroid/content/Context;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public addClient(Landroid/os/IBinder;)Z
    .locals 3
    .param p1, "client"    # Landroid/os/IBinder;

    .line 129
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->addClient(Ljava/lang/String;Landroid/os/IBinder;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 130
    :catch_0
    move-exception v0

    .line 131
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addClient(client:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGODlpManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/vendor/middleware/RetryManager;->retryAddClient(Landroid/os/IBinder;)Z

    move-result v0

    return v0
.end method

.method public get(I)I
    .locals 4
    .param p1, "key"    # I

    .line 66
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->get(I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 67
    :catch_0
    move-exception v0

    .line 68
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGODlpManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v0, v3, v1, v2}, Lcom/jmgo/vendor/middleware/RetryManager;->retryGet(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getArray(I)[I
    .locals 4
    .param p1, "key"    # I

    .line 111
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->getArray(I)[I

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 112
    :catch_0
    move-exception v0

    .line 113
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getArray("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGODlpManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0xb

    invoke-virtual {v0, v3, v1, v2}, Lcom/jmgo/vendor/middleware/RetryManager;->retryGet(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method public getByte(I[B)[B
    .locals 3
    .param p1, "key"    # I
    .param p2, "value"    # [B

    .line 93
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->getByte(I[B)[B

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 94
    :catch_0
    move-exception v0

    .line 95
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setByte(0) exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGODlpManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    const/16 v1, 0xf

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2, p2}, Lcom/jmgo/vendor/middleware/RetryManager;->retryGet(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public getProjectConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "defaultValue"    # Ljava/lang/String;
    .param p3, "type"    # Ljava/lang/String;

    .line 165
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->getProjectConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 166
    :catch_0
    move-exception v0

    .line 167
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "readDataStorage(key:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", defaultValue:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", type:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGODlpManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    const/16 v1, 0xe

    invoke-virtual {v0, v1, p1, p2}, Lcom/jmgo/vendor/middleware/RetryManager;->retryGet(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getString(I)Ljava/lang/String;
    .locals 4
    .param p1, "key"    # I

    .line 84
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 85
    :catch_0
    move-exception v0

    .line 86
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getString("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGODlpManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, ""

    const/16 v3, 0xc

    invoke-virtual {v0, v3, v1, v2}, Lcom/jmgo/vendor/middleware/RetryManager;->retryGet(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public isRunning()Z
    .locals 3

    .line 120
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v0

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->isRunning()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 121
    :catch_0
    move-exception v0

    .line 122
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isRunning() exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGODlpManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public readDataStorage(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 3
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "defaultValue"    # Ljava/lang/String;
    .param p3, "storageType"    # I

    .line 156
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->readDataStorage(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 157
    :catch_0
    move-exception v0

    .line 158
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "readDataStorage(key:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", defaultValue:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", type:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGODlpManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    const/16 v1, 0xd

    invoke-virtual {v0, v1, p1, p2}, Lcom/jmgo/vendor/middleware/RetryManager;->retryGet(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public registerEventListener(ILandroid/os/Handler;)V
    .locals 1
    .param p1, "type"    # I
    .param p2, "handler"    # Landroid/os/Handler;

    .line 48
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->getInstance()Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->registerHandler(ILandroid/os/Handler;)V

    .line 49
    return-void
.end method

.method public removeClient(Landroid/os/IBinder;)Z
    .locals 3
    .param p1, "client"    # Landroid/os/IBinder;

    .line 138
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->removeClient(Ljava/lang/String;Landroid/os/IBinder;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 139
    :catch_0
    move-exception v0

    .line 140
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeClient(client:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGODlpManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/vendor/middleware/RetryManager;->retryRemoveClient(Landroid/os/IBinder;)Z

    move-result v0

    return v0
.end method

.method public set(II)I
    .locals 4
    .param p1, "key"    # I
    .param p2, "value"    # I

    .line 57
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->set(II)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 58
    :catch_0
    move-exception v0

    .line 59
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "set("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGODlpManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Lcom/jmgo/vendor/middleware/RetryManager;->retrySet(ILjava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public setArray(I[I)I
    .locals 3
    .param p1, "key"    # I
    .param p2, "values"    # [I

    .line 102
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->setArray(I[I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 103
    :catch_0
    move-exception v0

    .line 104
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setArray("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGODlpManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    const/4 v1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2, p2}, Lcom/jmgo/vendor/middleware/RetryManager;->retrySet(ILjava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public setString(ILjava/lang/String;)I
    .locals 3
    .param p1, "key"    # I
    .param p2, "value"    # Ljava/lang/String;

    .line 75
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->setString(ILjava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 76
    :catch_0
    move-exception v0

    .line 77
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setString("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGODlpManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    const/4 v1, 0x2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2, p2}, Lcom/jmgo/vendor/middleware/RetryManager;->retrySet(ILjava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public unregisterEventListener(ILandroid/os/Handler;)V
    .locals 1
    .param p1, "type"    # I
    .param p2, "handler"    # Landroid/os/Handler;

    .line 52
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->getInstance()Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/jmgo/vendor/middleware/projector/listener/JmGOEventListener;->unregisterHandler(ILandroid/os/Handler;)V

    .line 53
    return-void
.end method

.method public writeDataStorage(Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 3
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .param p3, "storageType"    # I

    .line 147
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/RetryManager;->getRemoteService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;->writeDataStorage(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 148
    :catch_0
    move-exception v0

    .line 149
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "writeDataStorage(key:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", value:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", type:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGODlpManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGODlpManager;->mRetryManager:Lcom/jmgo/vendor/middleware/RetryManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1, p2}, Lcom/jmgo/vendor/middleware/RetryManager;->retrySet(ILjava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
