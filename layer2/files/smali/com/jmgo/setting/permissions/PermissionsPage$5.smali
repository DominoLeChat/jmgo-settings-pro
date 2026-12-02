.class Lcom/jmgo/setting/permissions/PermissionsPage$5;
.super Ljava/lang/Object;
.source "PermissionsPage.java"

# interfaces
.implements Lcom/jmgo/setting/widget/ConfigItem$ActionListener;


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


# direct methods
.method constructor <init>(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/lang/String;)V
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

    .line 199
    iput-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$5;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    iput-object p2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$5;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public action(Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 1

    .line 200
    iget-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$5;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$5;->val$key:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$000(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/lang/String;)V

    return-void
.end method
