.class Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;
.super Ljava/lang/Object;
.source "AirMouseSystemApiLauncher.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher;->launch(Landroid/content/Context;Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$cb:Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;

.field final synthetic val$command:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/content/Context;Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 39
    iput-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;->val$command:Ljava/lang/String;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;->val$app:Landroid/content/Context;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;->val$cb:Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onServiceConnected$0(Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;Z)V
    .locals 0

    .line 55
    invoke-interface {p0, p1}, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;->completed(Z)V

    return-void
.end method

.method static synthetic lambda$onServiceDisconnected$2(Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;)V
    .locals 1

    .line 59
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;->completed(Z)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onServiceConnected$1$com-jmgo-setting-recovery-AirMouseSystemApiLauncher$1(Landroid/os/IBinder;Ljava/lang/String;Landroid/content/Context;Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;)V
    .locals 3

    .line 42
    nop

    .line 44
    :try_start_0
    const-string v0, "com.jmgo.systemapi.ISettings$Stub"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 45
    const-string v1, "asInterface"

    const-class v2, Landroid/os/IBinder;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 46
    if-eqz p1, :cond_0

    .line 48
    const-string v0, "com.jmgo.systemapi.ISettings"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 49
    const-string v1, "execCommand"

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 50
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    nop

    .line 52
    const/4 p1, 0x1

    goto :goto_0

    .line 46
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "OEM ISettings missing"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    :catchall_0
    move-exception p1

    const-string p2, "JMGO_V83_NATIVE_BOOT"

    const-string v0, "OEM_NATIVE_LAUNCH_FAILED"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 53
    :goto_0
    :try_start_1
    invoke-virtual {p3, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    .line 54
    :goto_1
    nop

    .line 55
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p3, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda2;

    invoke-direct {p3, p4, p1}, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda2;-><init>(Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;Z)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 56
    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 7

    .line 41
    new-instance p1, Ljava/lang/Thread;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;->val$command:Ljava/lang/String;

    iget-object v4, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;->val$app:Landroid/content/Context;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;->val$cb:Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;

    new-instance v6, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda0;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;Landroid/os/IBinder;Ljava/lang/String;Landroid/content/Context;Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;)V

    const-string p2, "jmgo-native-mouse-start"

    invoke-direct {p1, v6, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 56
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 57
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2

    .line 59
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;->val$cb:Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;

    new-instance v1, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 60
    return-void
.end method
