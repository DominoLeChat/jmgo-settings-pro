.class Lcom/jmgo/setting/recovery/SoundOutputVisibility$1;
.super Landroid/media/AudioDeviceCallback;
.source "SoundOutputVisibility.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/SoundOutputVisibility;->bind(Landroid/content/Context;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundOutputVisibility$1;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Landroid/media/AudioDeviceCallback;-><init>()V

    return-void
.end method

.method static synthetic lambda$onAudioDevicesAdded$0(Landroid/content/Context;)V
    .locals 0

    .line 75
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->access$100(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$onAudioDevicesRemoved$1(Landroid/content/Context;)V
    .locals 0

    .line 78
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->access$100(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V
    .locals 2

    .line 75
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->access$000()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundOutputVisibility$1;->val$app:Landroid/content/Context;

    new-instance v1, Lcom/jmgo/setting/recovery/SoundOutputVisibility$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/jmgo/setting/recovery/SoundOutputVisibility$1$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 76
    return-void
.end method

.method public onAudioDevicesRemoved([Landroid/media/AudioDeviceInfo;)V
    .locals 2

    .line 78
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->access$000()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundOutputVisibility$1;->val$app:Landroid/content/Context;

    new-instance v1, Lcom/jmgo/setting/recovery/SoundOutputVisibility$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/jmgo/setting/recovery/SoundOutputVisibility$1$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 79
    return-void
.end method
