.class public Lcom/jmgo/vendor/middleware/net/JmGOSntpClient;
.super Ljava/lang/Object;
.source "JmGOSntpClient.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mNetwork:Landroid/net/Network;

.field private mSntpClient:Landroid/net/SntpClient;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/net/JmGOSntpClient;->mContext:Landroid/content/Context;

    .line 15
    new-instance v0, Landroid/net/SntpClient;

    invoke-direct {v0}, Landroid/net/SntpClient;-><init>()V

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOSntpClient;->mSntpClient:Landroid/net/SntpClient;

    .line 16
    return-void
.end method


# virtual methods
.method public getNtpTime()J
    .locals 2

    .line 35
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOSntpClient;->mSntpClient:Landroid/net/SntpClient;

    invoke-virtual {v0}, Landroid/net/SntpClient;->getNtpTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getNtpTimeReference()J
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOSntpClient;->mSntpClient:Landroid/net/SntpClient;

    invoke-virtual {v0}, Landroid/net/SntpClient;->getNtpTimeReference()J

    move-result-wide v0

    return-wide v0
.end method

.method public requestTime(Ljava/lang/String;I)Z
    .locals 2
    .param p1, "host"    # Ljava/lang/String;
    .param p2, "timeout"    # I

    .line 26
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/net/JmGOSntpClient;->mSntpClient:Landroid/net/SntpClient;

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/net/JmGOSntpClient;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jmgo/vendor/middleware/net/JmGOEthernetManager;->getNetwork()Landroid/net/Network;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Landroid/net/SntpClient;->requestTime(Ljava/lang/String;ILandroid/net/Network;)Z

    move-result v0

    return v0
.end method
