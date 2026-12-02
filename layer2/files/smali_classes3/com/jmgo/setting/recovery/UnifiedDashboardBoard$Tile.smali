.class public final Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;
.super Ljava/lang/Object;
.source "UnifiedDashboardBoard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Tile"
.end annotation


# instance fields
.field public final column:I

.field public final index:I

.field public final key:Ljava/lang/String;

.field public final row:I

.field public final span:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->key:Ljava/lang/String;

    iput p2, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->index:I

    div-int/lit8 v0, p2, 0x4

    iput v0, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->row:I

    rem-int/lit8 p2, p2, 0x4

    iput p2, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->column:I

    .line 21
    invoke-static {p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->span(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->span:I

    .line 22
    return-void
.end method
