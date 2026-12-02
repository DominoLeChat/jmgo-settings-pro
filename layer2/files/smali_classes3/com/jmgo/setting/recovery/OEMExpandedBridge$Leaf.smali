.class public final Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;
.super Ljava/lang/Object;
.source "OEMExpandedBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/OEMExpandedBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Leaf"
.end annotation


# instance fields
.field public final category:Ljava/lang/String;

.field public final id:Ljava/lang/String;

.field public final name:Ljava/lang/String;

.field public final path:[Ljava/lang/String;

.field public final toggle:Z


# direct methods
.method private varargs constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->category:Ljava/lang/String;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->name:Ljava/lang/String;

    iput-object p5, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->path:[Ljava/lang/String;

    iput-boolean p4, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->toggle:Z

    .line 42
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;Lcom/jmgo/setting/recovery/OEMExpandedBridge$1;)V
    .locals 0

    .line 36
    invoke-direct/range {p0 .. p5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    return-void
.end method
