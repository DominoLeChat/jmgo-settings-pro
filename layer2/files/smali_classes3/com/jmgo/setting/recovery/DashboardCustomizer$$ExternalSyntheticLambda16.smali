.class public final synthetic Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/DashboardCustomizer;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda16;->f$0:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    iput p2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda16;->f$1:I

    iput p3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda16;->f$2:I

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda16;->f$0:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    iget v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda16;->f$1:I

    iget v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda16;->f$2:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lambda$makeLowerCell$8$com-jmgo-setting-recovery-DashboardCustomizer(IILandroid/view/View;)Z

    move-result p1

    return p1
.end method
