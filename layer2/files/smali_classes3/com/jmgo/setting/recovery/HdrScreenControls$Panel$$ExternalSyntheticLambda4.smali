.class public final synthetic Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;

.field public final synthetic f$1:Z

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;ZI)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda4;->f$0:Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;

    iput-boolean p2, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda4;->f$1:Z

    iput p3, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda4;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda4;->f$0:Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda4;->f$1:Z

    iget v2, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda4;->f$2:I

    invoke-virtual {v0, v1, v2}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->lambda$change$4$com-jmgo-setting-recovery-HdrScreenControls$Panel(ZI)V

    return-void
.end method
