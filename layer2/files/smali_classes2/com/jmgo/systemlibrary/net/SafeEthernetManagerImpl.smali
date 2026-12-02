.class public Lcom/jmgo/systemlibrary/net/SafeEthernetManagerImpl;
.super Ljava/lang/Object;
.source "SafeEthernetManagerImpl.java"

# interfaces
.implements Lcom/jmgo/systemlibrary/net/IEthernetManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getEthernetIp()Ljava/lang/String;
    .locals 1

    const-string v0, "0.0.0.0"

    return-object v0
.end method

.method public getEthernetManager()Landroid/net/EthernetManager;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getNetwork()Landroid/net/Network;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getNetworkInfo()Landroid/net/NetworkInfo;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public isAvailable()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isConnected()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isEnabled()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setEnabled(Z)V
    .locals 0

    return-void
.end method
