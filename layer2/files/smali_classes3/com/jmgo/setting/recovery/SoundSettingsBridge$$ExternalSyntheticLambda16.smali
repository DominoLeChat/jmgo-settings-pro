.class public final synthetic Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:[Landroid/widget/PopupWindow;


# direct methods
.method public synthetic constructor <init>([ZLandroid/content/Context;[Landroid/widget/PopupWindow;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda16;->f$0:[Z

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda16;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda16;->f$2:[Landroid/widget/PopupWindow;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda16;->f$0:[Z

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda16;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda16;->f$2:[Landroid/widget/PopupWindow;

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->lambda$showAudioDefaults$60([ZLandroid/content/Context;[Landroid/widget/PopupWindow;)V

    return-void
.end method
