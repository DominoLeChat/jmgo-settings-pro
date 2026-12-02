.class Lcom/jmgo/setting/permissions/PermissionsPage$8;
.super Ljava/lang/Object;
.source "PermissionsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/permissions/PermissionsPage;->refresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

.field final synthetic val$ticket:I


# direct methods
.method constructor <init>(Lcom/jmgo/setting/permissions/PermissionsPage;I)V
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

    .line 246
    iput-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$8;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    iput p2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$8;->val$ticket:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 248
    nop

    .line 249
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$8;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-virtual {v0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$8;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-static {v1}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$300(Lcom/jmgo/setting/permissions/PermissionsPage;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jmgo/setting/permissions/PermissionBackend;->snapshot(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 250
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "JMGOAppPermissions"

    const-string v2, "Snapshot failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 251
    :goto_0
    nop

    .line 252
    sget-object v1, Lcom/jmgo/setting/permissions/PermissionBackend;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/permissions/PermissionsPage$8$1;

    invoke-direct {v2, p0, v0}, Lcom/jmgo/setting/permissions/PermissionsPage$8$1;-><init>(Lcom/jmgo/setting/permissions/PermissionsPage$8;Ljava/util/Map;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 258
    return-void
.end method
