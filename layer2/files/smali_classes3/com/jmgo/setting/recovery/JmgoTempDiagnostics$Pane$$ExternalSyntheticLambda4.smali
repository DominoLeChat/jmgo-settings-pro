.class public final synthetic Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;

.field public final synthetic f$1:Landroid/widget/Button;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;Landroid/widget/Button;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda4;->f$0:Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda4;->f$1:Landroid/widget/Button;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda4;->f$0:Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda4;->f$1:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->lambda$warnings$4$com-jmgo-setting-recovery-JmgoTempDiagnostics$Pane(Landroid/widget/Button;)V

    return-void
.end method
