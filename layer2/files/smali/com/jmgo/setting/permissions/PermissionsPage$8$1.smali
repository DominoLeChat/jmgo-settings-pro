.class Lcom/jmgo/setting/permissions/PermissionsPage$8$1;
.super Ljava/lang/Object;
.source "PermissionsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/permissions/PermissionsPage$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jmgo/setting/permissions/PermissionsPage$8;

.field final synthetic val$state:Ljava/util/Map;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/permissions/PermissionsPage$8;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 252
    iput-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$8$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$8;

    iput-object p2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$8$1;->val$state:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 254
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$8$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$8;

    iget-object v0, v0, Lcom/jmgo/setting/permissions/PermissionsPage$8;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-static {v0}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$400(Lcom/jmgo/setting/permissions/PermissionsPage;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$8$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$8;

    iget-object v0, v0, Lcom/jmgo/setting/permissions/PermissionsPage$8;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-static {v0}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$500(Lcom/jmgo/setting/permissions/PermissionsPage;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$8$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$8;

    iget v0, v0, Lcom/jmgo/setting/permissions/PermissionsPage$8;->val$ticket:I

    iget-object v1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$8$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$8;

    iget-object v1, v1, Lcom/jmgo/setting/permissions/PermissionsPage$8;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-static {v1}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$600(Lcom/jmgo/setting/permissions/PermissionsPage;)I

    move-result v1

    if-eq v0, v1, :cond_0

    goto :goto_1

    .line 255
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$8$1;->val$state:Ljava/util/Map;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$8$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$8;

    iget-object v0, v0, Lcom/jmgo/setting/permissions/PermissionsPage$8;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-static {v0}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$700(Lcom/jmgo/setting/permissions/PermissionsPage;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$8$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$8;

    iget-object v0, v0, Lcom/jmgo/setting/permissions/PermissionsPage$8;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    iget-object v1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$8$1;->val$state:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$800(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/util/Map;)V

    .line 256
    :goto_0
    return-void

    .line 254
    :cond_2
    :goto_1
    return-void
.end method
