.class public final synthetic Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:Landroid/widget/PopupWindow;


# direct methods
.method public synthetic constructor <init>(ILandroid/view/View;Landroid/widget/PopupWindow;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda1;->f$0:I

    iput-object p2, p0, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda1;->f$1:Landroid/view/View;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda1;->f$2:Landroid/widget/PopupWindow;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget v0, p0, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda1;->f$0:I

    iget-object v1, p0, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda1;->f$1:Landroid/view/View;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/LaserIdleController$$ExternalSyntheticLambda1;->f$2:Landroid/widget/PopupWindow;

    invoke-static {v0, v1, v2, p1}, Lcom/jmgo/setting/recovery/LaserIdleController;->lambda$showChoices$4(ILandroid/view/View;Landroid/widget/PopupWindow;Landroid/view/View;)V

    return-void
.end method
