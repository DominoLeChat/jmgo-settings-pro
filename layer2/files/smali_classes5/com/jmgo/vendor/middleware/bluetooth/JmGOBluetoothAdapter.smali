.class public final Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;
.super Ljava/lang/Object;
.source "JmGOBluetoothAdapter.java"


# static fields
.field private static final SCAN_EXPIRATION_MS:I = 0x493e0

.field private static final TAG:Ljava/lang/String; = "JmGOBluetoothAdapter"

.field private static sInstance:Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;


# instance fields
.field private final mAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private mLastScan:J


# direct methods
.method private constructor <init>(Landroid/bluetooth/BluetoothAdapter;)V
    .locals 0
    .param p1, "adapter"    # Landroid/bluetooth/BluetoothAdapter;

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 27
    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;
    .locals 3

    const-class v0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;

    monitor-enter v0

    .line 36
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->sInstance:Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;

    if-nez v1, :cond_0

    .line 37
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    .line 38
    .local v1, "adapter":Landroid/bluetooth/BluetoothAdapter;
    if-eqz v1, :cond_0

    .line 39
    new-instance v2, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;

    invoke-direct {v2, v1}, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;-><init>(Landroid/bluetooth/BluetoothAdapter;)V

    sput-object v2, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->sInstance:Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;

    .line 43
    .end local v1    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    :cond_0
    sget-object v1, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->sInstance:Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 35
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public cancelDiscovery()V
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->cancelDiscovery()Z

    .line 48
    return-void
.end method

.method public disable()Z
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->disable()Z

    move-result v0

    return v0
.end method

.method public enable()Z
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    move-result v0

    return v0
.end method

.method public getBondedDevices()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "listener"    # Landroid/bluetooth/BluetoothProfile$ServiceListener;
    .param p3, "profile"    # I

    .line 60
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, p1, p2, p3}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    .line 61
    return-void
.end method

.method public getScanMode()I
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getScanMode()I

    move-result v0

    return v0
.end method

.method public getState()I
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result v0

    return v0
.end method

.method public getUuids()[Landroid/os/ParcelUuid;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/hide/BTAdapterWrapper;->getUuids(Landroid/bluetooth/BluetoothAdapter;)[Landroid/os/ParcelUuid;

    move-result-object v0

    return-object v0
.end method

.method public isDiscovering()Z
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isDiscovering()Z

    move-result v0

    return v0
.end method

.method public isEnabled()Z
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    return v0
.end method

.method public setDiscoverableTimeout(I)V
    .locals 1
    .param p1, "timeout"    # I

    .line 94
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0, p1}, Lcom/jmgo/vendor/middleware/hide/BTAdapterWrapper;->setDiscoverableTimeout(Landroid/bluetooth/BluetoothAdapter;I)V

    .line 95
    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 98
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothAdapter;->setName(Ljava/lang/String;)Z

    .line 99
    return-void
.end method

.method public setScanMode(I)Z
    .locals 1
    .param p1, "mode"    # I

    .line 103
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0, p1}, Lcom/jmgo/vendor/middleware/hide/BTAdapterWrapper;->setScanMode(Landroid/bluetooth/BluetoothAdapter;I)Z

    move-result v0

    return v0
.end method

.method public setScanMode(II)Z
    .locals 1
    .param p1, "mode"    # I
    .param p2, "duration"    # I

    .line 108
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0, p1, p2}, Lcom/jmgo/vendor/middleware/hide/BTAdapterWrapper;->setScanMode(Landroid/bluetooth/BluetoothAdapter;II)Z

    move-result v0

    return v0
.end method

.method public startScanning()V
    .locals 2

    .line 113
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isDiscovering()Z

    move-result v0

    if-nez v0, :cond_0

    .line 122
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->startDiscovery()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 123
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mLastScan:J

    .line 126
    :cond_0
    return-void
.end method

.method public stopScanning()V
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isDiscovering()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 130
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/bluetooth/JmGOBluetoothAdapter;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->cancelDiscovery()Z

    .line 132
    :cond_0
    return-void
.end method
