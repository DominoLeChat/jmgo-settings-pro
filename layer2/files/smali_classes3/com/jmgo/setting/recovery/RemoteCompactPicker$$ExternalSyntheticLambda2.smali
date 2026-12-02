.class public final synthetic Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/RemoteCompactPicker;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/RemoteCompactPicker;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda2;->f$0:Lcom/jmgo/setting/recovery/RemoteCompactPicker;

    iput-boolean p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda2;->f$1:Z

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda2;->f$0:Lcom/jmgo/setting/recovery/RemoteCompactPicker;

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda2;->f$1:Z

    invoke-virtual {v0, v1, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->lambda$new$2$com-jmgo-setting-recovery-RemoteCompactPicker(ZLandroid/content/DialogInterface;)V

    return-void
.end method
