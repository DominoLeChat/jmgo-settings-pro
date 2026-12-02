.class public final synthetic Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;ILorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda7;->f$0:Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;

    iput p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda7;->f$1:I

    iput-object p3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda7;->f$2:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final onHistory(Lorg/json/JSONArray;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda7;->f$0:Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;

    iget v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda7;->f$1:I

    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda7;->f$2:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2, p1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->lambda$refreshHistory$7$com-jmgo-setting-recovery-JmgoTempDiagnostics$Pane(ILorg/json/JSONObject;Lorg/json/JSONArray;)V

    return-void
.end method
