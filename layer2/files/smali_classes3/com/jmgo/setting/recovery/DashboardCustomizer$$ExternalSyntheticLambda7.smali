.class public final synthetic Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/DashboardCustomizer;

.field public final synthetic f$1:Landroid/app/Dialog;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;Landroid/app/Dialog;IIII)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda7;->f$0:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda7;->f$1:Landroid/app/Dialog;

    iput p3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda7;->f$2:I

    iput p4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda7;->f$3:I

    iput p5, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda7;->f$4:I

    iput p6, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda7;->f$5:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda7;->f$0:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda7;->f$1:Landroid/app/Dialog;

    iget v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda7;->f$2:I

    iget v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda7;->f$3:I

    iget v4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda7;->f$4:I

    iget v5, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda7;->f$5:I

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lambda$showMenu$14$com-jmgo-setting-recovery-DashboardCustomizer(Landroid/app/Dialog;IIIILandroid/view/View;)V

    return-void
.end method
