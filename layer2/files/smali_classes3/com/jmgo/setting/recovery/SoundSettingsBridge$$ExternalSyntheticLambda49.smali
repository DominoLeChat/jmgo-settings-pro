.class public final synthetic Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda49;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda49;->f$0:[Landroid/widget/PopupWindow;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda49;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda49;->f$2:Landroid/view/View;

    iput-object p4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda49;->f$3:Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda49;->f$0:[Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda49;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda49;->f$2:Landroid/view/View;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda49;->f$3:Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->lambda$showPresets$42([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
