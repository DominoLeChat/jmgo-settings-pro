.class public Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;
.super Ljava/lang/Object;
.source "JmGOKeyEventManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "JmGOKeyEventManager"

.field private static mContext:Landroid/content/Context;

.field static mInstance:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;


# instance fields
.field private mJmGOKeyEvent:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;

.field private mService:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mInstance:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mJmGOKeyEvent:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;

    .line 16
    iput-object v0, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mService:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    .line 19
    sput-object p1, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mContext:Landroid/content/Context;

    .line 20
    invoke-static {p1}, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;->getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mJmGOKeyEvent:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;

    .line 21
    return-void
.end method

.method private addClient(Landroid/os/IBinder;)V
    .locals 2
    .param p1, "client"    # Landroid/os/IBinder;

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addClient "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mService:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " client "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JmGOKeyEventManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mService:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    if-eqz v0, :cond_0

    .line 68
    invoke-interface {v0, p1}, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;->addClient(Landroid/os/IBinder;)V

    goto :goto_0

    .line 70
    :cond_0
    const-string v0, "jmgo middleware service is null!!"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 74
    :goto_0
    goto :goto_1

    .line 72
    :catch_0
    move-exception v0

    .line 73
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 75
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 24
    const-class v0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;

    monitor-enter v0

    .line 25
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mInstance:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;

    if-nez v1, :cond_0

    .line 26
    new-instance v1, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mInstance:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;

    .line 28
    :cond_0
    sget-object v1, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mInstance:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;

    invoke-direct {v1}, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->initService()V

    .line 29
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    sget-object v0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mInstance:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;

    return-object v0

    .line 29
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private initService()V
    .locals 2

    .line 34
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mService:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->isRunning()Z

    move-result v0

    if-nez v0, :cond_1

    .line 35
    :cond_0
    const-string v0, "jmgo_keyevent_service"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 36
    .local v0, "b":Landroid/os/IBinder;
    invoke-static {v0}, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mService:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    .line 38
    .end local v0    # "b":Landroid/os/IBinder;
    :cond_1
    return-void
.end method

.method private isRunning()Z
    .locals 4

    .line 91
    const/4 v0, 0x0

    .line 93
    .local v0, "result":Z
    :try_start_0
    iget-object v1, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mService:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    if-eqz v1, :cond_0

    .line 94
    invoke-interface {v1}, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;->isRunning()Z

    move-result v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 98
    :cond_0
    goto :goto_0

    .line 96
    :catch_0
    move-exception v1

    .line 97
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "JmGOKeyEventManager"

    const-string v3, " service is running false maybe kill "

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    return v0
.end method

.method private removeClient(Landroid/os/IBinder;)V
    .locals 2
    .param p1, "client"    # Landroid/os/IBinder;

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addClient "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mService:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " client "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JmGOKeyEventManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mService:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    if-eqz v0, :cond_0

    .line 81
    invoke-interface {v0, p1}, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;->addClient(Landroid/os/IBinder;)V

    goto :goto_0

    .line 83
    :cond_0
    const-string v0, "jmgo middleware service is null!!"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 87
    :goto_0
    goto :goto_1

    .line 85
    :catch_0
    move-exception v0

    .line 86
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 88
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1
    return-void
.end method


# virtual methods
.method public interceptKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "interceptKeyEvent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mService:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JmGOKeyEventManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mService:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    if-eqz v0, :cond_0

    .line 54
    invoke-interface {v0, p1}, Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;->interceptKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 56
    :cond_0
    const-string v0, "jmgo middleware service is null!!"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 60
    goto :goto_0

    .line 58
    :catch_0
    move-exception v0

    .line 59
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 61
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public registerKeyEventListener(Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent$KeyEventListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent$KeyEventListener;

    .line 41
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mJmGOKeyEvent:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;

    invoke-direct {p0, v0}, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->addClient(Landroid/os/IBinder;)V

    .line 42
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mJmGOKeyEvent:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;

    invoke-virtual {v0, p1}, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;->registerKeyEventListener(Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent$KeyEventListener;)V

    .line 43
    return-void
.end method

.method public unRegisterKeyEventListener()V
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mJmGOKeyEvent:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;

    invoke-direct {p0, v0}, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->removeClient(Landroid/os/IBinder;)V

    .line 47
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEventManager;->mJmGOKeyEvent:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;->unRegisterKeyEventListener()V

    .line 48
    return-void
.end method
