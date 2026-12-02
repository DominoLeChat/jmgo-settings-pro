.class public final synthetic Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/Object;

.field public final synthetic f$2:[Z

.field public final synthetic f$3:Z

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/Object;[ZZZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda26;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda26;->f$1:Ljava/lang/Object;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda26;->f$2:[Z

    iput-boolean p4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda26;->f$3:Z

    iput-boolean p5, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda26;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda26;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda26;->f$1:Ljava/lang/Object;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda26;->f$2:[Z

    iget-boolean v3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda26;->f$3:Z

    iget-boolean v4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda26;->f$4:Z

    invoke-static {v0, v1, v2, v3, v4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->lambda$addAiNightToggle$37(Landroid/content/Context;Ljava/lang/Object;[ZZZ)V

    return-void
.end method
