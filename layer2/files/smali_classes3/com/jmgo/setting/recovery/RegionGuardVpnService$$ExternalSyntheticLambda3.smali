.class public final synthetic Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/RegionGuardVpnService;

.field public final synthetic f$1:Landroid/os/ParcelFileDescriptor;

.field public final synthetic f$2:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/RegionGuardVpnService;Landroid/os/ParcelFileDescriptor;Ljava/util/concurrent/ThreadPoolExecutor;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda3;->f$0:Lcom/jmgo/setting/recovery/RegionGuardVpnService;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda3;->f$1:Landroid/os/ParcelFileDescriptor;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda3;->f$2:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda3;->f$0:Lcom/jmgo/setting/recovery/RegionGuardVpnService;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda3;->f$1:Landroid/os/ParcelFileDescriptor;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda3;->f$2:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0, v1, v2}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->lambda$onStartCommand$0$com-jmgo-setting-recovery-RegionGuardVpnService(Landroid/os/ParcelFileDescriptor;Ljava/util/concurrent/ThreadPoolExecutor;)V

    return-void
.end method
