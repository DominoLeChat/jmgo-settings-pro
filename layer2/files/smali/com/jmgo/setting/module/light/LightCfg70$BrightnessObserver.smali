.class public final Lcom/jmgo/setting/module/light/LightCfg70$BrightnessObserver;
.super Landroid/database/ContentObserver;
.source "LightCfg70.kt"


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/module/light/LightCfg70;


# direct methods
.method public constructor <init>(Lcom/jmgo/setting/module/light/LightCfg70;)V
    .locals 1

    iput-object p1, p0, Lcom/jmgo/setting/module/light/LightCfg70$BrightnessObserver;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 1

    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$BrightnessObserver;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/light/LightCfg70;->syncAppliedBrightness()V

    return-void
.end method
