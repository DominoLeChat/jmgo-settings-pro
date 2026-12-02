.class public final Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$2;
.super Ljava/lang/Object;
.source "ScreenSizeCfg.kt"

# interfaces
.implements Lcom/jmgo/setting/widget/OnSeekBarChangeListenerAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/ScreenSizeCfg;->onViewCreated(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\"\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\u000b"
    }
    d2 = {
        "com/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$2",
        "Lcom/jmgo/setting/widget/OnSeekBarChangeListenerAdapter;",
        "onProgressChanged",
        "",
        "seekBar",
        "Landroid/widget/SeekBar;",
        "progress",
        "",
        "fromUser",
        "",
        "onStopTrackingTouch",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x7,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $view:Landroid/view/View;

.field final synthetic this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/video/ScreenSizeCfg;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    iput-object p2, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$2;->$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0
    .param p1    # Landroid/widget/SeekBar;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    if-eqz p3, :cond_0

    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/video/ScreenSizeCfg;

    invoke-static {p1, p2}, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->access$changeProgress(Lcom/jmgo/setting/module/video/ScreenSizeCfg;I)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1    # Landroid/widget/SeekBar;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    invoke-static {p0, p1}, Lcom/jmgo/setting/widget/OnSeekBarChangeListenerAdapter$DefaultImpls;->onStartTrackingTouch(Lcom/jmgo/setting/widget/OnSeekBarChangeListenerAdapter;Landroid/widget/SeekBar;)V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1    # Landroid/widget/SeekBar;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$2;->$view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestFocusFromTouch()Z

    return-void
.end method
