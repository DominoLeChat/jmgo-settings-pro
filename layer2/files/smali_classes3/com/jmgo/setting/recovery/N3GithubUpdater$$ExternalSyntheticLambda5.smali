.class public final synthetic Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;

.field public final synthetic f$2:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda5;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda5;->f$1:Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda5;->f$2:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda5;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda5;->f$1:Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda5;->f$2:Landroid/view/View;

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->lambda$downloadAndInstall$7(Landroid/content/Context;Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;Landroid/view/View;)V

    return-void
.end method
