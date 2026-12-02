.class Lcom/jmgo/setting/permissions/PermissionsPage$7;
.super Ljava/lang/Object;
.source "PermissionsPage.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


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

    .line 218
    iput-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$7;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    iput-object p2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$7;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 220
    const/16 p1, 0x16

    if-eq p2, p1, :cond_0

    const/16 p1, 0x17

    if-eq p2, p1, :cond_0

    const/16 p1, 0x42

    if-eq p2, p1, :cond_0

    .line 221
    const/4 p1, 0x0

    return p1

    .line 222
    :cond_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$7;->this$0:Lcom/jmgo/setting/permissions/PermissionsPage;

    iget-object p2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$7;->val$key:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/jmgo/setting/permissions/PermissionsPage;->access$000(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/lang/String;)V

    .line 223
    :cond_1
    const/4 p1, 0x1

    return p1
.end method
