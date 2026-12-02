.class public final synthetic Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/RemoteCompactPicker;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/RemoteCompactPicker;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda7;->f$0:Lcom/jmgo/setting/recovery/RemoteCompactPicker;

    iput p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda7;->f$1:I

    iput p3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda7;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda7;->f$0:Lcom/jmgo/setting/recovery/RemoteCompactPicker;

    iget v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda7;->f$1:I

    iget v2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda7;->f$2:I

    invoke-virtual {v0, v1, v2}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->lambda$focusOnReady$12$com-jmgo-setting-recovery-RemoteCompactPicker(II)V

    return-void
.end method
