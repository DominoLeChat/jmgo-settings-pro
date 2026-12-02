.class Lcom/jmgo/setting/permissions/PermissionsPage$9;
.super Ljava/lang/Object;
.source "PermissionsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/permissions/PermissionsPage;->change(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

.field final synthetic val$allow:Z

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$keys:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/util/List;ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 311
    iput-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    iput-object p2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9;->val$keys:Ljava/util/List;

    iput-boolean p3, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9;->val$allow:Z

    iput-object p4, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 313
    nop

    .line 314
    nop

    .line 315
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-virtual {v2}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-static {v3}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$300(Lcom/jmgo/setting/permissions/PermissionsPage;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9;->val$keys:Ljava/util/List;

    iget-boolean v5, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9;->val$allow:Z

    invoke-static {v2, v3, v4, v5}, Lcom/jmgo/setting/permissions/PermissionBackend;->setAccess(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 316
    move v2, v1

    goto :goto_0

    :catch_0
    move-exception v2

    const-string v3, "JMGOAppPermissions"

    const-string v4, "Permission change failed"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v2, v0

    .line 317
    :goto_0
    const/4 v3, 0x0

    :try_start_1
    iget-object v4, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-virtual {v4}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-static {v5}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$300(Lcom/jmgo/setting/permissions/PermissionsPage;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/jmgo/setting/permissions/PermissionBackend;->snapshot(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 318
    goto :goto_1

    :catch_1
    move-exception v2

    move v2, v0

    move-object v4, v3

    .line 319
    :goto_1
    if-nez v2, :cond_0

    if-eqz v4, :cond_0

    goto :goto_2

    :cond_0
    move v0, v1

    .line 320
    :goto_2
    iget-object v2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9;->val$keys:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 321
    if-nez v4, :cond_1

    move-object v5, v3

    goto :goto_4

    :cond_1
    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 322
    :goto_4
    if-eqz v5, :cond_3

    iget-boolean v6, p0, Lcom/jmgo/setting/permissions/PermissionsPage$9;->val$allow:Z

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-eqz v6, :cond_2

    invoke-static {v5}, Lcom/jmgo/setting/permissions/PermissionBackend;->allowed(I)Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_5

    :cond_2
    if-eqz v5, :cond_4

    :cond_3
    :goto_5
    move v0, v1

    .line 323
    :cond_4
    goto :goto_3

    .line 324
    :cond_5
    nop

    .line 325
    nop

    .line 326
    sget-object v1, Lcom/jmgo/setting/permissions/PermissionBackend;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;

    invoke-direct {v2, p0, v0, v4}, Lcom/jmgo/setting/permissions/PermissionsPage$9$1;-><init>(Lcom/jmgo/setting/permissions/PermissionsPage$9;ZLjava/util/Map;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 337
    return-void
.end method
