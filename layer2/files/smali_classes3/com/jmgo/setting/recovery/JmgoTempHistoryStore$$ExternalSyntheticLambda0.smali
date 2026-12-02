.class public final synthetic Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda0;->f$0:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda0;->f$0:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->lambda$pruneAsync$4$com-jmgo-setting-recovery-JmgoTempHistoryStore()V

    return-void
.end method
