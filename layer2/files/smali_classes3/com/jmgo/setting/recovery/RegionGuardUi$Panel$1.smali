.class Lcom/jmgo/setting/recovery/RegionGuardUi$Panel$1;
.super Ljava/lang/Object;
.source "RegionGuardUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 18
    iput-object p1, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel$1;->this$0:Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 18
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel$1;->this$0:Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->refresh()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel$1;->this$0:Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel$1;->this$0:Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
