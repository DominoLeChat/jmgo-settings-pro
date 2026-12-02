.class public Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;
.super Ljava/lang/Object;
.source "JmGOEthernetDevInfo.java"


# static fields
.field public static final ETH_CONN_MODE_DHCP:Ljava/lang/String; = "dhcp"

.field public static final ETH_CONN_MODE_MANUAL:Ljava/lang/String; = "manual"


# instance fields
.field private dev_name:Ljava/lang/String;

.field private dns:Ljava/lang/String;

.field private ipaddr:Ljava/lang/String;

.field private mode:Ljava/lang/String;

.field private netmask:Ljava/lang/String;

.field private route:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->dev_name:Ljava/lang/String;

    .line 16
    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->ipaddr:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->dns:Ljava/lang/String;

    .line 18
    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->route:Ljava/lang/String;

    .line 19
    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->netmask:Ljava/lang/String;

    .line 20
    const-string v0, "dhcp"

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->mode:Ljava/lang/String;

    .line 22
    return-void
.end method


# virtual methods
.method public getConnectMode()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->mode:Ljava/lang/String;

    return-object v0
.end method

.method public getDnsAddr()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->dns:Ljava/lang/String;

    return-object v0
.end method

.method public getIfName()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->dev_name:Ljava/lang/String;

    return-object v0
.end method

.method public getIpAddress()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->ipaddr:Ljava/lang/String;

    return-object v0
.end method

.method public getNetMask()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->netmask:Ljava/lang/String;

    return-object v0
.end method

.method public getRouteAddr()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->route:Ljava/lang/String;

    return-object v0
.end method

.method public setConnectMode(Ljava/lang/String;)Z
    .locals 1
    .param p1, "mode"    # Ljava/lang/String;

    .line 65
    const-string v0, "dhcp"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "manual"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 69
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 66
    :cond_1
    :goto_0
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->mode:Ljava/lang/String;

    .line 67
    const/4 v0, 0x1

    return v0
.end method

.method public setDnsAddr(Ljava/lang/String;)V
    .locals 0
    .param p1, "dns"    # Ljava/lang/String;

    .line 57
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->dns:Ljava/lang/String;

    .line 58
    return-void
.end method

.method public setIfName(Ljava/lang/String;)V
    .locals 0
    .param p1, "ifname"    # Ljava/lang/String;

    .line 25
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->dev_name:Ljava/lang/String;

    .line 26
    return-void
.end method

.method public setIpAddress(Ljava/lang/String;)V
    .locals 0
    .param p1, "ip"    # Ljava/lang/String;

    .line 33
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->ipaddr:Ljava/lang/String;

    .line 34
    return-void
.end method

.method public setNetMask(Ljava/lang/String;)V
    .locals 0
    .param p1, "ip"    # Ljava/lang/String;

    .line 41
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->netmask:Ljava/lang/String;

    .line 42
    return-void
.end method

.method public setRouteAddr(Ljava/lang/String;)V
    .locals 0
    .param p1, "route"    # Ljava/lang/String;

    .line 49
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetDevInfo;->route:Ljava/lang/String;

    .line 50
    return-void
.end method
