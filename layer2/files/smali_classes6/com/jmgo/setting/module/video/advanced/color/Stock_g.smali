.class public final synthetic Lcom/jmgo/setting/module/video/advanced/color/Stock_g;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/Stock_g;->a:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    iput p2, p0, Lcom/jmgo/setting/module/video/advanced/color/Stock_g;->b:I

    iput-object p3, p0, Lcom/jmgo/setting/module/video/advanced/color/Stock_g;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/Stock_g;->a:Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;

    iget v1, p0, Lcom/jmgo/setting/module/video/advanced/color/Stock_g;->b:I

    iget-object v2, p0, Lcom/jmgo/setting/module/video/advanced/color/Stock_g;->c:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;->a(Lcom/jmgo/setting/module/video/advanced/color/DuvAdjustCfg;ILjava/lang/String;)V

    return-void
.end method
