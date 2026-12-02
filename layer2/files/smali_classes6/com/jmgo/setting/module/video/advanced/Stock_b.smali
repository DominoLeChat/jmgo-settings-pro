.class public final synthetic Lcom/jmgo/setting/module/video/advanced/Stock_b;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroidx/lifecycle/Observer;


# instance fields
.field public final synthetic a:Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/Stock_b;->a:Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;

    return-void
.end method


# virtual methods
.method public final onChanged(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/Stock_b;->a:Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;

    check-cast p1, Lcom/jmgo/setting/data/video/PictureModeBean;

    invoke-static {v0, p1}, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->a(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;Lcom/jmgo/setting/data/video/PictureModeBean;)V

    return-void
.end method
