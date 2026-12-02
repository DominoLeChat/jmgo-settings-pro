.class public final synthetic Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda63;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:I

.field public final synthetic f$2:[Z

.field public final synthetic f$3:[Landroid/widget/PopupWindow;

.field public final synthetic f$4:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;I[Z[Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda63;->f$0:Landroid/content/Context;

    iput p2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda63;->f$1:I

    iput-object p3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda63;->f$2:[Z

    iput-object p4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda63;->f$3:[Landroid/widget/PopupWindow;

    iput-object p5, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda63;->f$4:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda63;->f$0:Landroid/content/Context;

    iget v1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda63;->f$1:I

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda63;->f$2:[Z

    iget-object v3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda63;->f$3:[Landroid/widget/PopupWindow;

    iget-object v4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda63;->f$4:Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->lambda$showNativeDialogueLevels$14(Landroid/content/Context;I[Z[Landroid/widget/PopupWindow;Landroid/view/View;)V

    return-void
.end method
