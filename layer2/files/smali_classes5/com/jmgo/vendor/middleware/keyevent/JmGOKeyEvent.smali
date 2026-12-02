.class public Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;
.super Lcom/jmgo/vendor/middleware/keyevent/IKeyEventListener$Stub;
.source "JmGOKeyEvent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent$KeyEventListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "JmGOKeyEvent"

.field private static mContext:Landroid/content/Context;

.field static mInstance:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;


# instance fields
.field private mKeyEventListener:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent$KeyEventListener;

.field private mService:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;->mInstance:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 16
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/keyevent/IKeyEventListener$Stub;-><init>()V

    .line 12
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;->mKeyEventListener:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent$KeyEventListener;

    .line 14
    iput-object v0, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;->mService:Lcom/jmgo/vendor/middleware/keyevent/IJmGOKeyEventManager;

    .line 17
    sput-object p1, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;->mContext:Landroid/content/Context;

    .line 18
    return-void
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    const-class v0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;

    monitor-enter v0

    .line 25
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;->mInstance:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;

    if-nez v1, :cond_0

    .line 26
    new-instance v1, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;->mInstance:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;

    .line 28
    :cond_0
    sget-object v1, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;->mInstance:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 24
    .end local p0    # "context":Landroid/content/Context;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public onKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "event.getKeyCode() = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JmGOKeyEvent"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;->mKeyEventListener:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent$KeyEventListener;

    if-eqz v0, :cond_0

    .line 44
    invoke-interface {v0, p1}, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent$KeyEventListener;->onKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 46
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public registerKeyEventListener(Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent$KeyEventListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent$KeyEventListener;

    .line 32
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;->mKeyEventListener:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent$KeyEventListener;

    .line 33
    return-void
.end method

.method public unRegisterKeyEventListener()V
    .locals 1

    .line 36
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent;->mKeyEventListener:Lcom/jmgo/vendor/middleware/keyevent/JmGOKeyEvent$KeyEventListener;

    .line 37
    return-void
.end method
