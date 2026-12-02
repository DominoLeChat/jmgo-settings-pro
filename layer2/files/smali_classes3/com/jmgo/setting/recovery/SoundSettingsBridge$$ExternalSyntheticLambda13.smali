.class public final synthetic Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Z

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:[Landroid/widget/PopupWindow;

.field public final synthetic f$5:Landroid/view/View;

.field public final synthetic f$6:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>([ZZII[Landroid/widget/PopupWindow;Landroid/view/View;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;->f$0:[Z

    iput-boolean p2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;->f$1:Z

    iput p3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;->f$2:I

    iput p4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;->f$3:I

    iput-object p5, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;->f$4:[Landroid/widget/PopupWindow;

    iput-object p6, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;->f$5:Landroid/view/View;

    iput-object p7, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;->f$6:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;->f$0:[Z

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;->f$1:Z

    iget v2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;->f$2:I

    iget v3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;->f$3:I

    iget-object v4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;->f$4:[Landroid/widget/PopupWindow;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;->f$5:Landroid/view/View;

    iget-object v6, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;->f$6:Landroid/content/Context;

    invoke-static/range {v0 .. v6}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->lambda$showNativeDialogueLevels$13([ZZII[Landroid/widget/PopupWindow;Landroid/view/View;Landroid/content/Context;)V

    return-void
.end method
