.class public final synthetic Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jmgo/setting/recovery/RemoteKeyBridge$Action;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Landroid/content/Context;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda2;->f$1:Landroid/content/Context;

    iput p3, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda2;->f$2:I

    iput p4, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda2;->f$3:I

    return-void
.end method


# virtual methods
.method public final execute(Ljava/lang/Object;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda2;->f$1:Landroid/content/Context;

    iget v2, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda2;->f$2:I

    iget v3, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda2;->f$3:I

    invoke-static {v0, v1, v2, v3, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lambda$populatePage$2(Ljava/lang/Object;Landroid/content/Context;IILjava/lang/Object;)V

    return-void
.end method
