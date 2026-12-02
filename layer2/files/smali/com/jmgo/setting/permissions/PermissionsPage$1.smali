.class Lcom/jmgo/setting/permissions/PermissionsPage$1;
.super Ljava/lang/Object;
.source "PermissionsPage.java"

# interfaces
.implements Lcom/jmgo/setting/widget/ConfigItem$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/permissions/PermissionsPage;->addEntry(Lcom/jmgo/setting/module/ModuleView;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$parent:Lcom/jmgo/setting/module/ModuleView;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/ModuleView;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 112
    iput-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage$1;->val$parent:Lcom/jmgo/setting/module/ModuleView;

    iput-object p2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public action(Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 4

    .line 114
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage$1;->val$parent:Lcom/jmgo/setting/module/ModuleView;

    new-instance v1, Lcom/jmgo/setting/permissions/PermissionsPage;

    iget-object v2, p0, Lcom/jmgo/setting/permissions/PermissionsPage$1;->val$context:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v3}, Lcom/jmgo/setting/permissions/PermissionsPage;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const v2, 0x7f0a06f5

    invoke-static {v0, p1, v1, v2}, Lcom/jmgo/setting/recovery/CustomMenuNavigation;->openSecondLevel(Lcom/jmgo/setting/module/ModuleView;Lcom/jmgo/setting/widget/ConfigItem;Lcom/jmgo/setting/module/ModuleView;I)V

    .line 116
    return-void
.end method
