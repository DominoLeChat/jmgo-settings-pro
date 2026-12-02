.class Lcom/jmgo/setting/recovery/VideoDimmerBridge$1;
.super Ljava/lang/Object;
.source "VideoDimmerBridge.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/VideoDimmerBridge;->popup(Landroid/content/Context;Landroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$level:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 230
    iput-object p1, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$1;->val$c:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$1;->val$level:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 234
    if-nez p3, :cond_0

    return-void

    .line 235
    :cond_0
    add-int/lit8 p3, p2, 0x2

    div-int/lit8 p3, p3, 0x5

    mul-int/lit8 p3, p3, 0x5

    const/16 v0, 0x46

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 v0, 0x0

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 236
    iget-object v0, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$1;->val$c:Landroid/content/Context;

    invoke-static {v0, p3}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->select(Landroid/content/Context;I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 237
    iget-object p2, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$1;->val$c:Landroid/content/Context;

    invoke-static {p2}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->saved(Landroid/content/Context;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 238
    iget-object p1, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$1;->val$level:Landroid/widget/TextView;

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s820:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 239
    return-void

    .line 241
    :cond_1
    if-eq p3, p2, :cond_2

    invoke-virtual {p1, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 242
    :cond_2
    iget-object p1, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$1;->val$level:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s821:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "%"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 243
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 231
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 232
    return-void
.end method
