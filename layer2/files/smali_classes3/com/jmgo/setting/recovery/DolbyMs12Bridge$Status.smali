.class public final Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;
.super Ljava/lang/Object;
.source "DolbyMs12Bridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/DolbyMs12Bridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Status"
.end annotation


# instance fields
.field public final bound:Z

.field public final dialogueMax:I

.field public final dialogueMin:I

.field public final dialogueSupported:Z

.field public final drcStereoBoost:I

.field public final drcStereoCut:I

.field public final drcStereoMode:I

.field public final drcSupported:Z

.field public final error:Ljava/lang/String;

.field public final levelerMax:I

.field public final levelerMin:I

.field public final levelerSupported:Z


# direct methods
.method constructor <init>(ZZZZIIIIIIILjava/lang/String;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->bound:Z

    iput-boolean p2, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->dialogueSupported:Z

    iput-boolean p3, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->drcSupported:Z

    iput-boolean p4, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->levelerSupported:Z

    .line 76
    iput p5, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->dialogueMin:I

    iput p6, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->dialogueMax:I

    iput p7, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->levelerMin:I

    iput p8, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->levelerMax:I

    .line 77
    iput p9, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->drcStereoMode:I

    iput p10, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->drcStereoBoost:I

    iput p11, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->drcStereoCut:I

    .line 78
    iput-object p12, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->error:Ljava/lang/String;

    .line 79
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 5

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bound="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->bound:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " dialogue="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->dialogueSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " range="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->dialogueMin:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->dialogueMax:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " drc="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v3, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->drcSupported:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " state="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->drcStereoMode:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->drcStereoBoost:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->drcStereoCut:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " leveler="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v3, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->levelerSupported:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->levelerMin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->levelerMax:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
