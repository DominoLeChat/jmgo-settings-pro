.class public final synthetic Lcom/jmgo/setting/module/video/advanced/brightness/k;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroidx/lifecycle/Observer;


# instance fields
.field public final synthetic a:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/k;->a:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;

    return-void
.end method


# virtual methods
.method public final onChanged(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/k;->a:Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;

    check-cast p1, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;

    invoke-static {v0, p1}, Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;->b(Lcom/jmgo/setting/module/video/advanced/brightness/PictureBrightSettingsCfg;Lcom/jmgo/setting/data/video/brightness/BrightnessBean;)V

    return-void
.end method
