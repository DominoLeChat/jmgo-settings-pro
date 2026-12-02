.class public final synthetic Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;

.field public final synthetic f$1:Landroid/os/IBinder;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/content/Context;

.field public final synthetic f$4:Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;Landroid/os/IBinder;Ljava/lang/String;Landroid/content/Context;Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda0;->f$0:Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda0;->f$1:Landroid/os/IBinder;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda0;->f$3:Landroid/content/Context;

    iput-object p5, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda0;->f$4:Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda0;->f$0:Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda0;->f$1:Landroid/os/IBinder;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda0;->f$3:Landroid/content/Context;

    iget-object v4, p0, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1$$ExternalSyntheticLambda0;->f$4:Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;->lambda$onServiceConnected$1$com-jmgo-setting-recovery-AirMouseSystemApiLauncher$1(Landroid/os/IBinder;Ljava/lang/String;Landroid/content/Context;Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;)V

    return-void
.end method
