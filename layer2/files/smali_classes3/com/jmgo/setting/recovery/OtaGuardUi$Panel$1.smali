.class Lcom/jmgo/setting/recovery/OtaGuardUi$Panel$1;
.super Ljava/lang/Object;
.source "OtaGuardUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 14
    iput-object p1, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel$1;->this$0:Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 14
    iget-object v0, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel$1;->this$0:Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->refresh()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel$1;->this$0:Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel$1;->this$0:Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
