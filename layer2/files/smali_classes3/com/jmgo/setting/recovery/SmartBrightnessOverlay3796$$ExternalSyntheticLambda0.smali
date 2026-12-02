.class public final synthetic Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:Z


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;IIIIZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput p2, p0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda0;->f$1:I

    iput p3, p0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda0;->f$2:I

    iput p4, p0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda0;->f$3:I

    iput p5, p0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda0;->f$4:I

    iput-boolean p6, p0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda0;->f$5:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget v1, p0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda0;->f$1:I

    iget v2, p0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda0;->f$2:I

    iget v3, p0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda0;->f$3:I

    iget v4, p0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda0;->f$4:I

    iget-boolean v5, p0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda0;->f$5:Z

    invoke-static/range {v0 .. v5}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->lambda$show$0(Landroid/content/Context;IIIIZ)V

    return-void
.end method
