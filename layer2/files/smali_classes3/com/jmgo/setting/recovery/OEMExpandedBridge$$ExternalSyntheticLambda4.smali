.class public final synthetic Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Dialog;

.field public final synthetic f$1:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda4;->f$0:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda4;->f$1:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda4;->f$0:Landroid/app/Dialog;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda4;->f$1:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->lambda$onMenuBuilt$9(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    return-void
.end method
