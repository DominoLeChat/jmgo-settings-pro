.class public final synthetic Lcom/jmgo/setting/module/video/advanced/brightness/Stock_g;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroidx/lifecycle/Observer;


# instance fields
.field public final synthetic a:Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/Stock_g;->a:Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;

    return-void
.end method


# virtual methods
.method public final onChanged(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/Stock_g;->a:Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;

    check-cast p1, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;

    invoke-static {v0, p1}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;->a(Lcom/jmgo/setting/module/video/advanced/brightness/HdrToneMapCfg;Lcom/jmgo/setting/data/video/brightness/BrightnessBean;)V

    return-void
.end method
