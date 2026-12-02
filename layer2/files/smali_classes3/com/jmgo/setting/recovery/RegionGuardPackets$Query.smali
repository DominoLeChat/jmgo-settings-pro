.class public final Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;
.super Ljava/lang/Object;
.source "RegionGuardPackets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/RegionGuardPackets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Query"
.end annotation


# instance fields
.field final dns:[B

.field final end:I

.field final name:Ljava/lang/String;

.field final port:I

.field final source:I


# direct methods
.method constructor <init>(III[BLjava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->source:I

    iput p2, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->port:I

    iput p3, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->end:I

    iput-object p4, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->dns:[B

    iput-object p5, p0, Lcom/jmgo/setting/recovery/RegionGuardPackets$Query;->name:Ljava/lang/String;

    return-void
.end method
