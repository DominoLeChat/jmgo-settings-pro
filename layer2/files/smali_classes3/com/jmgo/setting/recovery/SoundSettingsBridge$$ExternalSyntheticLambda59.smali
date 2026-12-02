.class public final synthetic Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda59;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

.field public final synthetic f$2:[Landroid/widget/PopupWindow;

.field public final synthetic f$3:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;[Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda59;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda59;->f$1:Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda59;->f$2:[Landroid/widget/PopupWindow;

    iput-object p4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda59;->f$3:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda59;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda59;->f$1:Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda59;->f$2:[Landroid/widget/PopupWindow;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda59;->f$3:Landroid/view/View;

    invoke-static {v0, v1, v2, v3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->lambda$showDelete$53(Landroid/content/Context;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;[Landroid/widget/PopupWindow;Landroid/view/View;)V

    return-void
.end method
