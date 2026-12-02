.class public final synthetic Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:Landroid/content/Context;

.field public final synthetic f$3:[Landroid/widget/PopupWindow;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;[ZLandroid/content/Context;[Landroid/widget/PopupWindow;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda1;->f$1:[Z

    iput-object p3, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda1;->f$2:Landroid/content/Context;

    iput-object p4, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda1;->f$3:[Landroid/widget/PopupWindow;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda1;->f$1:[Z

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda1;->f$2:Landroid/content/Context;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda1;->f$3:[Landroid/widget/PopupWindow;

    invoke-static {v0, v1, v2, v3}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->lambda$show$3(Ljava/lang/Runnable;[ZLandroid/content/Context;[Landroid/widget/PopupWindow;)V

    return-void
.end method
