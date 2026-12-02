.class public final synthetic Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/DashboardCustomizer;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;Ljava/lang/String;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda15;->f$0:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda15;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda15;->f$2:I

    iput p4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda15;->f$3:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda15;->f$0:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda15;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda15;->f$2:I

    iget v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda15;->f$3:I

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lambda$makeLowerCell$7$com-jmgo-setting-recovery-DashboardCustomizer(Ljava/lang/String;IILandroid/view/View;)V

    return-void
.end method
