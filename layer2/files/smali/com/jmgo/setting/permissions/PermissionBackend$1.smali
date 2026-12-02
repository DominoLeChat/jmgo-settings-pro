.class Lcom/jmgo/setting/permissions/PermissionBackend$1;
.super Ljava/lang/Object;
.source "PermissionBackend.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/permissions/PermissionBackend;->setAccess(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$connected:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$remote:[Lcom/jmgo/systemapi/ISettings;


# direct methods
.method constructor <init>([Lcom/jmgo/systemapi/ISettings;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 108
    iput-object p1, p0, Lcom/jmgo/setting/permissions/PermissionBackend$1;->val$remote:[Lcom/jmgo/systemapi/ISettings;

    iput-object p2, p0, Lcom/jmgo/setting/permissions/PermissionBackend$1;->val$connected:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBindingDied(Landroid/content/ComponentName;)V
    .locals 0

    .line 115
    iget-object p1, p0, Lcom/jmgo/setting/permissions/PermissionBackend$1;->val$connected:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onNullBinding(Landroid/content/ComponentName;)V
    .locals 0

    .line 114
    iget-object p1, p0, Lcom/jmgo/setting/permissions/PermissionBackend$1;->val$connected:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    .line 110
    iget-object p1, p0, Lcom/jmgo/setting/permissions/PermissionBackend$1;->val$remote:[Lcom/jmgo/systemapi/ISettings;

    const/4 v0, 0x0

    invoke-static {p2}, Lcom/jmgo/systemapi/ISettings$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/systemapi/ISettings;

    move-result-object p2

    aput-object p2, p1, v0

    .line 111
    iget-object p1, p0, Lcom/jmgo/setting/permissions/PermissionBackend$1;->val$connected:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 112
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2

    .line 113
    iget-object p1, p0, Lcom/jmgo/setting/permissions/PermissionBackend$1;->val$remote:[Lcom/jmgo/systemapi/ISettings;

    const/4 v0, 0x0

    const/4 v1, 0x0

    aput-object v1, p1, v0

    return-void
.end method
