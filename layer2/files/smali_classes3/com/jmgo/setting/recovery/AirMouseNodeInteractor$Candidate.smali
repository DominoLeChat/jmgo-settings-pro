.class final Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;
.super Ljava/lang/Object;
.source "AirMouseNodeInteractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Candidate"
.end annotation


# instance fields
.field final bounds:Landroid/graphics/Rect;

.field final depth:I

.field final node:Landroid/view/accessibility/AccessibilityNodeInfo;


# direct methods
.method constructor <init>(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;I)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->bounds:Landroid/graphics/Rect;

    iput p3, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->depth:I

    return-void
.end method


# virtual methods
.method area()J
    .locals 4

    .line 24
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-long v0, v0

    iget-object v2, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-long v2, v2

    mul-long/2addr v0, v2

    return-wide v0
.end method
