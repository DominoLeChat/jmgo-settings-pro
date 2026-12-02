.class public final synthetic Lcom/jmgo/setting/recovery/WirelessAdb5558Service$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/WirelessAdb5558Service;

.field public final synthetic f$1:Ljava/net/Socket;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/WirelessAdb5558Service;Ljava/net/Socket;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service$$ExternalSyntheticLambda0;->f$0:Lcom/jmgo/setting/recovery/WirelessAdb5558Service;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service$$ExternalSyntheticLambda0;->f$1:Ljava/net/Socket;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service$$ExternalSyntheticLambda0;->f$0:Lcom/jmgo/setting/recovery/WirelessAdb5558Service;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/WirelessAdb5558Service$$ExternalSyntheticLambda0;->f$1:Ljava/net/Socket;

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/recovery/WirelessAdb5558Service;->lambda$acceptLoop$2$com-jmgo-setting-recovery-WirelessAdb5558Service(Ljava/net/Socket;)V

    return-void
.end method
