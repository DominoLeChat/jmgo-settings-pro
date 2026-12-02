.class public final synthetic Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/FrameLayout;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Landroid/widget/FrameLayout;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/FrameLayout;Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/FrameLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda0;->f$0:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda0;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda0;->f$3:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda0;->f$0:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda0;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda0;->f$3:Landroid/widget/FrameLayout;

    invoke-static {v0, v1, v2, v3}, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay;->lambda$onDialogStarted$1(Landroid/widget/FrameLayout;Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/FrameLayout;)V

    return-void
.end method
