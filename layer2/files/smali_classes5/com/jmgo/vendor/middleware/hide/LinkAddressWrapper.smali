.class public Lcom/jmgo/vendor/middleware/hide/LinkAddressWrapper;
.super Ljava/lang/Object;
.source "LinkAddressWrapper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getNetworkPrefixLength(Landroid/net/LinkAddress;)I
    .locals 0

    .line 15
    invoke-virtual {p0}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result p0

    return p0
.end method

.method public static newInstance(Ljava/net/InetAddress;I)Landroid/net/LinkAddress;
    .locals 1

    .line 10
    new-instance v0, Landroid/net/LinkAddress;

    invoke-direct {v0, p0, p1}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;I)V

    return-object v0
.end method
