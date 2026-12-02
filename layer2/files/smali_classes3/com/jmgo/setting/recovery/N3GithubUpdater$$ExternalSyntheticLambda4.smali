.class public final synthetic Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/view/View;

.field public final synthetic f$1:Ljava/lang/Throwable;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;Ljava/lang/Throwable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda4;->f$0:Landroid/view/View;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda4;->f$0:Landroid/view/View;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Throwable;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->lambda$checkForUpdate$3(Landroid/view/View;Ljava/lang/Throwable;)V

    return-void
.end method
