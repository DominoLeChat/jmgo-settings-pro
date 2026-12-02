.class public final synthetic Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:J

.field public final synthetic f$6:Z


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/String;IIIJZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;->f$2:I

    iput p4, p0, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;->f$3:I

    iput p5, p0, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;->f$4:I

    iput-wide p6, p0, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;->f$5:J

    iput-boolean p8, p0, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;->f$6:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;->f$2:I

    iget v3, p0, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;->f$3:I

    iget v4, p0, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;->f$4:I

    iget-wide v5, p0, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;->f$5:J

    iget-boolean v7, p0, Lcom/jmgo/setting/recovery/SerialLightController$$ExternalSyntheticLambda0;->f$6:Z

    invoke-static/range {v0 .. v7}, Lcom/jmgo/setting/recovery/SerialLightController;->lambda$next$3(Landroid/content/Context;Ljava/lang/String;IIIJZ)V

    return-void
.end method
