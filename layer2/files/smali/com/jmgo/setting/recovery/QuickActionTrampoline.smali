.class public final Lcom/jmgo/setting/recovery/QuickActionTrampoline;
.super Landroid/app/Activity;
.source "QuickActionTrampoline.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->consumePendingUiAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickActionExecutor;->executeAction(Landroid/content/Context;Ljava/lang/String;)Z

    :cond_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/QuickActionTrampoline;->finish()V

    return-void
.end method
