.class Lcom/jmgo/vendor/middleware/server/JmGOServiceManager$1;
.super Ljava/lang/Object;
.source "JmGOServiceManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->initService(Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

.field final synthetic val$iBinder:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;Landroid/os/IBinder;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager$1;->this$0:Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    iput-object p2, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager$1;->val$iBinder:Landroid/os/IBinder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .locals 2

    .line 83
    const-string v0, "@JmGOSystemServiceManager@"

    const-string v1, "hippo has died!!!"

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager$1;->this$0:Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->access$000(Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;->binderDied()V

    .line 85
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager$1;->val$iBinder:Landroid/os/IBinder;

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 86
    return-void
.end method
