.class Lcom/jmgo/setting/permissions/PermissionsPage$9$1;
.super Ljava/lang/Object;
.source "PermissionsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/permissions/PermissionsPage$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jmgo/setting/permissions/PermissionsPage$9;

.field final synthetic val$state:Ljava/util/Map;

.field final synthetic val$success:Z


# direct methods
.method constructor <init>(Lcom/jmgo/setting/permissions/PermissionsPage$9;ZLjava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 326
    iput-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$9;

    iput-boolean p2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->val$success:Z

    iput-object p3, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->val$state:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 328
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$9;

    iget-object v0, v0, Lcom/jmgo/setting/permissions/PermissionsPage$9;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$902(Lcom/jmgo/setting/permissions/PermissionsPage;Z)Z

    .line 329
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$9;

    iget-object v0, v0, Lcom/jmgo/setting/permissions/PermissionsPage$9;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-static {v0}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$400(Lcom/jmgo/setting/permissions/PermissionsPage;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 330
    :cond_0
    iget-boolean v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->val$success:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$9;

    iget-object v0, v0, Lcom/jmgo/setting/permissions/PermissionsPage$9;->val$key:Ljava/lang/String;

    if-nez v0, :cond_1

    const-string v0, "app_permissions_done"

    goto :goto_0

    :cond_1
    const-string v0, "app_permissions_changed"

    goto :goto_0

    .line 331
    :cond_2
    const-string v0, "app_permissions_failed"

    .line 332
    :goto_0
    iget-object v1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$9;

    iget-object v1, v1, Lcom/jmgo/setting/permissions/PermissionsPage$9;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-static {v1}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$1000(Lcom/jmgo/setting/permissions/PermissionsPage;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v1

    iget-object v2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$9;

    iget-object v2, v2, Lcom/jmgo/setting/permissions/PermissionsPage$9;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-virtual {v2}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "app_permissions_apply_hint"

    invoke-static {v2, v3}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setMSubTitleString(Ljava/lang/String;)V

    .line 333
    iget-object v1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->val$state:Ljava/util/Map;

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$9;

    iget-object v1, v1, Lcom/jmgo/setting/permissions/PermissionsPage$9;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-static {v1}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$700(Lcom/jmgo/setting/permissions/PermissionsPage;)V

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$9;

    iget-object v1, v1, Lcom/jmgo/setting/permissions/PermissionsPage$9;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    iget-object v2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->val$state:Ljava/util/Map;

    invoke-static {v1, v2}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$800(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/util/Map;)V

    .line 334
    :goto_1
    iget-object v1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$9;

    iget-object v1, v1, Lcom/jmgo/setting/permissions/PermissionsPage$9;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-static {v1}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$500(Lcom/jmgo/setting/permissions/PermissionsPage;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$9;

    iget-object v1, v1, Lcom/jmgo/setting/permissions/PermissionsPage$9;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-virtual {v1}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;->this$1:Lcom/jmgo/setting/permissions/PermissionsPage$9;

    iget-object v2, v2, Lcom/jmgo/setting/permissions/PermissionsPage$9;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-virtual {v2}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 335
    :cond_4
    return-void
.end method
