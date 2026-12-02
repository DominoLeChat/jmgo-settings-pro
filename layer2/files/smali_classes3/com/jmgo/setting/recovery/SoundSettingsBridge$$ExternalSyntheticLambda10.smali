.class public final synthetic Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda10;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda10;->f$1:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda10;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda10;->f$1:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->lambda$attachAudioPage$68(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    return-void
.end method
