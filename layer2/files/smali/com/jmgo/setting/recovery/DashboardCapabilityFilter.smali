.class public final Lcom/jmgo/setting/recovery/DashboardCapabilityFilter;
.super Ljava/lang/Object;
.source "DashboardCapabilityFilter.java"


# direct methods
.method public static removeUnsupported(Landroid/content/Context;Ljava/util/List;)V
    .locals 4

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "jmgo.intent.action.PRODUCT_SUGGESTIONS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/high16 v2, 0x10000

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/ActionConst;->PRODUCT_SUGGESTION:Lcom/jmgo/setting/ActionConst;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    const-string v0, "DashboardCapability"

    const-string v1, "Product suggestions handler unavailable; card hidden"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
