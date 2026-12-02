.class public final synthetic Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda55;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Landroid/widget/PopupWindow;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Landroid/view/View;

.field public final synthetic f$3:Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;


# direct methods
.method public synthetic constructor <init>([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda55;->f$0:[Landroid/widget/PopupWindow;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda55;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda55;->f$2:Landroid/view/View;

    iput-object p4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda55;->f$3:Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda55;->f$0:[Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda55;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda55;->f$2:Landroid/view/View;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda55;->f$3:Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    invoke-static {v0, v1, v2, v3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->lambda$showProfileActions$49([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)V

    return-void
.end method
