.class public final Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;
.super Ljava/lang/Object;
.source "OEMExpandedBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/OEMExpandedBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CatalogEntry"
.end annotation


# instance fields
.field public final group:Ljava/lang/String;

.field public final id:Ljava/lang/String;

.field public final kind:Ljava/lang/String;

.field public final name:Ljava/lang/String;

.field public final subgroup:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 142
    iput-object p1, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->group:Ljava/lang/String;

    iput-object p4, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->subgroup:Ljava/lang/String;

    iput-object p5, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->kind:Ljava/lang/String;

    .line 143
    return-void
.end method
