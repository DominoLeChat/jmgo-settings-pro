.class public Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;
.super Ljava/lang/Object;
.source "JmGOLinkProperties.java"


# instance fields
.field private mLinkProperties:Landroid/net/LinkProperties;

.field private mNetwork:Landroid/net/Network;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->newInstance(Landroid/net/LinkProperties;)Landroid/net/LinkProperties;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    .line 38
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 28
    .local v0, "mConnectivityManager":Landroid/net/ConnectivityManager;
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mNetwork:Landroid/net/Network;

    .line 29
    if-eqz v1, :cond_0

    .line 30
    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    .line 32
    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/net/LinkProperties;)V
    .locals 1
    .param p1, "source"    # Landroid/net/LinkProperties;

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    invoke-static {p1}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->newInstance(Landroid/net/LinkProperties;)Landroid/net/LinkProperties;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    .line 46
    return-void
.end method

.method public constructor <init>(Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;)V
    .locals 1
    .param p1, "source"    # Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-virtual {p1}, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->getLinkProperties()Landroid/net/LinkProperties;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->newInstance(Landroid/net/LinkProperties;)Landroid/net/LinkProperties;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    .line 42
    return-void
.end method


# virtual methods
.method public addDns(Ljava/net/InetAddress;)V
    .locals 1
    .param p1, "dns"    # Ljava/net/InetAddress;

    .line 137
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {v0, p1}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->addDnsServer(Landroid/net/LinkProperties;Ljava/net/InetAddress;)V

    .line 138
    return-void
.end method

.method public addLinkAddress(Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;)Z
    .locals 2
    .param p1, "address"    # Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;

    .line 76
    invoke-virtual {p1}, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {p1}, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->getNetworkPrefixLength()I

    move-result v1

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/hide/LinkAddressWrapper;->newInstance(Ljava/net/InetAddress;I)Landroid/net/LinkAddress;

    move-result-object v0

    .line 77
    .local v0, "linkAddress":Landroid/net/LinkAddress;
    iget-object v1, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {v1, v0}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->addLinkAddress(Landroid/net/LinkProperties;Landroid/net/LinkAddress;)Z

    move-result v1

    return v1
.end method

.method public addRoute(Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;)V
    .locals 2
    .param p1, "route"    # Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;

    .line 165
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {p1}, Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;->getRouteInfo()Landroid/net/RouteInfo;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->addRoute(Landroid/net/LinkProperties;Landroid/net/RouteInfo;)V

    .line 166
    return-void
.end method

.method public clear()V
    .locals 1

    .line 216
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->clear(Landroid/net/LinkProperties;)V

    .line 217
    return-void
.end method

.method public getAddresses()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->getAddresses(Landroid/net/LinkProperties;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getAllAddresses()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->getAllAddresses(Landroid/net/LinkProperties;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getAllLinkAddresses()Ljava/util/Collection;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;",
            ">;"
        }
    .end annotation

    .line 112
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->getAllLinkAddresses(Landroid/net/LinkProperties;)Ljava/util/List;

    move-result-object v0

    .line 113
    .local v0, "col":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/net/LinkAddress;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 114
    .local v1, "list":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;>;"
    if-nez v0, :cond_0

    .line 115
    const/4 v2, 0x0

    return-object v2

    .line 116
    :cond_0
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/LinkAddress;

    .line 117
    .local v3, "item":Landroid/net/LinkAddress;
    new-instance v4, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;

    invoke-direct {v4, v3}, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;-><init>(Landroid/net/LinkAddress;)V

    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 118
    .end local v3    # "item":Landroid/net/LinkAddress;
    goto :goto_0

    .line 119
    :cond_1
    return-object v1
.end method

.method public getAllRoutes()Ljava/util/Collection;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;",
            ">;"
        }
    .end annotation

    .line 182
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {v0}, Lcom/jmgo/middleware/hide/RouteInfoWrapper;->getAllRoutes(Landroid/net/LinkProperties;)Ljava/util/Collection;

    move-result-object v0

    .line 183
    .local v0, "co":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/net/RouteInfo;>;"
    if-eqz v0, :cond_1

    .line 184
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 185
    .local v1, "list":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;>;"
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/RouteInfo;

    .line 186
    .local v3, "item":Landroid/net/RouteInfo;
    new-instance v4, Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;

    invoke-direct {v4, v3}, Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;-><init>(Landroid/net/RouteInfo;)V

    .line 187
    .local v4, "jmgoRoute":Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;
    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 188
    .end local v3    # "item":Landroid/net/RouteInfo;
    .end local v4    # "jmgoRoute":Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;
    goto :goto_0

    .line 189
    :cond_0
    return-object v1

    .line 191
    .end local v1    # "list":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;>;"
    :cond_1
    const/4 v1, 0x0

    return-object v1
.end method

.method public getDnses()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 141
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getDnsServers()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getDomains()Ljava/lang/String;
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getDomains()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLinkAddresses()Ljava/util/Collection;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;",
            ">;"
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v0

    .line 102
    .local v0, "col":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/net/LinkAddress;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 103
    .local v1, "list":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;>;"
    if-nez v0, :cond_0

    .line 104
    const/4 v2, 0x0

    return-object v2

    .line 105
    :cond_0
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/LinkAddress;

    .line 106
    .local v3, "item":Landroid/net/LinkAddress;
    new-instance v4, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;

    invoke-direct {v4, v3}, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;-><init>(Landroid/net/LinkAddress;)V

    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 107
    .end local v3    # "item":Landroid/net/LinkAddress;
    goto :goto_0

    .line 108
    :cond_1
    return-object v1
.end method

.method public getLinkProperties()Landroid/net/LinkProperties;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    return-object v0
.end method

.method public getMtu()I
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->getMtu(Landroid/net/LinkProperties;)I

    move-result v0

    return v0
.end method

.method public getRoutes()Ljava/util/Collection;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;",
            ">;"
        }
    .end annotation

    .line 169
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object v0

    .line 170
    .local v0, "co":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/net/RouteInfo;>;"
    if-eqz v0, :cond_1

    .line 171
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 172
    .local v1, "list":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;>;"
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/RouteInfo;

    .line 173
    .local v3, "item":Landroid/net/RouteInfo;
    new-instance v4, Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;

    invoke-direct {v4, v3}, Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;-><init>(Landroid/net/RouteInfo;)V

    .line 174
    .local v4, "jmgoRoute":Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;
    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 175
    .end local v3    # "item":Landroid/net/RouteInfo;
    .end local v4    # "jmgoRoute":Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;
    goto :goto_0

    .line 176
    :cond_0
    return-object v1

    .line 178
    .end local v1    # "list":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;>;"
    :cond_1
    const/4 v1, 0x0

    return-object v1
.end method

.method public hasIPv4Address()Z
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->hasIPv4Address(Landroid/net/LinkProperties;)Z

    move-result v0

    return v0
.end method

.method public hasIPv6Address()Z
    .locals 1

    .line 226
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->hasGlobalIPv6Address(Landroid/net/LinkProperties;)Z

    move-result v0

    return v0
.end method

.method public removeLinkAddress(Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;)Z
    .locals 6
    .param p1, "toRemove"    # Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;

    .line 82
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v0

    .line 83
    .local v0, "col":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/net/LinkAddress;>;"
    const/4 v1, 0x0

    .line 84
    .local v1, "remove":Landroid/net/LinkAddress;
    if-eqz v0, :cond_2

    .line 85
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/LinkAddress;

    .line 86
    .local v3, "item":Landroid/net/LinkAddress;
    invoke-virtual {p1}, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    invoke-virtual {v3}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 87
    invoke-virtual {p1}, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->getNetworkPrefixLength()I

    move-result v4

    invoke-static {v3}, Lcom/jmgo/vendor/middleware/hide/LinkAddressWrapper;->getNetworkPrefixLength(Landroid/net/LinkAddress;)I

    move-result v5

    if-ne v4, v5, :cond_0

    .line 88
    move-object v1, v3

    .line 89
    goto :goto_1

    .line 91
    .end local v3    # "item":Landroid/net/LinkAddress;
    :cond_0
    goto :goto_0

    .line 92
    :cond_1
    :goto_1
    if-eqz v1, :cond_2

    .line 94
    iget-object v2, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->removeLinkAddress(Landroid/net/LinkProperties;Landroid/net/LinkAddress;)V

    .line 97
    :cond_2
    const/4 v2, 0x0

    return v2
.end method

.method public setDomains(Ljava/lang/String;)V
    .locals 1
    .param p1, "domains"    # Ljava/lang/String;

    .line 150
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {v0, p1}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->setDomains(Landroid/net/LinkProperties;Ljava/lang/String;)V

    .line 151
    return-void
.end method

.method public setLinkAddresses(Ljava/util/Collection;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;",
            ">;)V"
        }
    .end annotation

    .line 123
    .local p1, "addresses":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;>;"
    if-nez p1, :cond_0

    .line 124
    return-void

    .line 125
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 126
    .local v0, "col":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/net/LinkAddress;>;"
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;

    .line 128
    .local v2, "item":Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;
    invoke-virtual {v2}, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v2}, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->getNetworkPrefixLength()I

    move-result v4

    invoke-static {v3, v4}, Lcom/jmgo/vendor/middleware/hide/LinkAddressWrapper;->newInstance(Ljava/net/InetAddress;I)Landroid/net/LinkAddress;

    move-result-object v3

    .line 129
    .local v3, "linkAddress":Landroid/net/LinkAddress;
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 130
    .end local v2    # "item":Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;
    .end local v3    # "linkAddress":Landroid/net/LinkAddress;
    goto :goto_0

    .line 132
    :cond_1
    iget-object v1, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {v1, v0}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->setLinkAddresses(Landroid/net/LinkProperties;Ljava/util/Collection;)V

    .line 133
    return-void
.end method

.method public setMtu(I)V
    .locals 1
    .param p1, "mtu"    # I

    .line 155
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {v0, p1}, Lcom/jmgo/vendor/middleware/hide/LinkPropertiesWrapper;->setMtu(Landroid/net/LinkProperties;I)V

    .line 156
    return-void
.end method
