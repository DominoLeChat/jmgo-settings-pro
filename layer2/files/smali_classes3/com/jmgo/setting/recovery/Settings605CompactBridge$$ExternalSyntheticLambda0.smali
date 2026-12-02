.class public final synthetic Lcom/jmgo/setting/recovery/Settings605CompactBridge$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Landroid/content/Context;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/Settings605CompactBridge$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/Settings605CompactBridge$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    iput p3, p0, Lcom/jmgo/setting/recovery/Settings605CompactBridge$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final select(Ljava/lang/String;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/Settings605CompactBridge$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/Settings605CompactBridge$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    iget v2, p0, Lcom/jmgo/setting/recovery/Settings605CompactBridge$$ExternalSyntheticLambda0;->f$2:I

    invoke-static {v0, v1, v2, p1}, Lcom/jmgo/setting/recovery/Settings605CompactBridge;->lambda$show$0(Ljava/lang/Object;Landroid/content/Context;ILjava/lang/String;)Z

    move-result p1

    return p1
.end method
