.class public final synthetic Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jmgo/setting/recovery/SoundEqVerticalBand$ChangeListener;


# instance fields
.field public final synthetic f$0:[I

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>([IILandroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda42;->f$0:[I

    iput p2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda42;->f$1:I

    iput-object p3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda42;->f$2:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onChange(I)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda42;->f$0:[I

    iget v1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda42;->f$1:I

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda42;->f$2:Landroid/content/Context;

    invoke-static {v0, v1, v2, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->lambda$showEq$8([IILandroid/content/Context;I)Z

    move-result p1

    return p1
.end method
