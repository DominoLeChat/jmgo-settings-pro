.class final Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;
.super Ljava/lang/Object;
.source "NightDynamicsAudio.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/NightDynamicsAudio;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Snapshot"
.end annotation


# instance fields
.field final effect:Landroid/media/audiofx/DynamicsProcessing;

.field final limiters:[Landroid/media/audiofx/DynamicsProcessing$Limiter;

.field final mbc:[Landroid/media/audiofx/DynamicsProcessing$Mbc;


# direct methods
.method constructor <init>(Landroid/media/audiofx/DynamicsProcessing;)V
    .locals 5

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->effect:Landroid/media/audiofx/DynamicsProcessing;

    .line 56
    invoke-virtual {p1}, Landroid/media/audiofx/DynamicsProcessing;->getChannelCount()I

    move-result v0

    .line 57
    new-array v1, v0, [Landroid/media/audiofx/DynamicsProcessing$Mbc;

    iput-object v1, p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->mbc:[Landroid/media/audiofx/DynamicsProcessing$Mbc;

    .line 58
    new-array v1, v0, [Landroid/media/audiofx/DynamicsProcessing$Limiter;

    iput-object v1, p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->limiters:[Landroid/media/audiofx/DynamicsProcessing$Limiter;

    .line 59
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 60
    iget-object v2, p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->mbc:[Landroid/media/audiofx/DynamicsProcessing$Mbc;

    new-instance v3, Landroid/media/audiofx/DynamicsProcessing$Mbc;

    invoke-virtual {p1, v1}, Landroid/media/audiofx/DynamicsProcessing;->getMbcByChannelIndex(I)Landroid/media/audiofx/DynamicsProcessing$Mbc;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/media/audiofx/DynamicsProcessing$Mbc;-><init>(Landroid/media/audiofx/DynamicsProcessing$Mbc;)V

    aput-object v3, v2, v1

    .line 61
    iget-object v2, p0, Lcom/jmgo/setting/recovery/NightDynamicsAudio$Snapshot;->limiters:[Landroid/media/audiofx/DynamicsProcessing$Limiter;

    new-instance v3, Landroid/media/audiofx/DynamicsProcessing$Limiter;

    invoke-virtual {p1, v1}, Landroid/media/audiofx/DynamicsProcessing;->getLimiterByChannelIndex(I)Landroid/media/audiofx/DynamicsProcessing$Limiter;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/media/audiofx/DynamicsProcessing$Limiter;-><init>(Landroid/media/audiofx/DynamicsProcessing$Limiter;)V

    aput-object v3, v2, v1

    .line 59
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 63
    :cond_0
    return-void
.end method
