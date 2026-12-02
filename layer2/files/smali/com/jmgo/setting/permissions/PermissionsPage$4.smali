.class Lcom/jmgo/setting/permissions/PermissionsPage$4;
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


# direct methods
.method constructor <init>(Lcom/jmgo/setting/permissions/PermissionsPage;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 189
    iput-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$4;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public action(Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 1

    .line 189
    iget-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$4;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$000(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/lang/String;)V

    return-void
.end method
