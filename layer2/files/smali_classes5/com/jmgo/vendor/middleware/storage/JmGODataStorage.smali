.class public Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;
.super Ljava/lang/Object;
.source "JmGODataStorage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/storage/JmGODataStorage$MOUNT_FS_TYPE;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = true

.field public static final STORAGE_TYPE_EEPROM:I = 0x1

.field public static final STORAGE_TYPE_ENV:I = 0x0

.field public static final STORAGE_TYPE_FILE:I = 0x2

.field private static final TAG:Ljava/lang/String; = "JmGODataStorage"

.field private static volatile mJmGODataStorage:Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mService:Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;


# direct methods
.method protected constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mContext:Landroid/content/Context;

    .line 31
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 20
    sget-object v0, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mJmGODataStorage:Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;

    if-nez v0, :cond_1

    .line 21
    const-class v0, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;

    monitor-enter v0

    .line 22
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mJmGODataStorage:Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;

    if-nez v1, :cond_0

    .line 23
    new-instance v1, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mJmGODataStorage:Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;

    .line 25
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 27
    :cond_1
    :goto_0
    sget-object v0, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mJmGODataStorage:Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;

    return-object v0
.end method

.method private getRemoteService()Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;
    .locals 3

    .line 34
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mService:Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    if-nez v0, :cond_1

    .line 35
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mContext:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getInstance(Landroid/content/Context;Z)Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    move-result-object v0

    .line 36
    .local v0, "manager":Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;
    if-eqz v0, :cond_0

    .line 37
    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getPrivateStorageService()Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mService:Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    goto :goto_0

    .line 40
    :cond_0
    const-string v1, "JmGODataStorage"

    const-string v2, "getRemoteService ERROR"

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    .end local v0    # "manager":Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mService:Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    return-object v0
.end method


# virtual methods
.method public declared-synchronized isFsSupport(Lcom/jmgo/vendor/middleware/storage/JmGODataStorage$MOUNT_FS_TYPE;)Z
    .locals 5
    .param p1, "fsType"    # Lcom/jmgo/vendor/middleware/storage/JmGODataStorage$MOUNT_FS_TYPE;

    monitor-enter p0

    .line 155
    const/4 v0, 0x0

    .line 157
    .local v0, "ret":Z
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->getRemoteService()Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    move-result-object v1

    invoke-virtual {p1}, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage$MOUNT_FS_TYPE;->ordinal()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;->isFsSupport(I)Z

    move-result v1

    move v0, v1

    .line 158
    const-string v1, "JmGODataStorage"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isFsSupport fsType="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ret="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 163
    goto :goto_0

    .line 154
    .end local v0    # "ret":Z
    .end local p0    # "this":Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;
    .end local p1    # "fsType":Lcom/jmgo/vendor/middleware/storage/JmGODataStorage$MOUNT_FS_TYPE;
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 159
    .restart local v0    # "ret":Z
    .restart local p1    # "fsType":Lcom/jmgo/vendor/middleware/storage/JmGODataStorage$MOUNT_FS_TYPE;
    :catch_0
    move-exception v1

    .line 160
    .local v1, "e":Ljava/lang/Exception;
    :try_start_1
    const-string v2, "JmGODataStorage"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isFsSupport exception "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mService:Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    .line 162
    sput-object v2, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mJmGODataStorage:Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 164
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    monitor-exit p0

    return v0

    .line 154
    .end local v0    # "ret":Z
    .end local p1    # "fsType":Lcom/jmgo/vendor/middleware/storage/JmGODataStorage$MOUNT_FS_TYPE;
    :goto_1
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized isMounted(Ljava/lang/String;)Z
    .locals 5
    .param p1, "target"    # Ljava/lang/String;

    monitor-enter p0

    .line 137
    const/4 v0, 0x0

    .line 139
    .local v0, "ret":Z
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->getRemoteService()Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;->isMounted(Ljava/lang/String;)Z

    move-result v1

    move v0, v1

    .line 140
    const-string v1, "JmGODataStorage"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isMounted target="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ret="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 145
    goto :goto_0

    .line 136
    .end local v0    # "ret":Z
    .end local p0    # "this":Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;
    .end local p1    # "target":Ljava/lang/String;
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 141
    .restart local v0    # "ret":Z
    .restart local p1    # "target":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 142
    .local v1, "e":Ljava/lang/Exception;
    :try_start_1
    const-string v2, "JmGODataStorage"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isMounted exception "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mService:Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    .line 144
    sput-object v2, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mJmGODataStorage:Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 146
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    monitor-exit p0

    return v0

    .line 136
    .end local v0    # "ret":Z
    .end local p1    # "target":Ljava/lang/String;
    :goto_1
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized mountFs(Lcom/jmgo/vendor/middleware/storage/JmGODataStorage$MOUNT_FS_TYPE;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5
    .param p1, "fsType"    # Lcom/jmgo/vendor/middleware/storage/JmGODataStorage$MOUNT_FS_TYPE;
    .param p2, "source"    # Ljava/lang/String;
    .param p3, "target"    # Ljava/lang/String;
    .param p4, "paramList"    # Ljava/lang/String;

    monitor-enter p0

    .line 99
    const/4 v0, 0x0

    .line 101
    .local v0, "ret":Z
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->getRemoteService()Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    move-result-object v1

    invoke-virtual {p1}, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage$MOUNT_FS_TYPE;->ordinal()I

    move-result v2

    invoke-interface {v1, v2, p2, p3, p4}, Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;->mountFs(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    move v0, v1

    .line 102
    const-string v1, "JmGODataStorage"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mountFs fsType="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " source="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " target="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " paramList="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ret="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    goto :goto_0

    .line 98
    .end local v0    # "ret":Z
    .end local p0    # "this":Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;
    .end local p1    # "fsType":Lcom/jmgo/vendor/middleware/storage/JmGODataStorage$MOUNT_FS_TYPE;
    .end local p2    # "source":Ljava/lang/String;
    .end local p3    # "target":Ljava/lang/String;
    .end local p4    # "paramList":Ljava/lang/String;
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 104
    .restart local v0    # "ret":Z
    .restart local p1    # "fsType":Lcom/jmgo/vendor/middleware/storage/JmGODataStorage$MOUNT_FS_TYPE;
    .restart local p2    # "source":Ljava/lang/String;
    .restart local p3    # "target":Ljava/lang/String;
    .restart local p4    # "paramList":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 105
    .local v1, "e":Ljava/lang/Exception;
    :try_start_1
    const-string v2, "JmGODataStorage"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mountFs exception "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mService:Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    .line 107
    sput-object v2, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mJmGODataStorage:Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 109
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    monitor-exit p0

    return v0

    .line 98
    .end local v0    # "ret":Z
    .end local p1    # "fsType":Lcom/jmgo/vendor/middleware/storage/JmGODataStorage$MOUNT_FS_TYPE;
    .end local p2    # "source":Ljava/lang/String;
    .end local p3    # "target":Ljava/lang/String;
    .end local p4    # "paramList":Ljava/lang/String;
    :goto_1
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized readDataStorage(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 5
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "defaultValue"    # Ljava/lang/String;
    .param p3, "storageType"    # I

    monitor-enter p0

    .line 65
    move-object v0, p2

    .line 68
    .local v0, "ret":Ljava/lang/String;
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->getRemoteService()Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 69
    sget v1, Lcom/jmgo/vendor/middleware/utils/Log;->DEBUG:I

    const/16 v2, 0x12

    if-lt v1, v2, :cond_0

    .line 70
    const-string v1, "JmGODataStorage"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "readDataStorage:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    .end local p0    # "this":Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;
    :cond_0
    goto :goto_0

    .line 64
    .end local v0    # "ret":Ljava/lang/String;
    .end local p1    # "key":Ljava/lang/String;
    .end local p2    # "defaultValue":Ljava/lang/String;
    .end local p3    # "storageType":I
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 73
    .restart local v0    # "ret":Ljava/lang/String;
    .restart local p1    # "key":Ljava/lang/String;
    .restart local p2    # "defaultValue":Ljava/lang/String;
    .restart local p3    # "storageType":I
    :catch_0
    move-exception v1

    .line 74
    .local v1, "e":Ljava/lang/Exception;
    :try_start_1
    const-string v2, "JmGODataStorage"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "readDataStorage exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mService:Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    .line 76
    sput-object v2, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mJmGODataStorage:Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 79
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    monitor-exit p0

    return-object v0

    .line 64
    .end local v0    # "ret":Ljava/lang/String;
    .end local p1    # "key":Ljava/lang/String;
    .end local p2    # "defaultValue":Ljava/lang/String;
    .end local p3    # "storageType":I
    :goto_1
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized unmountFs(Ljava/lang/String;)Z
    .locals 5
    .param p1, "target"    # Ljava/lang/String;

    monitor-enter p0

    .line 119
    const/4 v0, 0x0

    .line 121
    .local v0, "ret":Z
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->getRemoteService()Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;->unmountFs(Ljava/lang/String;)Z

    move-result v1

    move v0, v1

    .line 122
    const-string v1, "JmGODataStorage"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unmountFs target="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ret="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    goto :goto_0

    .line 118
    .end local v0    # "ret":Z
    .end local p0    # "this":Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;
    .end local p1    # "target":Ljava/lang/String;
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 123
    .restart local v0    # "ret":Z
    .restart local p1    # "target":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 124
    .local v1, "e":Ljava/lang/Exception;
    :try_start_1
    const-string v2, "JmGODataStorage"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "unmountFs exception "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mService:Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    .line 126
    sput-object v2, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mJmGODataStorage:Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 128
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    monitor-exit p0

    return v0

    .line 118
    .end local v0    # "ret":Z
    .end local p1    # "target":Ljava/lang/String;
    :goto_1
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized writeDataStorage(Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 5
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .param p3, "storageType"    # I

    monitor-enter p0

    .line 47
    const/4 v0, 0x0

    .line 50
    .local v0, "ret":Z
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->getRemoteService()Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;->set(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    move v0, v1

    .line 51
    sget v1, Lcom/jmgo/vendor/middleware/utils/Log;->DEBUG:I

    const/16 v2, 0x12

    if-lt v1, v2, :cond_0

    .line 52
    const-string v1, "JmGODataStorage"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "writeDataStorage:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ret = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    .end local p0    # "this":Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;
    :cond_0
    goto :goto_0

    .line 46
    .end local v0    # "ret":Z
    .end local p1    # "key":Ljava/lang/String;
    .end local p2    # "value":Ljava/lang/String;
    .end local p3    # "storageType":I
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 55
    .restart local v0    # "ret":Z
    .restart local p1    # "key":Ljava/lang/String;
    .restart local p2    # "value":Ljava/lang/String;
    .restart local p3    # "storageType":I
    :catch_0
    move-exception v1

    .line 56
    .local v1, "e":Ljava/lang/Exception;
    :try_start_1
    const-string v2, "JmGODataStorage"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "writeDataStorage exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mService:Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    .line 58
    sput-object v2, Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;->mJmGODataStorage:Lcom/jmgo/vendor/middleware/storage/JmGODataStorage;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 61
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    monitor-exit p0

    return v0

    .line 46
    .end local v0    # "ret":Z
    .end local p1    # "key":Ljava/lang/String;
    .end local p2    # "value":Ljava/lang/String;
    .end local p3    # "storageType":I
    :goto_1
    monitor-exit p0

    throw p1
.end method
