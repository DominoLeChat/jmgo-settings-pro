.class public final synthetic Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;JLcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda2;->f$0:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;

    iput-wide p2, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda2;->f$1:J

    iput-object p4, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda2;->f$2:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda2;->f$0:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;

    iget-wide v1, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda2;->f$1:J

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda2;->f$2:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;

    invoke-virtual {v0, v1, v2, v3}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->lambda$readRecent$3$com-jmgo-setting-recovery-JmgoTempHistoryStore(JLcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;)V

    return-void
.end method
