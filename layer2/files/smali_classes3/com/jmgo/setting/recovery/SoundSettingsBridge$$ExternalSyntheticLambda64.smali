.class public final synthetic Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Z

.field public final synthetic f$2:[I

.field public final synthetic f$3:Landroid/content/Context;

.field public final synthetic f$4:[Landroid/widget/TextView;

.field public final synthetic f$5:[Ljava/lang/String;

.field public final synthetic f$6:I

.field public final synthetic f$7:I


# direct methods
.method public synthetic constructor <init>([ZZ[ILandroid/content/Context;[Landroid/widget/TextView;[Ljava/lang/String;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$0:[Z

    iput-boolean p2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$1:Z

    iput-object p3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$2:[I

    iput-object p4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$3:Landroid/content/Context;

    iput-object p5, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$4:[Landroid/widget/TextView;

    iput-object p6, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$5:[Ljava/lang/String;

    iput p7, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$6:I

    iput p8, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$7:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$0:[Z

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$1:Z

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$2:[I

    iget-object v3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$3:Landroid/content/Context;

    iget-object v4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$4:[Landroid/widget/TextView;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$5:[Ljava/lang/String;

    iget v6, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$6:I

    iget v7, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;->f$7:I

    invoke-static/range {v0 .. v7}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->lambda$showAiDialogue$28([ZZ[ILandroid/content/Context;[Landroid/widget/TextView;[Ljava/lang/String;II)V

    return-void
.end method
