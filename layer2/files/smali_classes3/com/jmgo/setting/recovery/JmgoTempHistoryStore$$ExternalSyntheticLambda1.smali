.class public final synthetic Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;

.field public final synthetic f$1:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;Lorg/json/JSONArray;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda1;->f$0:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda1;->f$1:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda1;->f$0:Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$$ExternalSyntheticLambda1;->f$1:Lorg/json/JSONArray;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->lambda$readRecent$2(Lcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;Lorg/json/JSONArray;)V

    return-void
.end method
