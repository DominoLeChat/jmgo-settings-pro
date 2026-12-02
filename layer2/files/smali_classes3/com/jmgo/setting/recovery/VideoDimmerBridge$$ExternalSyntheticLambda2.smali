.class public final synthetic Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Landroid/widget/SeekBar;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/widget/SeekBar;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda2;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda2;->f$1:Landroid/widget/SeekBar;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda2;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda2;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda2;->f$1:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda2;->f$2:Landroid/widget/TextView;

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->lambda$popup$4(Landroid/content/Context;Landroid/widget/SeekBar;Landroid/widget/TextView;)V

    return-void
.end method
