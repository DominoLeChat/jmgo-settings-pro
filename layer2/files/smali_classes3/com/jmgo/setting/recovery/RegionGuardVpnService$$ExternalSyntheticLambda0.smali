.class public final synthetic Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jmgo/setting/recovery/RegionGuardTcp$Sink;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/RegionGuardVpnService;

.field public final synthetic f$1:Ljava/io/FileOutputStream;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/RegionGuardVpnService;Ljava/io/FileOutputStream;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda0;->f$0:Lcom/jmgo/setting/recovery/RegionGuardVpnService;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda0;->f$1:Ljava/io/FileOutputStream;

    return-void
.end method


# virtual methods
.method public final send([B)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda0;->f$0:Lcom/jmgo/setting/recovery/RegionGuardVpnService;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardVpnService$$ExternalSyntheticLambda0;->f$1:Ljava/io/FileOutputStream;

    invoke-virtual {v0, v1, p1}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->lambda$loop$1$com-jmgo-setting-recovery-RegionGuardVpnService(Ljava/io/FileOutputStream;[B)V

    return-void
.end method
