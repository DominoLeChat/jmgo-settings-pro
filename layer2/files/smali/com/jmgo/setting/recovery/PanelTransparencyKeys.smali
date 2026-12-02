.class public final Lcom/jmgo/setting/recovery/PanelTransparencyKeys;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field private final listener:Lcom/jmgo/setting/recovery/PanelTransparencySlider;


# direct methods
.method public constructor <init>(Lcom/jmgo/setting/recovery/PanelTransparencySlider;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/PanelTransparencyKeys;->listener:Lcom/jmgo/setting/recovery/PanelTransparencySlider;

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 3

    const/16 v0, 0x15

    if-eq p2, v0, :cond_0

    const/16 v0, 0x16

    if-eq p2, v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_2

    check-cast p1, Landroid/widget/SeekBar;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    const/16 v1, 0x15

    if-ne p2, v1, :cond_1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/PanelTransparencyKeys;->listener:Lcom/jmgo/setting/recovery/PanelTransparencySlider;

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Lcom/jmgo/setting/recovery/PanelTransparencySlider;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    :cond_2
    const/4 v0, 0x1

    return v0
.end method
