.class Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1;
.super Ljava/lang/Object;
.source "PortabilityAutoSetup.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->ensure(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 118
    iput-object p1, p0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onServiceConnected$0(Landroid/content/Context;)V
    .locals 2

    .line 135
    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->ready(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "READY "

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "INCOMPLETE "

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->access$102(Ljava/lang/String;)Ljava/lang/String;

    .line 136
    const-string p0, "JMGO_AUTO_SETUP_3806"

    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->access$100()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 5

    .line 121
    const-wide/16 v0, 0x4b0

    const/4 p1, 0x0

    :try_start_0
    const-string v2, "com.jmgo.systemapi.ISettings$Stub"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 122
    const-string v3, "asInterface"

    const-class v4, Landroid/os/IBinder;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const/4 v3, 0x0

    invoke-virtual {v2, v3, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 123
    if-eqz p2, :cond_0

    .line 124
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "execCommand"

    const-class v4, Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 125
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 126
    iget-object v3, p0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1;->val$c:Landroid/content/Context;

    invoke-static {v3, p2, v2}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->access$000(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/reflect/Method;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 131
    :try_start_1
    iget-object p2, p0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1;->val$c:Landroid/content/Context;

    invoke-virtual {p2, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    .line 132
    :goto_0
    const-class p2, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;

    monitor-enter p2

    :try_start_2
    invoke-static {p1}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->access$202(Z)Z

    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 133
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->access$300()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1;->val$c:Landroid/content/Context;

    new-instance v2, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    goto :goto_2

    .line 132
    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1

    .line 123
    :cond_0
    :try_start_4
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v2, "NULL_OEM_ISETTINGS"

    invoke-direct {p2, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 127
    :catchall_2
    move-exception p2

    .line 128
    :try_start_5
    const-string v2, "JMGO_AUTO_SETUP_3806"

    const-string v3, "OEM_AUTOCONFIG_FAILED"

    invoke-static {v2, v3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 129
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OEM_INTERFACE_ERROR "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->access$102(Ljava/lang/String;)Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 131
    :try_start_6
    iget-object p2, p0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1;->val$c:Landroid/content/Context;

    invoke-virtual {p2, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception p2

    .line 132
    :goto_1
    const-class p2, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;

    monitor-enter p2

    :try_start_7
    invoke-static {p1}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->access$202(Z)Z

    monitor-exit p2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 133
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->access$300()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1;->val$c:Landroid/content/Context;

    new-instance v2, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    :goto_2
    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 138
    nop

    .line 139
    return-void

    .line 132
    :catchall_4
    move-exception p1

    :try_start_8
    monitor-exit p2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    throw p1

    .line 131
    :catchall_5
    move-exception p2

    :try_start_9
    iget-object v2, p0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1;->val$c:Landroid/content/Context;

    invoke-virtual {v2, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    goto :goto_3

    :catchall_6
    move-exception v2

    .line 132
    :goto_3
    const-class v2, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;

    monitor-enter v2

    :try_start_a
    invoke-static {p1}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->access$202(Z)Z

    monitor-exit v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 133
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->access$300()Landroid/os/Handler;

    move-result-object p1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1;->val$c:Landroid/content/Context;

    new-instance v3, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup$1$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 138
    throw p2

    .line 132
    :catchall_7
    move-exception p1

    :try_start_b
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    throw p1
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    .line 141
    const-class p1, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;

    monitor-enter p1

    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->access$202(Z)Z

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 142
    const-string p1, "OEM_SERVICE_DISCONNECTED"

    invoke-static {p1}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->access$102(Ljava/lang/String;)Ljava/lang/String;

    .line 143
    return-void

    .line 141
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
