.class final Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;
.super Ljava/lang/Object;
.source "RegionGuardTcp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/RegionGuardTcp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Flow"
.end annotation


# instance fields
.field clientNext:I

.field established:Z

.field finAck:Z

.field final key:Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;

.field last:J

.field mss:I

.field offset:I

.field ourFin:Z

.field peerFin:Z

.field pending:[B

.field pendingEnd:I

.field final request:Ljava/io/ByteArrayOutputStream;

.field responded:Z

.field response:[B

.field sendAt:J

.field serverNext:I

.field tries:I


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;IIJ)V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->request:Ljava/io/ByteArrayOutputStream;

    .line 26
    const/16 v0, 0x218

    iput v0, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->mss:I

    .line 30
    iput-object p1, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->key:Lcom/jmgo/setting/recovery/RegionGuardTcp$Key;

    iput p2, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->clientNext:I

    iput p3, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->serverNext:I

    iput-wide p4, p0, Lcom/jmgo/setting/recovery/RegionGuardTcp$Flow;->last:J

    return-void
.end method
