.class public final synthetic Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field public final synthetic f$0:Landroid/view/View$OnClickListener;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View$OnClickListener;Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda14;->f$0:Landroid/view/View$OnClickListener;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda14;->f$1:Landroid/view/View;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda14;->f$2:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda14;->f$0:Landroid/view/View$OnClickListener;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda14;->f$1:Landroid/view/View;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda14;->f$2:Ljava/lang/Object;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->lambda$makeNativeAction$2(Landroid/view/View$OnClickListener;Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
