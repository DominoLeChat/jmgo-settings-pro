.class public final synthetic Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/FrameLayout;

.field public final synthetic f$1:Landroid/widget/FrameLayout;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda1;->f$0:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda1;->f$1:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda1;->f$0:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda1;->f$1:Landroid/widget/FrameLayout;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay;->lambda$onDialogStarted$0(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V

    return-void
.end method
