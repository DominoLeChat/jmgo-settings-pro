.class public final synthetic Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/content/SharedPreferences;

.field public final synthetic f$4:[Z

.field public final synthetic f$5:[I

.field public final synthetic f$6:[Z


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;IILandroid/content/SharedPreferences;[Z[I[Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iput p2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;->f$1:I

    iput p3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;->f$2:I

    iput-object p4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;->f$3:Landroid/content/SharedPreferences;

    iput-object p5, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;->f$4:[Z

    iput-object p6, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;->f$5:[I

    iput-object p7, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;->f$6:[Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iget v1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;->f$1:I

    iget v2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;->f$2:I

    iget-object v3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;->f$3:Landroid/content/SharedPreferences;

    iget-object v4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;->f$4:[Z

    iget-object v5, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;->f$5:[I

    iget-object v6, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;->f$6:[Z

    invoke-static/range {v0 .. v6}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->lambda$run$1(Landroid/content/Context;IILandroid/content/SharedPreferences;[Z[I[Z)V

    return-void
.end method
