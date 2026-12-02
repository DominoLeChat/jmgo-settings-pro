.class public final synthetic Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda3;->f$0:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda3;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda3;->f$0:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda3;->f$1:Landroid/content/Context;

    invoke-static {v0, v1, p1, p2}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->lambda$action$0(Landroid/widget/TextView;Landroid/content/Context;Landroid/view/View;Z)V

    return-void
.end method
