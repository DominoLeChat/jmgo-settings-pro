.class Lcom/jmgo/setting/permissions/PermissionsPage$2;
.super Ljava/lang/Object;
.source "PermissionsPage.java"

# interfaces
.implements Lcom/jmgo/setting/widget/ConfigItem$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/permissions/PermissionsPage;->buildApps(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

.field final synthetic val$app:Landroid/content/pm/ApplicationInfo;

.field final synthetic val$appLabel:Ljava/lang/String;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$rowId:I


# direct methods
.method constructor <init>(Lcom/jmgo/setting/permissions/PermissionsPage;Landroid/content/Context;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 169
    iput-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$2;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    iput-object p2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$2;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/jmgo/setting/permissions/PermissionsPage$2;->val$app:Landroid/content/pm/ApplicationInfo;

    iput-object p4, p0, Lcom/jmgo/setting/permissions/PermissionsPage$2;->val$appLabel:Ljava/lang/String;

    iput p5, p0, Lcom/jmgo/setting/permissions/PermissionsPage$2;->val$rowId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public action(Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 5

    .line 171
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$2;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    new-instance v1, Lcom/jmgo/setting/permissions/PermissionsPage;

    iget-object v2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$2;->val$context:Landroid/content/Context;

    iget-object v3, p0, Lcom/jmgo/setting/permissions/PermissionsPage$2;->val$app:Landroid/content/pm/ApplicationInfo;

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v4, p0, Lcom/jmgo/setting/permissions/PermissionsPage$2;->val$appLabel:Ljava/lang/String;

    invoke-direct {v1, v2, v3, v4}, Lcom/jmgo/setting/permissions/PermissionsPage;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget v2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$2;->val$rowId:I

    invoke-static {v0, p1, v1, v2}, Lcom/jmgo/setting/recovery/CustomMenuNavigation;->openThirdLevel(Lcom/jmgo/setting/module/ModuleView;Lcom/jmgo/setting/widget/ConfigItem;Lcom/jmgo/setting/module/ModuleView;I)V

    .line 173
    return-void
.end method
