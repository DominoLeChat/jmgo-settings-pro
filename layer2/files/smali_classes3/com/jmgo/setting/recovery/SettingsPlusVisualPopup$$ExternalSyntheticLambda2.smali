.class public final synthetic Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>([ZLjava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda2;->f$0:[Z

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onDismiss()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda2;->f$0:[Z

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Runnable;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->lambda$show$4([ZLjava/lang/Runnable;)V

    return-void
.end method
