.class public Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;
.super Ljava/lang/Object;
.source "JmGORouteInfo.java"


# instance fields
.field private mRouteInfo:Landroid/net/RouteInfo;


# direct methods
.method public constructor <init>(Landroid/net/RouteInfo;)V
    .locals 0
    .param p1, "routeInfo"    # Landroid/net/RouteInfo;

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;->mRouteInfo:Landroid/net/RouteInfo;

    .line 21
    return-void
.end method

.method public constructor <init>(Ljava/net/InetAddress;)V
    .locals 1
    .param p1, "gateway"    # Ljava/net/InetAddress;

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    invoke-static {p1}, Lcom/jmgo/middleware/hide/RouteInfoWrapper;->newInstance(Ljava/net/InetAddress;)Landroid/net/RouteInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;->mRouteInfo:Landroid/net/RouteInfo;

    .line 16
    return-void
.end method


# virtual methods
.method public getGateway()Ljava/net/InetAddress;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;->mRouteInfo:Landroid/net/RouteInfo;

    invoke-virtual {v0}, Landroid/net/RouteInfo;->getGateway()Ljava/net/InetAddress;

    move-result-object v0

    return-object v0
.end method

.method public getRouteInfo()Landroid/net/RouteInfo;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;->mRouteInfo:Landroid/net/RouteInfo;

    return-object v0
.end method

.method public hasGateway()Z
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;->mRouteInfo:Landroid/net/RouteInfo;

    invoke-static {v0}, Lcom/jmgo/middleware/hide/RouteInfoWrapper;->hasGateway(Landroid/net/RouteInfo;)Z

    move-result v0

    return v0
.end method

.method public isDefaultRoute()Z
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;->mRouteInfo:Landroid/net/RouteInfo;

    invoke-virtual {v0}, Landroid/net/RouteInfo;->isDefaultRoute()Z

    move-result v0

    return v0
.end method

.method public isHostRoute()Z
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGORouteInfo;->mRouteInfo:Landroid/net/RouteInfo;

    invoke-static {v0}, Lcom/jmgo/middleware/hide/RouteInfoWrapper;->isHostRoute(Landroid/net/RouteInfo;)Z

    move-result v0

    return v0
.end method
