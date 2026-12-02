.class public final synthetic Lcom/jmgo/setting/recovery/JmgoTempOpenBridge$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Dialog;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/app/Dialog;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge$$ExternalSyntheticLambda0;->f$0:Landroid/app/Dialog;

    iput p2, p0, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge$$ExternalSyntheticLambda0;->f$0:Landroid/app/Dialog;

    iget v1, p0, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->lambda$trySelect$0(Landroid/app/Dialog;I)V

    return-void
.end method
