.class public final synthetic Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Landroid/view/View;

.field public final synthetic f$3:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda6;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda6;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda6;->f$2:Landroid/view/View;

    iput-object p4, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda6;->f$3:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda6;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda6;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda6;->f$2:Landroid/view/View;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda6;->f$3:Ljava/lang/Object;

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-static/range {v0 .. v6}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->lambda$attachVideoPage$9(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
