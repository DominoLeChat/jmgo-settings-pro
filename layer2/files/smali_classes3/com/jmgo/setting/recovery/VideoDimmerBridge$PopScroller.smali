.class final Lcom/jmgo/setting/recovery/VideoDimmerBridge$PopScroller;
.super Landroid/widget/ScrollView;
.source "VideoDimmerBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/VideoDimmerBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PopScroller"
.end annotation


# instance fields
.field owner:Landroid/widget/PopupWindow;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 164
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 166
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x15

    if-ne v0, v1, :cond_1

    .line 167
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$PopScroller;->findFocus()Landroid/view/View;

    move-result-object v0

    .line 168
    instance-of v0, v0, Landroid/widget/SeekBar;

    if-nez v0, :cond_1

    .line 169
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$PopScroller;->owner:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_0

    .line 170
    iget-object p1, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$PopScroller;->owner:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 171
    :cond_0
    const/4 p1, 0x1

    return p1

    .line 174
    :cond_1
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
