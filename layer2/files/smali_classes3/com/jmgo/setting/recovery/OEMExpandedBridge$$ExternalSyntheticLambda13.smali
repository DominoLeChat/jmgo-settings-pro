.class public final synthetic Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;ILandroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda13;->f$0:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    iput p2, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda13;->f$1:I

    iput-object p3, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda13;->f$2:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda13;->f$0:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    iget v1, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda13;->f$1:I

    iget-object v2, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda13;->f$2:Landroid/app/Dialog;

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->lambda$rearmMemcFeedbackDismiss$11(Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;ILandroid/app/Dialog;)V

    return-void
.end method
