.class public Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;
.super Ljava/lang/Object;
.source "JmGOServiceManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "@JmGOSystemServiceManager@"

.field private static initCompleted:Z

.field private static instance:Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mIJmGODlpManagerService:Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

.field private mIJmGOPrivateStorageService:Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

.field private mIJmGOSystemService:Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;

.field private mIJmGOTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

.field private mIJmGOTvInputSrcService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

.field private mIJmGOTvSettingService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

.field private mIJmGOUserEventManager:Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->instance:Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    .line 34
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->initCompleted:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const-string v0, "jmgomiddle-01"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 39
    .local v0, "iBinder":Landroid/os/IBinder;
    if-eqz v0, :cond_0

    .line 40
    invoke-direct {p0, v0}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->initService(Landroid/os/IBinder;)V

    .line 41
    const/4 v1, 0x1

    sput-boolean v1, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->initCompleted:Z

    .line 53
    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    .line 24
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public static final getCurrentApplicationContext()Landroid/content/Context;
    .locals 5

    .line 58
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 59
    .local v1, "clz":Ljava/lang/Class;
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 60
    .local v2, "currentApplication":Ljava/lang/reflect/Method;
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 61
    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/Application;

    .line 62
    .local v3, "app":Landroid/app/Application;
    invoke-virtual {v3}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 64
    .end local v1    # "clz":Ljava/lang/Class;
    .end local v2    # "currentApplication":Ljava/lang/reflect/Method;
    .end local v3    # "app":Landroid/app/Application;
    :catch_0
    move-exception v1

    .line 65
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getCurrentApplication: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "@JmGOSystemServiceManager@"

    invoke-static {v3, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    .end local v1    # "e":Ljava/lang/Exception;
    return-object v0
.end method

.method public static getInstance()Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;
    .locals 2

    .line 130
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getInstance(Landroid/content/Context;Z)Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;Z)Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "reset"    # Z

    .line 101
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 102
    sput-object v0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->instance:Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    .line 103
    const/4 v1, 0x0

    sput-boolean v1, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->initCompleted:Z

    .line 106
    :cond_0
    const-class v1, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    monitor-enter v1

    .line 107
    const/4 v2, 0x0

    .line 108
    .local v2, "appContext":Landroid/content/Context;
    :try_start_0
    sget-object v3, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->instance:Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    if-nez v3, :cond_1

    .line 109
    new-instance v3, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    invoke-direct {v3, p0}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;-><init>(Landroid/content/Context;)V

    sput-object v3, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->instance:Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    .line 110
    sget-boolean v3, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->initCompleted:Z

    if-nez v3, :cond_1

    .line 111
    sput-object v0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->instance:Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    .line 112
    const-string v0, "@JmGOSystemServiceManager@"

    const-string v3, "instance is null, next retry!"

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    move-object v2, p0

    .line 114
    if-nez v2, :cond_1

    .line 115
    invoke-static {}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getCurrentApplicationContext()Landroid/content/Context;

    move-result-object v0

    move-object v2, v0

    .line 119
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 120
    sget-object v0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->instance:Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    if-nez v0, :cond_2

    .line 121
    if-eqz v2, :cond_2

    .line 123
    invoke-static {v2}, Lcom/jmgo/vendor/middleware/HippoMain;->startHippoService(Landroid/content/Context;)V

    .line 126
    :cond_2
    sget-object v0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->instance:Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    return-object v0

    .line 119
    .end local v2    # "appContext":Landroid/content/Context;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private initService(Landroid/os/IBinder;)V
    .locals 4
    .param p1, "iBinder"    # Landroid/os/IBinder;

    .line 71
    invoke-static {p1}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOSystemService:Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;

    .line 72
    const-string v1, "@JmGOSystemServiceManager@"

    if-eqz v0, :cond_0

    .line 73
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getFactoryService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    .line 74
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getTvSettingService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    .line 75
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getTvInputSrcService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    .line 76
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getDlpManagerService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    .line 77
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getPrivateStorageService()Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    .line 79
    :try_start_0
    new-instance v0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager$1;

    invoke-direct {v0, p0, p1}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager$1;-><init>(Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;Landroid/os/IBinder;)V

    const/4 v2, 0x0

    invoke-interface {p1, v0, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 88
    :catch_0
    move-exception v0

    .line 89
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "linkToDeath exception!!!:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    goto :goto_1

    .line 93
    :cond_0
    const-string v0, "mIJmGOSystemService: is null!"

    invoke-static {v1, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    :goto_1
    return-void
.end method


# virtual methods
.method public getDlpManagerService()Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;
    .locals 3

    .line 189
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGODlpManagerService:Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    if-nez v0, :cond_0

    .line 191
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOSystemService:Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;->getDlpManagerService()Landroid/os/IBinder;

    move-result-object v0

    .line 192
    .local v0, "ib":Landroid/os/IBinder;
    invoke-static {v0}, Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGODlpManagerService:Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 196
    .end local v0    # "ib":Landroid/os/IBinder;
    goto :goto_0

    .line 194
    :catch_0
    move-exception v0

    .line 195
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "@JmGOSystemServiceManager@"

    const-string v2, "getTvInputSrcService(): NULL."

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGODlpManagerService:Lcom/jmgo/vendor/middleware/dlp/IJmGODlpManagerService;

    return-object v0
.end method

.method public getFactoryService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;
    .locals 3

    .line 157
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    if-nez v0, :cond_0

    .line 159
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOSystemService:Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;->getTvFactoryService()Landroid/os/IBinder;

    move-result-object v0

    .line 160
    .local v0, "ib":Landroid/os/IBinder;
    invoke-static {v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 164
    .end local v0    # "ib":Landroid/os/IBinder;
    goto :goto_0

    .line 162
    :catch_0
    move-exception v0

    .line 163
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "@JmGOSystemServiceManager@"

    const-string v2, "getFactoryService(): NULL."

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    return-object v0
.end method

.method public getPrivateStorageService()Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;
    .locals 3

    .line 205
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOPrivateStorageService:Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    if-nez v0, :cond_0

    .line 207
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOSystemService:Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;->getPrivateStorageService()Landroid/os/IBinder;

    move-result-object v0

    .line 208
    .local v0, "ib":Landroid/os/IBinder;
    invoke-static {v0}, Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOPrivateStorageService:Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 212
    .end local v0    # "ib":Landroid/os/IBinder;
    goto :goto_0

    .line 210
    :catch_0
    move-exception v0

    .line 211
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "@JmGOSystemServiceManager@"

    const-string v2, "getPrivateStorageService(): NULL."

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOPrivateStorageService:Lcom/jmgo/vendor/middleware/storage/IJmGOPrivateStorageService;

    return-object v0
.end method

.method public getService(Ljava/lang/String;)Landroid/os/IBinder;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 134
    invoke-static {p1}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method public getTvInputSrcService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    .locals 3

    .line 173
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOTvInputSrcService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    if-nez v0, :cond_0

    .line 175
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOSystemService:Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;->getTvInputSrcService()Landroid/os/IBinder;

    move-result-object v0

    .line 176
    .local v0, "ib":Landroid/os/IBinder;
    invoke-static {v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOTvInputSrcService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 180
    .end local v0    # "ib":Landroid/os/IBinder;
    goto :goto_0

    .line 178
    :catch_0
    move-exception v0

    .line 179
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "@JmGOSystemServiceManager@"

    const-string v2, "getTvInputSrcService(): NULL."

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOTvInputSrcService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvInputSrcService;

    return-object v0
.end method

.method public getTvSettingService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    .locals 3

    .line 141
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOTvSettingService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    if-nez v0, :cond_0

    .line 143
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOSystemService:Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;->getTvSettingService()Landroid/os/IBinder;

    move-result-object v0

    .line 144
    .local v0, "ib":Landroid/os/IBinder;
    invoke-static {v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOTvSettingService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 148
    .end local v0    # "ib":Landroid/os/IBinder;
    goto :goto_0

    .line 146
    :catch_0
    move-exception v0

    .line 147
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "@JmGOSystemServiceManager@"

    const-string v2, "getTvSettingService(): NULL."

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOTvSettingService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingService;

    return-object v0
.end method

.method public getUserEventManagerService()Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;
    .locals 3

    .line 223
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOUserEventManager:Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;

    if-nez v0, :cond_0

    .line 225
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOSystemService:Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;

    invoke-interface {v0}, Lcom/jmgo/vendor/middleware/service/IJmGOSystemService;->getUserEventManagerService()Landroid/os/IBinder;

    move-result-object v0

    .line 226
    .local v0, "ib":Landroid/os/IBinder;
    invoke-static {v0}, Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOUserEventManager:Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 230
    .end local v0    # "ib":Landroid/os/IBinder;
    goto :goto_0

    .line 228
    :catch_0
    move-exception v0

    .line 229
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "@JmGOSystemServiceManager@"

    const-string v2, "getTvInputSrcService(): NULL."

    invoke-static {v1, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 232
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->mIJmGOUserEventManager:Lcom/jmgo/vendor/middleware/event/IJmGOUserEventManager;

    return-object v0
.end method
