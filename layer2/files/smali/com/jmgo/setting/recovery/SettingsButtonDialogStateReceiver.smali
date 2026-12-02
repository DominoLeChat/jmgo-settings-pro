.class final Lcom/jmgo/setting/recovery/SettingsButtonDialogStateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SettingsButtonDialogStateReceiver.java"


# instance fields
.field private final service:Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;


# direct methods
.method public constructor <init>(Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;)V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsButtonDialogStateReceiver;->service:Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "reason"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsButtonDialogStateReceiver;->service:Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;

    invoke-virtual {v1, v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->handleStockDialogState(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
