.class final Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;
.super Ljava/lang/Object;
.source "OEMExpandedBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/OEMExpandedBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Request"
.end annotation


# instance fields
.field categorySelected:Z

.field final closeMemcAfterTwoSeconds:Z

.field final context:Landroid/content/Context;

.field final feedbackEpoch:Ljava/util/concurrent/atomic/AtomicInteger;

.field feedbackRevealed:Z

.field hiddenMenu:Landroid/app/Dialog;

.field final leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

.field polls:I

.field savedAlpha:F

.field savedDim:F

.field savedDimFlag:Z

.field selects:I

.field final started:J

.field step:I


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;Landroid/content/Context;Z)V
    .locals 2

    .line 263
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 251
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->started:J

    .line 252
    const/4 v0, 0x0

    iput v0, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->step:I

    iput v0, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->selects:I

    iput v0, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->polls:I

    .line 256
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->savedAlpha:F

    .line 257
    const/4 v1, 0x0

    iput v1, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->savedDim:F

    .line 261
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->feedbackEpoch:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 264
    iput-object p1, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    .line 265
    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    iput-object p2, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->context:Landroid/content/Context;

    .line 266
    if-eqz p3, :cond_0

    const-string p2, "picture.memc.native"

    iget-object p1, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->id:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->closeMemcAfterTwoSeconds:Z

    .line 267
    return-void
.end method
