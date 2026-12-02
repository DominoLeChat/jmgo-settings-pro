.class final Lcom/jmgo/setting/recovery/SoundSettingsBridge$SoundDetailScroller;
.super Landroid/widget/ScrollView;
.source "SoundSettingsBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/SoundSettingsBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SoundDetailScroller"
.end annotation


# instance fields
.field owner:Landroid/widget/PopupWindow;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 151
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    .line 153
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x15

    if-ne v0, v1, :cond_3

    .line 154
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$SoundDetailScroller;->findFocus()Landroid/view/View;

    move-result-object v0

    .line 155
    instance-of v1, v0, Landroid/widget/SeekBar;

    const/4 v2, 0x1

    if-nez v1, :cond_1

    instance-of v1, v0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    if-nez v1, :cond_1

    instance-of v0, v0, Landroid/widget/EditText;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 158
    :goto_1
    if-nez v0, :cond_3

    .line 159
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$SoundDetailScroller;->owner:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$SoundDetailScroller;->owner:Landroid/widget/PopupWindow;

    .line 160
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 161
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$SoundDetailScroller;->owner:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 162
    :cond_2
    return v2

    .line 165
    :cond_3
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
