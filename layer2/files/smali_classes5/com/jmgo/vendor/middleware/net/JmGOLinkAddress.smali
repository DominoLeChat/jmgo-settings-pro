.class public Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;
.super Ljava/lang/Object;
.source "JmGOLinkAddress.java"


# instance fields
.field private address:Ljava/net/InetAddress;

.field private prefixLength:I


# direct methods
.method public constructor <init>(Landroid/net/LinkAddress;)V
    .locals 2
    .param p1, "linkAddress"    # Landroid/net/LinkAddress;

    .line 32
    invoke-virtual {p1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-static {p1}, Lcom/jmgo/vendor/middleware/hide/LinkAddressWrapper;->getNetworkPrefixLength(Landroid/net/LinkAddress;)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 33
    return-void
.end method

.method public constructor <init>(Ljava/net/InetAddress;I)V
    .locals 0
    .param p1, "address"    # Ljava/net/InetAddress;
    .param p2, "prefixLength"    # I

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->init(Ljava/net/InetAddress;I)V

    .line 29
    return-void
.end method

.method public constructor <init>(Ljava/net/InterfaceAddress;)V
    .locals 2
    .param p1, "interfaceAddress"    # Ljava/net/InterfaceAddress;

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    invoke-virtual {p1}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    .line 37
    invoke-virtual {p1}, Ljava/net/InterfaceAddress;->getNetworkPrefixLength()S

    move-result v1

    .line 36
    invoke-direct {p0, v0, v1}, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->init(Ljava/net/InetAddress;I)V

    .line 38
    return-void
.end method

.method private init(Ljava/net/InetAddress;I)V
    .locals 3
    .param p1, "address"    # Ljava/net/InetAddress;
    .param p2, "prefixLength"    # I

    .line 17
    if-eqz p1, :cond_1

    if-ltz p2, :cond_1

    instance-of v0, p1, Ljava/net/Inet4Address;

    if-eqz v0, :cond_0

    const/16 v0, 0x20

    if-gt p2, v0, :cond_1

    :cond_0
    const/16 v0, 0x80

    if-gt p2, v0, :cond_1

    .line 23
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->address:Ljava/net/InetAddress;

    .line 24
    iput p2, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->prefixLength:I

    .line 25
    return-void

    .line 20
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad LinkAddress params "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getAddress()Ljava/net/InetAddress;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->address:Ljava/net/InetAddress;

    return-object v0
.end method

.method public getNetworkPrefixLength()I
    .locals 1

    .line 76
    iget v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->prefixLength:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->address:Ljava/net/InetAddress;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->address:Ljava/net/InetAddress;

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/jmgo/vendor/middleware/net/JmGOLinkAddress;->prefixLength:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
