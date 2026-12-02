.class final Lcom/jmgo/setting/recovery/SettingsButtonOverrideBindingCheckRunnable;
.super Ljava/lang/Object;
.source "SettingsButtonOverrideBindingCheckRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsButtonOverrideBindingCheckRunnable;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsButtonOverrideBindingCheckRunnable;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsButtonOverrideController;->repairBinding(Landroid/content/Context;)V

    return-void
.end method
