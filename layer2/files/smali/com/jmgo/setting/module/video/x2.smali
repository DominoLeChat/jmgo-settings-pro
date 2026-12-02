.class public final synthetic Lcom/jmgo/setting/module/video/x2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroidx/lifecycle/Observer;


# instance fields
.field public final synthetic a:Lcom/jmgo/setting/module/video/VideoView;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/module/video/VideoView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/module/video/x2;->a:Lcom/jmgo/setting/module/video/VideoView;

    return-void
.end method


# virtual methods
.method public final onChanged(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/module/video/x2;->a:Lcom/jmgo/setting/module/video/VideoView;

    check-cast p1, Lcom/jmgo/setting/data/video/PictureModeBean;

    invoke-static {v0, p1}, Lcom/jmgo/setting/module/video/VideoView;->b(Lcom/jmgo/setting/module/video/VideoView;Lcom/jmgo/setting/data/video/PictureModeBean;)V

    return-void
.end method
