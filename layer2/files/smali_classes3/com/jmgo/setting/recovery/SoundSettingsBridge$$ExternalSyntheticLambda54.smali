.class public final synthetic Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda54;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

.field public final synthetic f$2:[Landroid/widget/PopupWindow;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;[Landroid/widget/PopupWindow;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda54;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda54;->f$1:Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda54;->f$2:[Landroid/widget/PopupWindow;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda54;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda54;->f$1:Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda54;->f$2:[Landroid/widget/PopupWindow;

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->lambda$showProfileActions$48(Landroid/content/Context;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;[Landroid/widget/PopupWindow;)V

    return-void
.end method
