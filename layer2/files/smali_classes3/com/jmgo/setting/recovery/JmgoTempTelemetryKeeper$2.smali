.class Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper$2;
.super Landroid/content/BroadcastReceiver;
.source "JmgoTempTelemetryKeeper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 44
    const-string v0, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->hide()V

    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->access$500()V

    goto :goto_0

    .line 45
    :cond_0
    const-string v0, "android.intent.action.SCREEN_ON"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {p1}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->ensure(Landroid/content/Context;)V

    .line 46
    :cond_1
    :goto_0
    return-void
.end method
