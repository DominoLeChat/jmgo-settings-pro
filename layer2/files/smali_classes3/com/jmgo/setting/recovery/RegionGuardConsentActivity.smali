.class public final Lcom/jmgo/setting/recovery/RegionGuardConsentActivity;
.super Landroid/app/Activity;
.source "RegionGuardConsentActivity.java"


# static fields
.field static final REQUEST:I = 0xefd


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private complete(Z)V
    .locals 0

    .line 17
    if-eqz p1, :cond_0

    invoke-static {p0}, Landroid/net/VpnService;->prepare(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_0

    .line 18
    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->enable(Landroid/content/Context;Z)V

    .line 19
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->start(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->enable(Landroid/content/Context;Z)V

    .line 21
    :cond_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/RegionGuardConsentActivity;->finish()V

    .line 22
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 24
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 25
    const/16 p3, 0xefd

    if-ne p1, p3, :cond_1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardConsentActivity;->complete(Z)V

    .line 26
    :cond_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 9
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 10
    if-eqz p1, :cond_0

    return-void

    .line 12
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/net/VpnService;->prepare(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object p1

    .line 13
    if-nez p1, :cond_1

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardConsentActivity;->complete(Z)V

    goto :goto_0

    :cond_1
    const/16 v0, 0xefd

    invoke-virtual {p0, p1, v0}, Lcom/jmgo/setting/recovery/RegionGuardConsentActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 14
    :goto_0
    goto :goto_1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->error:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/RegionGuardConsentActivity;->finish()V

    .line 15
    :goto_1
    return-void
.end method
