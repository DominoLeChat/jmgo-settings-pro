.class public Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;
.super Ljava/lang/Object;
.source "JmGOEthernetManager.java"


# static fields
.field private static final ETHERNET_SERVICE:Ljava/lang/String; = "ethernet"

.field public static final ETHERNET_STATE_DISABLED:I = 0x2

.field public static final ETHERNET_STATE_ENABLED:I = 0x3

.field public static final ETHERNET_STATE_INITIAL:I = 0x0

.field public static final ETHERNET_STATE_UNKNOWN:I = 0x1

.field public static final ETH_STATE_DISABLED:I = 0x1

.field public static final ETH_STATE_ENABLED:I = 0x2

.field public static final ETH_STATE_UNKNOWN:I = 0x0

.field private static final TAG:Ljava/lang/String; = "JmGOEthernetManager"

.field private static sContextRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private static sInstance:Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;


# instance fields
.field private mConnectivityManager:Landroid/net/ConnectivityManager;

.field private mEthernetManager:Landroid/net/EthernetManager;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    sget-object v0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->sContextRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    const-string v1, "ethernet"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/EthernetManager;

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->mEthernetManager:Landroid/net/EthernetManager;

    .line 46
    sget-object v0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->sContextRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 47
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .line 37
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->sContextRef:Ljava/lang/ref/WeakReference;

    .line 38
    sget-object v0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->sInstance:Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;

    if-nez v0, :cond_0

    .line 39
    new-instance v0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;

    invoke-direct {v0}, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;-><init>()V

    sput-object v0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->sInstance:Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;

    .line 41
    :cond_0
    sget-object v0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->sInstance:Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;

    return-object v0
.end method


# virtual methods
.method public getEthernetIp()Ljava/lang/String;
    .locals 8

    .line 102
    const-string v0, ""

    const-string v1, ""

    .line 103
    .local v1, "ip":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->isConnected()Z

    move-result v2

    if-nez v2, :cond_0

    .line 104
    return-object v1

    .line 107
    :cond_0
    :try_start_0
    new-instance v2, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;

    sget-object v3, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->sContextRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;-><init>(Landroid/content/Context;)V

    .line 108
    .local v2, "linkProperties":Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;
    nop

    .line 109
    invoke-virtual {v2}, Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;->getAllLinkAddresses()Ljava/util/Collection;

    move-result-object v3

    .line 110
    .local v3, "linkAddresses":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;>;"
    if-eqz v3, :cond_2

    .line 111
    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;

    .line 112
    .local v5, "linkAddress":Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;
    invoke-virtual {v5}, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    .line 113
    .local v6, "address":Ljava/net/InetAddress;
    instance-of v7, v6, Ljava/net/Inet4Address;

    if-eqz v7, :cond_1

    .line 114
    invoke-virtual {v6}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v7

    move-object v1, v7

    .line 116
    .end local v5    # "linkAddress":Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;
    .end local v6    # "address":Ljava/net/InetAddress;
    :cond_1
    goto :goto_0

    .line 118
    .end local v3    # "linkAddresses":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;>;"
    :cond_2
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_3

    .line 119
    return-object v0

    .line 124
    .end local v2    # "linkProperties":Lcom/jmgo/vendor/middleware/net/JmGOLinkProperties;
    :cond_3
    goto :goto_1

    .line 121
    :catch_0
    move-exception v0

    .line 123
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 125
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return-object v1
.end method

.method public getEthernetManager()Landroid/net/EthernetManager;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->mEthernetManager:Landroid/net/EthernetManager;

    return-object v0
.end method

.method public getNetwork()Landroid/net/Network;
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    if-nez v0, :cond_0

    .line 94
    sget-object v0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->sContextRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 96
    :cond_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    return-object v0
.end method

.method public getNetworkInfo()Landroid/net/NetworkInfo;
    .locals 2

    .line 85
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    if-nez v0, :cond_0

    .line 86
    sget-object v0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->sContextRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 88
    :cond_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    return-object v0
.end method

.method public isAvailable()Z
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->mEthernetManager:Landroid/net/EthernetManager;

    invoke-virtual {v0}, Landroid/net/EthernetManager;->isAvailable()Z

    move-result v0

    return v0
.end method

.method public isConnected()Z
    .locals 3

    .line 71
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    if-nez v0, :cond_0

    .line 72
    sget-object v0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->sContextRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 74
    :cond_0
    const/4 v0, 0x0

    .line 75
    .local v0, "isConnected":Z
    iget-object v1, p0, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    if-eqz v1, :cond_1

    .line 76
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v1

    .line 77
    .local v1, "networkCapabilities":Landroid/net/NetworkCapabilities;
    if-eqz v1, :cond_1

    .line 78
    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    .line 81
    .end local v1    # "networkCapabilities":Landroid/net/NetworkCapabilities;
    :cond_1
    return v0
.end method

.method public isEnabled()Z
    .locals 1

    .line 59
    const/4 v0, 0x0

    return v0
.end method

.method public setEnabled(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 55
    return-void
.end method
