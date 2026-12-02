.class public final synthetic Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/DashboardCustomizer;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;III)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda12;->f$0:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    iput p2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda12;->f$1:I

    iput p3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda12;->f$2:I

    iput p4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda12;->f$3:I

    return-void
.end method


# virtual methods
.method public final select(Ljava/lang/String;)Z
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda12;->f$0:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    iget v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda12;->f$1:I

    iget v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda12;->f$2:I

    iget v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda12;->f$3:I

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lambda$showPicker$11$com-jmgo-setting-recovery-DashboardCustomizer(IIILjava/lang/String;)Z

    move-result p1

    return p1
.end method
