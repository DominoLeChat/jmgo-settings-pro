.class Lcom/jmgo/setting/recovery/SoundSettingsBridge$1;
.super Ljava/lang/Object;
.source "SoundSettingsBridge.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/SoundSettingsBridge;->mixSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;I[II[Landroid/widget/PopupWindow;Ljava/lang/Runnable;)Landroid/widget/SeekBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$current:Landroid/widget/TextView;

.field final synthetic val$edited:Ljava/lang/Runnable;

.field final synthetic val$index:I

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$slot:[I


# direct methods
.method constructor <init>([IILandroid/widget/TextView;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 488
    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$1;->val$slot:[I

    iput p2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$1;->val$index:I

    iput-object p3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$1;->val$current:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$1;->val$label:Ljava/lang/String;

    iput-object p5, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$1;->val$edited:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    .line 490
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$1;->val$slot:[I

    iget v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$1;->val$index:I

    aput p2, p1, v0

    .line 491
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$1;->val$current:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$1;->val$label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "%"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 492
    if-eqz p3, :cond_0

    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$1;->val$edited:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$1;->val$edited:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 493
    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 494
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 495
    return-void
.end method
