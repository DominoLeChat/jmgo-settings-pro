.class public final synthetic Lcom/jmgo/setting/module/video/advanced/Stock_a;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroidx/lifecycle/Observer;


# instance fields
.field public final synthetic a:Landroidx/lifecycle/LifecycleOwner;

.field public final synthetic b:Lcom/jmgo/setting/module/video/advanced/AntiRainbowMoire120HzCfg;


# direct methods
.method public synthetic constructor <init>(Landroidx/lifecycle/LifecycleOwner;Lcom/jmgo/setting/module/video/advanced/AntiRainbowMoire120HzCfg;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/Stock_a;->a:Landroidx/lifecycle/LifecycleOwner;

    iput-object p2, p0, Lcom/jmgo/setting/module/video/advanced/Stock_a;->b:Lcom/jmgo/setting/module/video/advanced/AntiRainbowMoire120HzCfg;

    return-void
.end method


# virtual methods
.method public final onChanged(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/Stock_a;->a:Landroidx/lifecycle/LifecycleOwner;

    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/Stock_a;->b:Lcom/jmgo/setting/module/video/advanced/AntiRainbowMoire120HzCfg;

    check-cast p1, Lcom/jmgo/setting/data/video/PictureModeBean;

    invoke-static {v0, v1, p1}, Lcom/jmgo/setting/module/video/advanced/AntiRainbowMoire120HzCfg;->a(Landroidx/lifecycle/LifecycleOwner;Lcom/jmgo/setting/module/video/advanced/AntiRainbowMoire120HzCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V

    return-void
.end method
