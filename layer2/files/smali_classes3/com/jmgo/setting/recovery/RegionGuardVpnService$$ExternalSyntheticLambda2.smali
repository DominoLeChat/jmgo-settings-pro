.class public final synthetic Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/RegionGuardVpnService;

.field public final synthetic f$1:Ljava/io/FileOutputStream;

.field public final synthetic f$2:Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/RegionGuardVpnService;Ljava/io/FileOutputStream;Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda2;->f$0:Lcom/jmgo/setting/recovery/RegionGuardVpnService;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda2;->f$1:Ljava/io/FileOutputStream;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda2;->f$2:Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda2;->f$0:Lcom/jmgo/setting/recovery/RegionGuardVpnService;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda2;->f$1:Ljava/io/FileOutputStream;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda2;->f$2:Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;

    invoke-virtual {v0, v1, v2}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->lambda$loop$3$com-jmgo-setting-recovery-RegionGuardVpnService(Ljava/io/FileOutputStream;Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;)V

    return-void
.end method
