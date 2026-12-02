.class public Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;
.super Ljava/lang/Object;
.source "LinkPropertiesWrapper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addDnsServer(Landroid/net/LinkProperties;Ljava/net/InetAddress;)V
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Landroid/net/LinkProperties;->addDnsServer(Ljava/net/InetAddress;)Z

    .line 30
    return-void
.end method

.method public static addLinkAddress(Landroid/net/LinkProperties;Landroid/net/LinkAddress;)Z
    .locals 0

    .line 21
    invoke-virtual {p0, p1}, Landroid/net/LinkProperties;->addLinkAddress(Landroid/net/LinkAddress;)Z

    move-result p0

    return p0
.end method

.method public static addRoute(Landroid/net/LinkProperties;Landroid/net/RouteInfo;)V
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Landroid/net/LinkProperties;->addRoute(Landroid/net/RouteInfo;)Z

    .line 26
    return-void
.end method

.method public static clear(Landroid/net/LinkProperties;)V
    .locals 0

    .line 45
    invoke-virtual {p0}, Landroid/net/LinkProperties;->clear()V

    .line 46
    return-void
.end method

.method public static getAddresses(Landroid/net/LinkProperties;)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/LinkProperties;",
            ")",
            "Ljava/util/Collection<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 73
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getAddresses()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getAllLinkAddresses(Landroid/net/LinkProperties;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/LinkProperties;",
            ")",
            "Ljava/util/List<",
            "Landroid/net/LinkAddress;",
            ">;"
        }
    .end annotation

    .line 33
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getAllLinkAddresses()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getMtu(Landroid/net/LinkProperties;)I
    .locals 0

    .line 49
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getMtu()I

    move-result p0

    return p0
.end method

.method public static newInstance(Landroid/net/LinkProperties;)Landroid/net/LinkProperties;
    .locals 1

    .line 14
    if-eqz p0, :cond_0

    .line 15
    new-instance v0, Landroid/net/LinkProperties;

    invoke-direct {v0, p0}, Landroid/net/LinkProperties;-><init>(Landroid/net/LinkProperties;)V

    return-object v0

    .line 17
    :cond_0
    new-instance p0, Landroid/net/LinkProperties;

    invoke-direct {p0}, Landroid/net/LinkProperties;-><init>()V

    return-object p0
.end method

.method public static removeLinkAddress(Landroid/net/LinkProperties;Landroid/net/LinkAddress;)V
    .locals 0

    .line 65
    invoke-virtual {p0, p1}, Landroid/net/LinkProperties;->removeLinkAddress(Landroid/net/LinkAddress;)Z

    .line 66
    return-void
.end method

.method public static setDomains(Landroid/net/LinkProperties;Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-virtual {p0, p1}, Landroid/net/LinkProperties;->setDomains(Ljava/lang/String;)V

    .line 58
    return-void
.end method

.method public static setLinkAddresses(Landroid/net/LinkProperties;Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/LinkProperties;",
            "Ljava/util/Collection<",
            "Landroid/net/LinkAddress;",
            ">;)V"
        }
    .end annotation

    .line 61
    invoke-virtual {p0, p1}, Landroid/net/LinkProperties;->setLinkAddresses(Ljava/util/Collection;)V

    .line 62
    return-void
.end method

.method public static setMtu(Landroid/net/LinkProperties;I)V
    .locals 0

    .line 53
    invoke-virtual {p0, p1}, Landroid/net/LinkProperties;->setMtu(I)V

    .line 54
    return-void
.end method
