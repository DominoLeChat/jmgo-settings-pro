.class Lcom/jmgo/setting/permissions/PermissionsPage$6;
.super Ljava/lang/Object;
.source "PermissionsPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/permissions/PermissionsPage;->buildPermissions(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$row:Lcom/jmgo/setting/widget/ConfigItem;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/lang/String;Lcom/jmgo/setting/widget/ConfigItem;)V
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

    .line 211
    iput-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$6;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    iput-object p2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$6;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/jmgo/setting/permissions/PermissionsPage$6;->val$row:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 214
    iget-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$6;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$6;->val$key:Ljava/lang/String;

    iget-object v1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$6;->val$row:Lcom/jmgo/setting/widget/ConfigItem;

    iget-object v2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$6;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-static {v2}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$100(Lcom/jmgo/setting/permissions/PermissionsPage;)Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lcom/jmgo/setting/permissions/PermissionsPage$6;->val$key:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-static {p1, v0, v1, v2}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$200(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/lang/String;Lcom/jmgo/setting/widget/ConfigItem;Ljava/lang/Integer;)V

    .line 215
    iget-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$6;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$6;->val$key:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$000(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/lang/String;)V

    .line 216
    return-void
.end method
