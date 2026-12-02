.class public final synthetic Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/DashboardUnifiedController;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/DashboardUnifiedController;Ljava/lang/String;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda7;->f$0:Lcom/jmgo/setting/recovery/DashboardUnifiedController;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda7;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda7;->f$2:I

    return-void
.end method


# virtual methods
.method public final select(Ljava/lang/String;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda7;->f$0:Lcom/jmgo/setting/recovery/DashboardUnifiedController;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda7;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda7;->f$2:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->lambda$choose$11$com-jmgo-setting-recovery-DashboardUnifiedController(Ljava/lang/String;ILjava/lang/String;)Z

    move-result p1

    return p1
.end method
