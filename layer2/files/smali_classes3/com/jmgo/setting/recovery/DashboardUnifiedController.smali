.class public final Lcom/jmgo/setting/recovery/DashboardUnifiedController;
.super Ljava/lang/Object;
.source "DashboardUnifiedController.java"


# static fields
.field private static final BOARD_H:I = 0x19c

.field private static final BOARD_TOP:I = 0x58

.field private static final BOARD_W:I = 0x110

.field private static final CELL_H:I = 0x3e

.field private static final CELL_W:I = 0x3e

.field private static final GAP_X:I = 0x8

.field private static final GAP_Y:I = 0x8

.field private static final HOLD:J = 0x339L

.field private static final OUTER_X:I = 0x0

.field private static final TAG:Ljava/lang/String; = "JMGO_UNIFIED_GRID"

.field private static volatile active:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/jmgo/setting/recovery/DashboardUnifiedController;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final actions:Lcom/jmgo/setting/recovery/DashboardCustomizer;

.field private axisColumn:I

.field private axisOwner:I

.field private board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

.field private final canvas:Landroid/widget/FrameLayout;

.field private final context:Landroid/content/Context;

.field private cursorAnchor:Landroid/view/View;

.field private final dialog:Landroid/app/Dialog;

.field private final grid:Landroid/widget/GridLayout;

.field private final handler:Landroid/os/Handler;

.field private headerDownHandled:Z

.field private headerUpHandled:Z

.field private highlight:Landroid/view/View;

.field private holdTask:Ljava/lang/Runnable;

.field private ignoreUntil:J

.field private logicalIndex:I

.field private longFired:Z

.field private moveOrigin:I

.field private moveTarget:I

.field private moving:Z

.field private pendingFocus:I

.field private pressedAt:J

.field private pressedIndex:I

.field private final telemetry:Lcom/jmgo/setting/recovery/DashboardTelemetry;

.field private final views:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private visuallySelected:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 47
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->active:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/DashboardTelemetry;Lcom/jmgo/setting/recovery/DashboardCustomizer;Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;Landroid/widget/GridLayout;Landroid/widget/FrameLayout;)V
    .locals 4

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->views:Ljava/util/IdentityHashMap;

    .line 65
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->handler:Landroid/os/Handler;

    .line 66
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moving:Z

    .line 67
    const/4 v1, -0x1

    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moveOrigin:I

    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moveTarget:I

    .line 68
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->highlight:Landroid/view/View;

    .line 73
    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->logicalIndex:I

    .line 74
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pressedAt:J

    .line 75
    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pressedIndex:I

    .line 76
    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pendingFocus:I

    .line 77
    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->headerDownHandled:Z

    .line 78
    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->headerUpHandled:Z

    .line 81
    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisColumn:I

    .line 82
    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisOwner:I

    .line 83
    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->longFired:Z

    .line 84
    iput-wide v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->ignoreUntil:J

    .line 90
    iput-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->telemetry:Lcom/jmgo/setting/recovery/DashboardTelemetry;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->actions:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    iput-object p4, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    .line 91
    iput-object p5, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->grid:Landroid/widget/GridLayout;

    iput-object p6, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->canvas:Landroid/widget/FrameLayout;

    .line 92
    return-void
.end method

.method private auditCardBounds()V
    .locals 22

    .line 560
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 561
    :cond_0
    nop

    .line 562
    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 563
    iget-object v3, v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->canvas:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->getLocationOnScreen([I)V

    .line 564
    iget-object v3, v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->views:Ljava/util/IdentityHashMap;

    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    move v7, v6

    move v8, v7

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, " expected="

    const-string v11, "JMGO_UNIFIED_GRID"

    const/4 v12, 0x1

    if-eqz v9, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    .line 565
    iget-object v13, v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->views:Ljava/util/IdentityHashMap;

    invoke-virtual {v13, v9}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    .line 566
    new-array v14, v1, [I

    .line 567
    invoke-virtual {v9, v14}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 568
    aget v15, v2, v4

    rem-int/lit8 v16, v13, 0x4

    mul-int/lit8 v1, v16, 0x46

    invoke-direct {v0, v1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v1

    add-int/2addr v15, v1

    .line 569
    aget v1, v2, v12

    div-int/lit8 v16, v13, 0x4

    mul-int/lit8 v12, v16, 0x46

    invoke-direct {v0, v12}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v12

    add-int/2addr v1, v12

    .line 570
    aget v12, v14, v4

    sub-int/2addr v12, v15

    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v12

    const/4 v4, 0x2

    if-gt v12, v4, :cond_1

    const/4 v12, 0x1

    aget v17, v14, v12

    sub-int v17, v17, v1

    .line 571
    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->abs(I)I

    move-result v12

    if-gt v12, v4, :cond_1

    .line 572
    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    move-result v12

    const/16 v4, 0x3e

    invoke-direct {v0, v4}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v19

    sub-int v12, v12, v19

    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v4

    const/4 v12, 0x2

    if-le v4, v12, :cond_2

    .line 573
    :cond_1
    add-int/lit8 v8, v8, 0x1

    .line 574
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "CARD_POSITION_BAD slot="

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v12, " at="

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v12, 0x0

    aget v13, v14, v12

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v12, ","

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v13, 0x1

    aget v14, v14, v13

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " height="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 576
    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 574
    invoke-static {v11, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    :cond_2
    instance-of v1, v9, Landroid/view/ViewGroup;

    if-nez v1, :cond_3

    move-object/from16 v21, v3

    goto/16 :goto_2

    .line 579
    :cond_3
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v4, "com.jmgo.setting.module.dashboard.GridView"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    move-object/from16 v21, v3

    goto/16 :goto_2

    .line 580
    :cond_4
    const-string v1, "tvTitle"

    invoke-direct {v0, v1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->id(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v9, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 581
    const-string v4, "iconLayout"

    invoke-direct {v0, v4}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->id(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v9, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 582
    instance-of v10, v1, Landroid/widget/TextView;

    if-eqz v10, :cond_b

    if-nez v4, :cond_5

    move-object/from16 v21, v3

    goto/16 :goto_2

    .line 583
    :cond_5
    const/4 v10, 0x2

    new-array v12, v10, [I

    new-array v13, v10, [I

    new-array v14, v10, [I

    .line 584
    invoke-virtual {v9, v12}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 585
    invoke-virtual {v1, v13}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 586
    invoke-virtual {v4, v14}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 587
    const/4 v10, 0x1

    aget v12, v12, v10

    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    move-result v15

    add-int/2addr v12, v15

    .line 588
    aget v15, v13, v10

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v18

    add-int v15, v15, v18

    .line 589
    aget v14, v14, v10

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    add-int/2addr v14, v4

    .line 590
    check-cast v1, Landroid/widget/TextView;

    .line 591
    invoke-virtual {v1}, Landroid/widget/TextView;->getLineCount()I

    move-result v4

    .line 592
    nop

    .line 593
    invoke-virtual {v1}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v10

    if-eqz v10, :cond_6

    .line 594
    const/4 v10, 0x0

    const/16 v19, 0x0

    :goto_1
    invoke-virtual {v1}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v20

    move-object/from16 v21, v3

    invoke-virtual/range {v20 .. v20}, Landroid/text/Layout;->getLineCount()I

    move-result v3

    if-ge v10, v3, :cond_7

    .line 595
    invoke-virtual {v1}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v3

    invoke-virtual {v3, v10}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v3

    add-int v19, v19, v3

    .line 594
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v3, v21

    goto :goto_1

    .line 593
    :cond_6
    move-object/from16 v21, v3

    const/16 v19, 0x0

    .line 596
    :cond_7
    if-lez v19, :cond_8

    add-int/lit8 v7, v7, 0x1

    .line 597
    :cond_8
    if-gt v15, v12, :cond_9

    const/4 v1, 0x1

    aget v3, v13, v1

    if-gt v14, v3, :cond_9

    const/4 v3, 0x2

    if-gt v4, v3, :cond_9

    .line 598
    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    move-result v3

    const/16 v10, 0x3e

    invoke-direct {v0, v10}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v10

    add-int/2addr v10, v1

    if-le v3, v10, :cond_a

    .line 599
    :cond_9
    add-int/lit8 v6, v6, 0x1

    .line 600
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CARD_BOUNDS_BAD row="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->views:Ljava/util/IdentityHashMap;

    invoke-virtual {v3, v9}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    div-int/lit8 v3, v3, 0x4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " titleBottom="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " tileBottom="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " iconBottom="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " titleTop="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v3, 0x1

    aget v3, v13, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " lines="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    :cond_a
    add-int/lit8 v5, v5, 0x1

    .line 606
    move-object/from16 v3, v21

    const/4 v1, 0x2

    const/4 v4, 0x0

    goto/16 :goto_0

    .line 582
    :cond_b
    move-object/from16 v21, v3

    .line 564
    :goto_2
    move-object/from16 v3, v21

    const/4 v1, 0x2

    const/4 v4, 0x0

    goto/16 :goto_0

    .line 607
    :cond_c
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 608
    iget-object v3, v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dialog:Landroid/app/Dialog;

    const-string v4, "dash_content_root"

    invoke-direct {v0, v4}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->id(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 609
    nop

    .line 610
    if-eqz v3, :cond_d

    .line 611
    invoke-virtual {v3, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 612
    const/4 v4, 0x1

    aget v9, v1, v4

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v12

    add-int/2addr v9, v12

    goto :goto_3

    .line 610
    :cond_d
    const/4 v4, 0x1

    const/4 v9, -0x1

    .line 614
    :goto_3
    aget v12, v2, v4

    if-nez v3, :cond_e

    aget v1, v2, v4

    goto :goto_4

    :cond_e
    aget v1, v1, v4

    :goto_4
    sub-int/2addr v12, v1

    .line 615
    aget v1, v2, v4

    iget-object v2, v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->canvas:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    sub-int/2addr v9, v1

    .line 616
    iget-object v1, v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->grid:Landroid/widget/GridLayout;

    invoke-virtual {v1}, Landroid/widget/GridLayout;->getWidth()I

    move-result v1

    iget-object v2, v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->canvas:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    .line 617
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "VISUAL_SPACING_AUDIT sidePx="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 618
    const/4 v3, 0x0

    invoke-direct {v0, v3}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " gapPx="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x8

    invoke-direct {v0, v3}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " verticalGapPx="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 619
    invoke-direct {v0, v3}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " topPx="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " bottomPx="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " canvasPx="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->canvas:Landroid/widget/FrameLayout;

    .line 621
    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->canvas:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " gridExtraPx="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 617
    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CARD_BOUNDS_AUDIT checked="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " overflow="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ellipsized="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " positionErrors="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " viewportHeight="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->canvas:Landroid/widget/FrameLayout;

    .line 625
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x19c

    invoke-direct {v0, v2}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 623
    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    return-void
.end method

.method private bindSettingsDownToBrightness()V
    .locals 6

    .line 472
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dialog:Landroid/app/Dialog;

    const-string v1, "title_setting"

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->id(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 473
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->brightnessIndex()I

    move-result v1

    .line 474
    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->findIndexView(I)Landroid/view/View;

    move-result-object v2

    .line 475
    if-eqz v0, :cond_6

    if-nez v2, :cond_0

    goto/16 :goto_2

    .line 476
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setId(I)V

    .line 477
    :cond_1
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v3

    if-ne v3, v4, :cond_2

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setId(I)V

    .line 478
    :cond_2
    nop

    .line 479
    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->cursorAnchor:Landroid/view/View;

    if-nez v3, :cond_3

    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v3

    goto :goto_0

    :cond_3
    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->cursorAnchor:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v3

    .line 478
    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 480
    const/4 v3, 0x0

    :goto_1
    const/4 v4, 0x4

    if-ge v3, v4, :cond_5

    .line 481
    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v4, v3}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->anchorAt(I)I

    move-result v4

    .line 482
    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->findIndexView(I)Landroid/view/View;

    move-result-object v4

    .line 483
    if-eqz v4, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/view/View;->setNextFocusUpId(I)V

    .line 480
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 485
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SETTINGS_DOWN_TARGET key="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v3, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " slot="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 486
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 485
    const-string v1, "JMGO_UNIFIED_GRID"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 487
    return-void

    .line 475
    :cond_6
    :goto_2
    return-void
.end method

.method private brightnessIndex()I
    .locals 4

    .line 460
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x18

    if-ge v1, v2, :cond_2

    .line 461
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v2, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->isAnchor(I)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 462
    :cond_0
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v2, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object v2

    .line 463
    const-string v3, "stock:8"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    .line 460
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 465
    :cond_2
    const/4 v1, 0x3

    :goto_2
    if-ltz v1, :cond_4

    .line 466
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v2, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->anchorAt(I)I

    move-result v2

    .line 467
    if-ltz v2, :cond_3

    return v2

    .line 465
    :cond_3
    add-int/lit8 v1, v1, -0x1

    goto :goto_2

    .line 469
    :cond_4
    return v0
.end method

.method private choose(I)V
    .locals 10

    .line 702
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object v0

    .line 703
    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pickerId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 704
    if-nez v1, :cond_0

    const-string v1, "__quick.none__"

    :cond_0
    move-object v4, v1

    .line 705
    const-string v1, "app:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    .line 706
    nop

    .line 707
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    .line 708
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->occupied(I)Ljava/util/Set;

    move-result-object v7

    new-instance v8, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda6;

    invoke-direct {v8, p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda6;-><init>(Lcom/jmgo/setting/recovery/DashboardUnifiedController;I)V

    new-instance v9, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda7;

    invoke-direct {v9, p0, v0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda7;-><init>(Lcom/jmgo/setting/recovery/DashboardUnifiedController;Ljava/lang/String;I)V

    .line 707
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s115:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x1

    invoke-static/range {v2 .. v9}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showDashboard(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLjava/util/Set;Lcom/jmgo/setting/recovery/RemoteCompactPicker$ResetBlock;Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;)Z

    move-result v0

    .line 724
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ONE_GRID_PICKER index="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " shown="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "JMGO_UNIFIED_GRID"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 725
    return-void
.end method

.method private clearLogicalSelection()V
    .locals 2

    .line 638
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->visuallySelected:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 639
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->visuallySelected:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 640
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->logicalIndex:I

    if-ltz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    iget v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->logicalIndex:I

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "empty"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 641
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->visuallySelected:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 642
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->visuallySelected:Landroid/view/View;

    .line 644
    :cond_1
    const/4 v0, -0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->logicalIndex:I

    .line 645
    return-void
.end method

.method private click(I)V
    .locals 5

    .line 356
    if-ltz p1, :cond_5

    const/16 v0, 0x18

    if-ge p1, v0, :cond_5

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->isAnchor(I)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 357
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object v0

    .line 358
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "slot"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "action_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "dashboard"

    invoke-static {v1, v4, v2, v3}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 360
    const-string v1, "empty"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->choose(I)V

    goto :goto_1

    .line 361
    :cond_1
    const-string v1, "history"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "metric:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 363
    :cond_2
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    const-string v1, "handler_unifiedExecute"

    const-string v2, "pipeline"

    invoke-static {p1, v2, v4, v1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->actions:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->unifiedExecute(Ljava/lang/String;)V

    .line 366
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    const-string v1, "handler_returned"

    invoke-static {p1, v2, v4, v1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 368
    const-string p1, "oem:"

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 369
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda11;-><init>(Lcom/jmgo/setting/recovery/DashboardUnifiedController;)V

    const-wide/16 v1, 0x44c

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 361
    :cond_3
    :goto_0
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->showMenu(I)V

    .line 374
    :cond_4
    :goto_1
    return-void

    .line 356
    :cond_5
    :goto_2
    return-void
.end method

.method private compactNativeTile(Landroid/view/View;Ljava/lang/String;)V
    .locals 10

    .line 244
    const-string v0, "JMGO_UNIFIED_GRID"

    instance-of v1, p1, Landroid/view/ViewGroup;

    if-nez v1, :cond_0

    return-void

    .line 245
    :cond_0
    check-cast p1, Landroid/view/ViewGroup;

    .line 246
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_1

    return-void

    .line 247
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 248
    instance-of v3, p1, Landroid/widget/RelativeLayout;

    if-nez v3, :cond_2

    return-void

    .line 253
    :cond_2
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x3e

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    invoke-virtual {p1, v1}, Landroid/view/View;->setMinimumHeight(I)V

    .line 255
    check-cast p1, Landroid/widget/RelativeLayout;

    .line 256
    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setClipChildren(Z)V

    .line 257
    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setClipToPadding(Z)V

    .line 258
    const-string v2, "iconLayout"

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->id(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 259
    const/16 v3, 0xe

    const/16 v5, 0xa

    if-eqz v2, :cond_5

    .line 260
    new-instance v6, Landroid/widget/RelativeLayout$LayoutParams;

    .line 261
    const/16 v7, 0x1d

    invoke-direct {p0, v7}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v7

    invoke-direct {v6, v8, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 262
    invoke-virtual {v6, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 263
    invoke-virtual {v6, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 264
    const/4 v7, 0x4

    invoke-direct {p0, v7}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v8

    iput v8, v6, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 265
    invoke-virtual {v2, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    const-string v6, "app:"

    invoke-virtual {p2, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    const-string v8, "ivIcon"

    if-nez v6, :cond_3

    .line 270
    invoke-static {v2, p2}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->styleIcon(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_0

    .line 272
    :cond_3
    iget-object v6, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-static {v6, p2}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->iconDisc(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 273
    invoke-direct {p0, v8}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->id(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 274
    instance-of v9, v6, Landroid/widget/ImageView;

    if-eqz v9, :cond_4

    .line 275
    check-cast v6, Landroid/widget/ImageView;

    .line 276
    invoke-virtual {v6}, Landroid/widget/ImageView;->clearColorFilter()V

    .line 278
    :try_start_0
    iget-object v9, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v9

    .line 279
    invoke-virtual {p2, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 278
    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 280
    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 281
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "APP_NATIVE_ICON_PRESERVED "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 284
    goto :goto_0

    .line 282
    :catch_0
    move-exception v6

    .line 283
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "APP_NATIVE_ICON_FALLBACK "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 287
    :cond_4
    :goto_0
    instance-of p2, v2, Landroid/view/ViewGroup;

    if-eqz p2, :cond_5

    .line 288
    move-object p2, v2

    check-cast p2, Landroid/view/ViewGroup;

    invoke-direct {p0, v8}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->id(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 289
    if-eqz p2, :cond_5

    .line 290
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 291
    const/16 v6, 0x13

    invoke-direct {p0, v6}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v7

    iput v7, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-direct {p0, v6}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v6

    iput v6, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 292
    invoke-virtual {p2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    :cond_5
    const-string p2, "tvTitle"

    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->id(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 297
    instance-of p2, p1, Landroid/widget/TextView;

    if-eqz p2, :cond_7

    .line 298
    check-cast p1, Landroid/widget/TextView;

    .line 299
    new-instance p2, Landroid/widget/RelativeLayout$LayoutParams;

    .line 300
    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v0

    const/16 v4, 0x19

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v4

    invoke-direct {p2, v0, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 301
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v4, -0x1

    if-eq v0, v4, :cond_6

    .line 302
    const/4 v0, 0x3

    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v2

    invoke-virtual {p2, v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_1

    .line 303
    :cond_6
    invoke-virtual {p2, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 304
    :goto_1
    invoke-virtual {p2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 305
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v2

    iput v2, p2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 306
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 307
    const/high16 p2, 0x41100000    # 9.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 308
    const-string p2, "sans-serif-medium"

    invoke-static {p2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 309
    const p2, 0x3ba3d70a    # 0.005f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 310
    const p2, -0xe0e12

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 311
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 312
    const/4 p2, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 313
    const/16 p2, 0x31

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 314
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 315
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 316
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 317
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBreakStrategy(I)V

    .line 323
    :cond_7
    return-void
.end method

.method private currentIndex()I
    .locals 1

    .line 634
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->cursorAnchor:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->cursorAnchor:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->logicalIndex:I

    return v0

    .line 635
    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method private decode(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 696
    const-string v0, "__dash.history__"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "history"

    return-object p1

    .line 697
    :cond_0
    if-eqz p1, :cond_1

    const-string v0, "__dash.stock."

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "__"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 698
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stock:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x2

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 699
    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->actions:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->unifiedDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private dp(I)I
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(Landroid/content/Context;I)I

    move-result p1

    return p1
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 97
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method private findIndexView(I)Landroid/view/View;
    .locals 3

    .line 628
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->views:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->views:Ljava/util/IdentityHashMap;

    invoke-virtual {v2, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, p1, :cond_0

    return-object v1

    .line 629
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private focusInside(Landroid/view/View;Landroid/view/View;)Z
    .locals 1

    .line 489
    nop

    :goto_0
    if-eqz p1, :cond_2

    .line 490
    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    .line 491
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 492
    instance-of v0, p1, Landroid/view/View;

    if-eqz v0, :cond_1

    check-cast p1, Landroid/view/View;

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 493
    :goto_1
    goto :goto_0

    .line 494
    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method private iconFor(Ljava/lang/String;)I
    .locals 2

    .line 345
    nop

    .line 346
    const-string v0, "BRIGHTNESS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "dash_pic_mode_bg"

    if-nez v0, :cond_8

    const-string v0, "light"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 347
    :cond_0
    const-string v0, "APERTURE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "focus"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 348
    :cond_1
    const-string v0, "INPUT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "signal"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 349
    :cond_2
    const-string v0, "memc"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    move-object p1, v1

    goto :goto_3

    .line 350
    :cond_3
    const-string v0, "network.wifi"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p1, "dash_wifi_bg"

    goto :goto_3

    .line 351
    :cond_4
    const-string v0, "network.bluetooth"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "dash_bt_bg"

    goto :goto_3

    :cond_5
    move-object p1, v1

    goto :goto_3

    .line 348
    :cond_6
    :goto_0
    const-string p1, "dash_signal_bg"

    goto :goto_3

    .line 347
    :cond_7
    :goto_1
    const-string p1, "icon_fm_bg"

    goto :goto_3

    .line 346
    :cond_8
    :goto_2
    const-string p1, "dash_light_bg"

    .line 352
    :goto_3
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->res(Ljava/lang/String;)I

    move-result p1

    .line 353
    if-lez p1, :cond_9

    goto :goto_4

    :cond_9
    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->res(Ljava/lang/String;)I

    move-result p1

    :goto_4
    return p1
.end method

.method private id(Ljava/lang/String;)I
    .locals 3

    .line 93
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method static install(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/DashboardTelemetry;Lcom/jmgo/setting/recovery/DashboardCustomizer;)Lcom/jmgo/setting/recovery/DashboardUnifiedController;
    .locals 18

    .line 108
    move-object/from16 v0, p0

    const-string v8, "JMGO_UNIFIED_GRID"

    invoke-virtual/range {p0 .. p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v9

    .line 109
    const-string v1, "KD11CN"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 111
    nop

    .line 112
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "dashboard_grid"

    invoke-virtual {v9}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "id"

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 111
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/widget/GridLayout;

    .line 113
    if-nez v10, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v10}, Landroid/widget/GridLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    :goto_0
    move-object v11, v1

    .line 114
    if-eqz v10, :cond_9

    instance-of v1, v11, Landroid/widget/RelativeLayout;

    if-eqz v1, :cond_9

    .line 116
    invoke-static {v9}, Lcom/jmgo/setting/recovery/UnifiedDashboardStore;->loadFixed(Landroid/content/Context;)Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    move-result-object v5

    .line 119
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 120
    invoke-virtual {v9}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 119
    const-string v3, "jmgo_unified_oem_card"

    const-string v6, "layout"

    invoke-virtual {v1, v3, v6, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 121
    if-eqz v1, :cond_8

    .line 122
    invoke-static {v9}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const/4 v12, 0x0

    invoke-virtual {v2, v1, v10, v12}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 123
    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.jmgo.setting.module.dashboard.GridView"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 126
    invoke-virtual {v10}, Landroid/widget/GridLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    .line 127
    invoke-virtual {v11, v10}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v14

    .line 134
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 135
    const/16 v2, 0x19c

    invoke-static {v9, v2}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v6, -0x1

    invoke-direct {v1, v6, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 136
    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 137
    const/16 v3, 0x58

    invoke-static {v9, v3}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 138
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 139
    invoke-virtual {v9}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 138
    const-string v7, "dashboard_long_grid"

    invoke-virtual {v3, v7, v4, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v15

    .line 140
    const/16 v3, 0x8

    if-nez v15, :cond_1

    move v7, v3

    goto :goto_1

    :cond_1
    invoke-virtual {v15}, Landroid/view/View;->getVisibility()I

    move-result v4

    move v7, v4

    .line 141
    :goto_1
    invoke-virtual {v11, v10}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 143
    const/4 v4, 0x0

    :try_start_0
    invoke-virtual {v10, v4}, Landroid/widget/GridLayout;->setTranslationY(F)V

    .line 144
    invoke-virtual {v10, v12}, Landroid/widget/GridLayout;->setFocusable(Z)V

    .line 145
    invoke-virtual {v10, v12}, Landroid/widget/GridLayout;->setFocusableInTouchMode(Z)V

    .line 146
    invoke-virtual {v10, v12}, Landroid/widget/GridLayout;->setClipChildren(Z)V

    .line 147
    invoke-virtual {v10, v12}, Landroid/widget/GridLayout;->setClipToPadding(Z)V

    .line 148
    invoke-static {v9, v12}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v9, v12}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v10, v4, v12, v6, v12}, Landroid/widget/GridLayout;->setPadding(IIII)V

    .line 149
    invoke-virtual {v11, v10, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    if-eqz v15, :cond_2

    invoke-virtual {v15, v3}, Landroid/view/View;->setVisibility(I)V

    .line 153
    :cond_2
    invoke-virtual {v10}, Landroid/widget/GridLayout;->removeAllViews()V

    .line 154
    const/4 v1, 0x1

    invoke-virtual {v10, v1}, Landroid/widget/GridLayout;->setColumnCount(I)V

    .line 155
    invoke-virtual {v10, v1}, Landroid/widget/GridLayout;->setRowCount(I)V

    .line 156
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 157
    invoke-virtual {v6, v12}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 158
    invoke-virtual {v6, v12}, Landroid/widget/FrameLayout;->setFocusableInTouchMode(Z)V

    .line 159
    invoke-virtual {v6, v12}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 160
    invoke-virtual {v6, v12}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 161
    new-instance v1, Landroid/widget/GridLayout$LayoutParams;

    .line 162
    invoke-static {v12}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v3

    invoke-static {v12}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v4

    invoke-direct {v1, v3, v4}, Landroid/widget/GridLayout$LayoutParams;-><init>(Landroid/widget/GridLayout$Spec;Landroid/widget/GridLayout$Spec;)V

    .line 163
    const/16 v3, 0x110

    invoke-static {v9, v3}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v1, Landroid/widget/GridLayout$LayoutParams;->width:I

    .line 164
    invoke-static {v9, v2}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(Landroid/content/Context;I)I

    move-result v2

    iput v2, v1, Landroid/widget/GridLayout$LayoutParams;->height:I

    .line 165
    invoke-virtual {v10, v6, v1}, Landroid/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    new-instance v4, Lcom/jmgo/setting/recovery/DashboardUnifiedController;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v1, v4

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 p1, v4

    move-object/from16 v4, p2

    move-object/from16 v16, v6

    move-object v6, v10

    move/from16 v17, v7

    move-object/from16 v7, v16

    :try_start_1
    invoke-direct/range {v1 .. v7}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;-><init>(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/DashboardTelemetry;Lcom/jmgo/setting/recovery/DashboardCustomizer;Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;Landroid/widget/GridLayout;Landroid/widget/FrameLayout;)V

    .line 168
    invoke-virtual/range {p1 .. p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->render()V

    .line 169
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->applyPanel(Landroid/app/Dialog;)V

    .line 170
    invoke-virtual/range {p0 .. p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 171
    invoke-virtual/range {p0 .. p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda12;

    move-object/from16 v2, p1

    invoke-direct {v1, v2}, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda12;-><init>(Lcom/jmgo/setting/recovery/DashboardUnifiedController;)V

    .line 172
    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V

    goto :goto_2

    .line 170
    :cond_3
    move-object/from16 v2, p1

    .line 180
    :goto_2
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->active:Ljava/lang/ref/WeakReference;

    .line 181
    const-string v0, "FIXED_GRID_MOUNTED cells=24 rows=6 height=412"

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 182
    return-object v2

    .line 183
    :catchall_0
    move-exception v0

    goto :goto_3

    :catchall_1
    move-exception v0

    move/from16 v17, v7

    .line 186
    :goto_3
    invoke-virtual {v10}, Landroid/widget/GridLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne v1, v11, :cond_4

    invoke-virtual {v11, v10}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 187
    :cond_4
    invoke-virtual {v10}, Landroid/widget/GridLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_5

    invoke-static {v12, v14}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v11, v10, v1, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 188
    :cond_5
    if-eqz v15, :cond_6

    move/from16 v3, v17

    invoke-virtual {v15, v3}, Landroid/view/View;->setVisibility(I)V

    .line 189
    :cond_6
    const/16 v1, 0x1b

    invoke-static {v9, v1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(Landroid/content/Context;I)I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v10, v1}, Landroid/widget/GridLayout;->setTranslationY(F)V

    .line 190
    const-string v1, "ONE_GRID_MOUNT_FAILED_ROLLBACK"

    invoke-static {v8, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 191
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unified grid mount failed; restored OEM"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 125
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Native OEM card template incompatible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 121
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unified OEM card XML absent"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 115
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unexpected KD11CN dashboard layout"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 110
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unified dashboard supports KD11CN only"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private key(Landroid/view/KeyEvent;)Z
    .locals 11

    .line 863
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "INPUT_TIMING_DASH_RX key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " action="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 864
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " deliveryMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 865
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 863
    const-string v1, "JMGO_UNIFIED_GRID"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 866
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    .line 867
    iget-boolean v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moving:Z

    const/4 v3, 0x1

    if-nez v2, :cond_0

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->routeSettingsDown(Landroid/view/KeyEvent;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v3

    .line 868
    :cond_0
    iget-boolean v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moving:Z

    if-nez v2, :cond_1

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->routeTopRowUp(Landroid/view/KeyEvent;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v3

    .line 869
    :cond_1
    iget-boolean v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moving:Z

    const/16 v4, 0x42

    const/16 v5, 0x17

    const/16 v6, 0x14

    const/16 v7, 0x13

    const/16 v8, 0x16

    const/16 v9, 0x15

    const/4 v10, 0x0

    if-eqz v2, :cond_b

    .line 870
    const/4 v2, 0x4

    if-ne v0, v2, :cond_3

    .line 871
    if-ne v1, v3, :cond_2

    iput-boolean v10, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moving:Z

    iget p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moveOrigin:I

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->restoreFocus(I)V

    .line 872
    :cond_2
    return v3

    .line 874
    :cond_3
    if-eq v0, v9, :cond_9

    if-eq v0, v8, :cond_9

    if-eq v0, v7, :cond_9

    if-ne v0, v6, :cond_4

    goto :goto_2

    .line 879
    :cond_4
    if-eq v0, v4, :cond_6

    if-ne v0, v5, :cond_5

    goto :goto_0

    .line 894
    :cond_5
    return v10

    .line 880
    :cond_6
    :goto_0
    if-ne v1, v3, :cond_8

    .line 881
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->snapshot()[Ljava/lang/String;

    move-result-object p1

    .line 882
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moveTarget:I

    iget v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moveOrigin:I

    .line 883
    iput-boolean v10, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moving:Z

    .line 884
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v2, v1, v0}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->move(II)Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-direct {p0, p1, v0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->saveAndRebuild([Ljava/lang/String;I)Z

    goto :goto_1

    .line 886
    :cond_7
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s116:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 888
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 889
    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->restoreFocus(I)V

    .line 892
    :cond_8
    :goto_1
    return v3

    .line 876
    :cond_9
    :goto_2
    if-nez v1, :cond_a

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_a

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->navigate(I)Z

    .line 877
    :cond_a
    return v3

    .line 896
    :cond_b
    if-eq v0, v9, :cond_17

    if-eq v0, v8, :cond_17

    if-eq v0, v7, :cond_17

    if-ne v0, v6, :cond_c

    goto/16 :goto_4

    .line 910
    :cond_c
    if-eq v0, v5, :cond_d

    if-eq v0, v4, :cond_d

    const/16 p1, 0xa0

    if-eq v0, p1, :cond_d

    .line 911
    return v10

    .line 912
    :cond_d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->ignoreUntil:J

    cmp-long p1, v4, v6

    if-gez p1, :cond_e

    return v3

    .line 913
    :cond_e
    const-wide/16 v4, 0x339

    const-wide/16 v6, 0x0

    if-nez v1, :cond_11

    .line 914
    iget-wide v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pressedAt:J

    cmp-long p1, v0, v6

    if-eqz p1, :cond_f

    return v3

    .line 915
    :cond_f
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->currentIndex()I

    move-result p1

    .line 916
    if-gez p1, :cond_10

    return v10

    .line 917
    :cond_10
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pressedAt:J

    iput p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pressedIndex:I

    iput-boolean v10, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->longFired:Z

    .line 918
    new-instance p1, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda2;-><init>(Lcom/jmgo/setting/recovery/DashboardUnifiedController;)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->holdTask:Ljava/lang/Runnable;

    .line 925
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->holdTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 926
    return v3

    .line 928
    :cond_11
    if-ne v1, v3, :cond_16

    .line 929
    iget-wide v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pressedAt:J

    cmp-long p1, v0, v6

    if-nez p1, :cond_12

    return v10

    .line 930
    :cond_12
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->holdTask:Ljava/lang/Runnable;

    if-eqz p1, :cond_13

    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->holdTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 931
    :cond_13
    iget p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pressedIndex:I

    .line 932
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v8, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pressedAt:J

    sub-long/2addr v0, v8

    cmp-long v0, v0, v4

    if-ltz v0, :cond_14

    move v10, v3

    .line 933
    :cond_14
    iput-wide v6, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pressedAt:J

    const/4 v0, -0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pressedIndex:I

    .line 934
    if-eqz v10, :cond_15

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->showMenu(I)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v4, 0x384

    add-long/2addr v0, v4

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->ignoreUntil:J

    goto :goto_3

    .line 935
    :cond_15
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->click(I)V

    .line 936
    :goto_3
    return v3

    .line 938
    :cond_16
    return v10

    .line 898
    :cond_17
    :goto_4
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->currentIndex()I

    move-result v2

    .line 899
    if-nez v1, :cond_1a

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_1a

    .line 900
    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->navigate(I)Z

    move-result p1

    .line 904
    if-nez p1, :cond_19

    if-ltz v2, :cond_18

    goto :goto_5

    :cond_18
    move v3, v10

    :cond_19
    :goto_5
    return v3

    .line 906
    :cond_1a
    if-nez v1, :cond_1c

    if-ltz v2, :cond_1b

    goto :goto_6

    :cond_1b
    move v3, v10

    :goto_6
    return v3

    .line 908
    :cond_1c
    if-ltz v2, :cond_1d

    goto :goto_7

    :cond_1d
    move v3, v10

    :goto_7
    return v3
.end method

.method static synthetic lambda$install$0(Lcom/jmgo/setting/recovery/DashboardUnifiedController;Z)V
    .locals 1

    .line 173
    if-eqz p1, :cond_0

    iget p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pendingFocus:I

    if-ltz p1, :cond_0

    .line 174
    iget p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pendingFocus:I

    .line 175
    const/4 v0, -0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pendingFocus:I

    .line 176
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->restoreFocus(I)V

    .line 178
    :cond_0
    return-void
.end method

.method static synthetic lambda$makeNativeAction$2(Landroid/view/View$OnClickListener;Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 227
    const-string v0, "invoke"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-object p2

    .line 228
    :cond_0
    const-string p0, "toString"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "Unified JMGO native action"

    return-object p0

    .line 229
    :cond_1
    const-string p0, "hashCode"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {p3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 230
    :cond_2
    const-string p0, "equals"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const/4 p0, 0x0

    aget-object p1, p5, p0

    if-ne p3, p1, :cond_3

    const/4 p0, 0x1

    :cond_3
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 231
    :cond_4
    return-object p2
.end method

.method static synthetic lambda$makeVacant$3(ILandroid/view/View;Z)V
    .locals 1

    .line 338
    if-eqz p2, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 339
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "FIXED_GRID_VACANCY_FOCUS slot="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " focused="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_UNIFIED_GRID"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    return-void
.end method

.method private makeNativeAction(Ljava/lang/String;I)Landroid/view/View;
    .locals 7

    .line 196
    const-string v0, "JMGO_UNIFIED_GRID"

    const-string v1, "stock:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 197
    iget-object p2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->actions:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->unifiedNativeTile(I)Landroid/view/View;

    move-result-object p2

    .line 198
    if-eqz p2, :cond_0

    invoke-direct {p0, p2, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->compactNativeTile(Landroid/view/View;Ljava/lang/String;)V

    .line 199
    :cond_0
    return-object p2

    .line 201
    :cond_1
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    .line 202
    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 201
    const-string v3, "jmgo_unified_oem_card"

    const-string v4, "layout"

    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 203
    if-eqz v1, :cond_6

    .line 204
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->grid:Landroid/widget/GridLayout;

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 205
    const-string v2, "empty"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s63:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->actions:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    invoke-virtual {v2, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->unifiedLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 206
    :goto_0
    if-eqz v2, :cond_3

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s117:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 207
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s118:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 208
    :cond_3
    :try_start_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "setTitleString"

    const-class v5, Ljava/lang/String;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 209
    goto :goto_1

    :catch_0
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Native title setter failed "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 210
    :goto_1
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->iconFor(Ljava/lang/String;)I

    move-result v2

    .line 211
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "setIcon"

    const-class v5, Ljava/lang/Integer;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 212
    goto :goto_2

    :catch_1
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Native icon setter failed "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 213
    :goto_2
    const-string v2, "app:"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 215
    :try_start_2
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 216
    const-string v3, "ivIcon"

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->id(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 217
    instance-of v4, v3, Landroid/widget/ImageView;

    if-eqz v4, :cond_4

    check-cast v3, Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 218
    :cond_4
    goto :goto_3

    :catch_2
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "App icon unavailable "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 220
    :cond_5
    :goto_3
    new-instance v2, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0, p2}, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda13;-><init>(Lcom/jmgo/setting/recovery/DashboardUnifiedController;I)V

    .line 221
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 223
    :try_start_3
    const-string p2, "kotlin.jvm.functions.Function1"

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    .line 224
    const-string v3, "kotlin.Unit"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "INSTANCE"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 225
    invoke-virtual {p2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    filled-new-array {p2}, [Ljava/lang/Class;

    move-result-object v5

    new-instance v6, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda14;

    invoke-direct {v6, v2, v1, v3}, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda14;-><init>(Landroid/view/View$OnClickListener;Landroid/view/View;Ljava/lang/Object;)V

    invoke-static {v4, v5, v6}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v2

    .line 233
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "setOnClickAction"

    filled-new-array {p2}, [Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {v3, v4, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 236
    goto :goto_4

    .line 234
    :catchall_0
    move-exception p2

    .line 235
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NATIVE_CLICK_CALLBACK_UNAVAILABLE "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 237
    :goto_4
    invoke-direct {p0, v1, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->compactNativeTile(Landroid/view/View;Ljava/lang/String;)V

    .line 238
    return-object v1

    .line 203
    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Native unified XML template unavailable"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private makeVacant(I)Landroid/view/View;
    .locals 4

    .line 326
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 327
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 328
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setFocusableInTouchMode(Z)V

    .line 329
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 330
    const-string v2, "+"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 331
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 332
    const/high16 v2, 0x41e00000    # 28.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 333
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 334
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 335
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 336
    const v1, 0xdffffff

    const v2, -0x2a1a01

    invoke-direct {p0, v1, v2}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->outline(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 337
    new-instance v1, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda3;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 341
    new-instance v1, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda4;-><init>(Lcom/jmgo/setting/recovery/DashboardUnifiedController;I)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 342
    return-object v0
.end method

.method private menuText(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 770
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 771
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const p1, -0xe0e12

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 772
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 773
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 774
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-static {p1, v1, v1}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 775
    return-object v0
.end method

.method private modify(ILjava/lang/String;)Z
    .locals 3

    .line 728
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->snapshot()[Ljava/lang/String;

    move-result-object v0

    .line 730
    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v2, p1, p2}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->replace(ILjava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 731
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s119:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 733
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 734
    return v1

    .line 736
    :cond_0
    invoke-direct {p0, v0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->saveAndRebuild([Ljava/lang/String;I)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 737
    :catch_0
    move-exception p1

    .line 738
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FIXED_GRID_SELECTION_REJECTED "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "JMGO_UNIFIED_GRID"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 739
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s120:Ljava/lang/String;

    invoke-static/range {p2 .. p2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 740
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 741
    return v1
.end method

.method private navigate(I)Z
    .locals 9

    .line 822
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moving:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moveTarget:I

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->currentIndex()I

    move-result v0

    .line 823
    :goto_0
    const/4 v1, 0x0

    if-ltz v0, :cond_5

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v2, v0}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->isAnchor(I)Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_1

    .line 827
    :cond_1
    iget v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisOwner:I

    if-eq v2, v0, :cond_2

    .line 828
    iput v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisOwner:I

    .line 829
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-static {v2, v0}, Lcom/jmgo/setting/recovery/AxisFocusNavigator;->naturalAxis(Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;I)I

    move-result v2

    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisColumn:I

    .line 831
    :cond_2
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    iget v3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisColumn:I

    .line 832
    invoke-static {v2, v0, v3, p1}, Lcom/jmgo/setting/recovery/AxisFocusNavigator;->next(Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;III)Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;

    move-result-object v2

    .line 833
    const-string v3, " lane="

    const-string v4, "JMGO_UNIFIED_GRID"

    if-nez v2, :cond_3

    .line 834
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "AXIS_FOCUS_EDGE from="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisColumn:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " key="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 836
    return v1

    .line 838
    :cond_3
    iget v1, v2, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;->index:I

    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisOwner:I

    .line 839
    iget v1, v2, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;->axis:I

    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisColumn:I

    .line 840
    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moving:Z

    if-eqz v1, :cond_4

    iget v1, v2, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;->index:I

    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moveTarget:I

    .line 841
    :cond_4
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 842
    iget v1, v2, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;->index:I

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->restoreFocus(I)V

    .line 843
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "INPUT_TIMING_DASH_FOCUS_DURATION_MS "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 844
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v5

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 843
    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 845
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "AXIS_FOCUS_MOVE from="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " to="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v5, v2, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;->index:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisColumn:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " direction="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " fromKey="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    .line 847
    invoke-virtual {v1, v0}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " toKey="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    iget v1, v2, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;->index:I

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 845
    invoke-static {v4, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 848
    const/4 p1, 0x1

    return p1

    .line 823
    :cond_5
    :goto_1
    return v1
.end method

.method private occupied(I)Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 680
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 681
    const-string v1, "__quick.settings_full__"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 682
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x18

    if-ge v1, v2, :cond_2

    .line 683
    if-eq v1, p1, :cond_1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v2, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->isAnchor(I)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 684
    :cond_0
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v2, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object v2

    .line 685
    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pickerId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 686
    if-eqz v2, :cond_1

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 682
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 688
    :cond_2
    return-object v0
.end method

.method public static onDialogKey(Landroid/app/Dialog;Landroid/view/KeyEvent;)Z
    .locals 2

    .line 858
    sget-object v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;

    .line 859
    if-eqz v0, :cond_1

    iget-object v1, v0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dialog:Landroid/app/Dialog;

    if-ne v1, p0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 860
    :cond_0
    invoke-direct {v0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->key(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    .line 859
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private outline(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 100
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 101
    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 102
    if-eqz p2, :cond_0

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 103
    :cond_0
    return-object v0
.end method

.method private pickerId(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 691
    const-string v0, "history"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "__dash.history__"

    return-object p1

    .line 692
    :cond_0
    const-string v0, "stock:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "__dash.stock."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "__"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 693
    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->actions:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->unifiedPickerId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private remove(I)V
    .locals 2

    .line 766
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->snapshot()[Ljava/lang/String;

    move-result-object v0

    .line 767
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v1, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->remove(I)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, v0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->saveAndRebuild([Ljava/lang/String;I)Z

    .line 768
    :cond_0
    return-void
.end method

.method private res(Ljava/lang/String;)I
    .locals 3

    .line 94
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private resetAll(I)V
    .locals 2

    .line 761
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->snapshot()[Ljava/lang/String;

    move-result-object v0

    .line 762
    invoke-static {}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->defaults()Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    .line 763
    const/16 v1, 0x17

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->saveAndRebuild([Ljava/lang/String;I)Z

    .line 764
    return-void
.end method

.method private restoreFocus(I)V
    .locals 4

    .line 647
    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 v1, 0x17

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 648
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->findIndexView(I)Landroid/view/View;

    move-result-object v1

    .line 649
    if-eqz v1, :cond_5

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->cursorAnchor:Landroid/view/View;

    if-nez v2, :cond_0

    goto/16 :goto_1

    .line 650
    :cond_0
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->visuallySelected:Landroid/view/View;

    if-eq v2, v1, :cond_2

    .line 651
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->visuallySelected:Landroid/view/View;

    const-string v3, "empty"

    if-eqz v2, :cond_1

    .line 652
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->visuallySelected:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setSelected(Z)V

    .line 653
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->logicalIndex:I

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    iget v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->logicalIndex:I

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 654
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->visuallySelected:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 656
    :cond_1
    iput-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->visuallySelected:Landroid/view/View;

    .line 657
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->visuallySelected:Landroid/view/View;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/view/View;->setSelected(Z)V

    .line 659
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 661
    :cond_2
    iput p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->logicalIndex:I

    .line 662
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->cursorAnchor:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->hasFocus()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    .line 663
    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pendingFocus:I

    .line 664
    return-void

    .line 666
    :cond_3
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->cursorAnchor:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 667
    iput p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pendingFocus:I

    .line 668
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 669
    new-instance v1, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, v0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda5;-><init>(Lcom/jmgo/setting/recovery/DashboardUnifiedController;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 676
    goto :goto_0

    :cond_4
    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pendingFocus:I

    .line 677
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LIGHT_CURSOR_NATIVE_FOCUS_ONCE slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "JMGO_UNIFIED_GRID"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 678
    return-void

    .line 649
    :cond_5
    :goto_1
    return-void
.end method

.method private routeSettingsDown(Landroid/view/KeyEvent;)Z
    .locals 6

    .line 497
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x14

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 498
    iput-boolean v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->headerDownHandled:Z

    .line 499
    return v2

    .line 501
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->headerDownHandled:Z

    if-eqz v0, :cond_1

    .line 502
    iput-boolean v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->headerDownHandled:Z

    return v1

    .line 504
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_7

    .line 505
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 506
    :cond_2
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dialog:Landroid/app/Dialog;

    const-string v0, "title_setting"

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->id(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 507
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getCurrentFocus()Landroid/view/View;

    move-result-object v0

    .line 508
    if-nez v0, :cond_3

    return v2

    .line 509
    :cond_3
    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->telemetry:Lcom/jmgo/setting/recovery/DashboardTelemetry;

    invoke-virtual {v3, v0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->networkHeaderIndex(Landroid/view/View;)I

    move-result v3

    .line 510
    const-string v4, "JMGO_UNIFIED_GRID"

    if-ne v3, v1, :cond_4

    .line 511
    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->headerDownHandled:Z

    .line 512
    iget-object v5, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->telemetry:Lcom/jmgo/setting/recovery/DashboardTelemetry;

    invoke-virtual {v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->focusBluetooth()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 513
    const-string p1, "HEADER_WIFI_DOWN_TO_BLUETOOTH"

    invoke-static {v4, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 514
    return v1

    .line 517
    :cond_4
    if-nez v3, :cond_6

    if-eqz p1, :cond_5

    invoke-direct {p0, v0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->focusInside(Landroid/view/View;Landroid/view/View;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 518
    :cond_5
    return v2

    .line 520
    :cond_6
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->brightnessIndex()I

    move-result p1

    .line 521
    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->headerDownHandled:Z

    .line 522
    iput p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisOwner:I

    .line 523
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-static {v0, p1}, Lcom/jmgo/setting/recovery/AxisFocusNavigator;->naturalAxis(Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;I)I

    move-result v0

    iput v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisColumn:I

    .line 524
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->restoreFocus(I)V

    .line 525
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SETTINGS_DOWN_BRIGHTNESS slot="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " key="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    .line 526
    invoke-virtual {v2, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 525
    invoke-static {v4, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 527
    return v1

    .line 505
    :cond_7
    :goto_0
    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->headerDownHandled:Z

    return p1
.end method

.method private routeTopRowUp(Landroid/view/KeyEvent;)Z
    .locals 4

    .line 536
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x13

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 537
    iput-boolean v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->headerUpHandled:Z

    .line 538
    return v2

    .line 540
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->headerUpHandled:Z

    if-eqz v0, :cond_1

    .line 541
    iput-boolean v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->headerUpHandled:Z

    .line 542
    return v1

    .line 544
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_6

    .line 545
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    .line 546
    :cond_2
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->currentIndex()I

    move-result p1

    .line 547
    if-ltz p1, :cond_5

    div-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_3

    goto :goto_0

    .line 548
    :cond_3
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dialog:Landroid/app/Dialog;

    const-string v3, "title_setting"

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->id(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 549
    if-nez v0, :cond_4

    return v2

    .line 550
    :cond_4
    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->headerUpHandled:Z

    .line 551
    rem-int/lit8 v2, p1, 0x4

    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisColumn:I

    .line 552
    const/4 v2, -0x1

    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisOwner:I

    .line 553
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->clearLogicalSelection()V

    .line 554
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 555
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TOP_ROW_UP_SETTINGS from="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " key="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    .line 556
    invoke-virtual {v2, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 555
    const-string v0, "JMGO_UNIFIED_GRID"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 557
    return v1

    .line 547
    :cond_5
    :goto_0
    return v2

    .line 545
    :cond_6
    :goto_1
    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->headerUpHandled:Z

    return p1
.end method

.method private saveAndRebuild([Ljava/lang/String;I)Z
    .locals 4

    .line 746
    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->render()V

    .line 747
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/UnifiedDashboardStore;->commitFixed(Landroid/content/Context;Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 749
    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->restoreFocus(I)V

    .line 750
    const/4 p1, 0x1

    return p1

    .line 748
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "SharedPreferences.commit failed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 751
    :catchall_0
    move-exception v0

    .line 752
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    const-string v2, "dashboard"

    const-string v3, "save_rebuild"

    invoke-static {v1, v2, v3, v0}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->failure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 753
    const-string v1, "JMGO_UNIFIED_GRID"

    const-string v2, "FIXED_GRID_SAVE_ROLLBACK"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 754
    new-instance v0, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-direct {v0, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;-><init>([Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    .line 755
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->render()V

    .line 756
    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->restoreFocus(I)V

    .line 757
    const/4 p1, 0x0

    return p1
.end method

.method private showMenu(I)V
    .locals 9

    .line 778
    if-ltz p1, :cond_7

    const/16 v0, 0x18

    if-lt p1, v0, :cond_0

    goto/16 :goto_2

    .line 779
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object v0

    .line 780
    const-string v1, "empty"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->choose(I)V

    return-void

    .line 781
    :cond_1
    new-instance v1, Landroid/app/Dialog;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 782
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 783
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 784
    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v4

    invoke-virtual {v3, v5, v6, v7, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 785
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 786
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-static {v2}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayPanel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 787
    const-string v2, "history"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 788
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s121:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->actions:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    invoke-virtual {v2, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->unifiedLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 787
    :goto_0
    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->menuText(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 789
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 790
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x28

    invoke-direct {p0, v5}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 791
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s122:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s72:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s74:Ljava/lang/String;

    invoke-static/range {v5 .. v5}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s71:Ljava/lang/String;

    invoke-static/range {v7 .. v7}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v5, v7, v0, v4}, [Ljava/lang/String;

    move-result-object v0

    .line 792
    move v4, v2

    :goto_1
    const/4 v5, 0x4

    if-ge v4, v5, :cond_4

    .line 793
    nop

    .line 794
    aget-object v5, v0, v4

    invoke-direct {p0, v5}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->menuText(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 795
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x2d

    invoke-direct {p0, v8}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v8

    invoke-direct {v7, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 796
    const/4 v8, 0x6

    invoke-direct {p0, v8}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v3, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 797
    new-instance v7, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/DashboardUnifiedController;)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 799
    new-instance v7, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda1;

    invoke-direct {v7, p0, v1, v4, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/DashboardUnifiedController;Landroid/app/Dialog;II)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 810
    if-nez v4, :cond_3

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v7, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda8;

    invoke-direct {v7, v5}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda8;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    .line 792
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 812
    :cond_4
    invoke-virtual {v1, v3}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 813
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 814
    if-eqz p1, :cond_5

    .line 815
    const/16 v0, 0x7f6

    invoke-virtual {p1, v0}, Landroid/view/Window;->setType(I)V

    .line 816
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 818
    :cond_5
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 819
    if-eqz p1, :cond_6

    const/16 v0, 0x12c

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v0

    const/4 v1, -0x2

    invoke-virtual {p1, v0, v1}, Landroid/view/Window;->setLayout(II)V

    .line 820
    :cond_6
    return-void

    .line 778
    :cond_7
    :goto_2
    return-void
.end method


# virtual methods
.method synthetic lambda$choose$10$com-jmgo-setting-recovery-DashboardUnifiedController(II)V
    .locals 0

    .line 709
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->resetAll(I)V

    return-void
.end method

.method synthetic lambda$choose$11$com-jmgo-setting-recovery-DashboardUnifiedController(Ljava/lang/String;ILjava/lang/String;)Z
    .locals 2

    .line 714
    const-string v0, "__quick.settings_stock__"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 715
    const-string p2, "stock:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    return p2

    .line 716
    :cond_0
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    sget-object p3, Lcom/jmgo/setting/plus/Tr;->s123:Ljava/lang/String;

    invoke-static/range {p3 .. p3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 717
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 718
    return v1

    .line 720
    :cond_1
    invoke-direct {p0, p3}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 721
    if-nez p1, :cond_2

    return v1

    .line 722
    :cond_2
    invoke-direct {p0, p2, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->modify(ILjava/lang/String;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$click$5$com-jmgo-setting-recovery-DashboardUnifiedController()V
    .locals 1

    .line 370
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->refreshOemTiles()V

    .line 371
    :cond_0
    return-void
.end method

.method synthetic lambda$key$14$com-jmgo-setting-recovery-DashboardUnifiedController()V
    .locals 6

    .line 919
    iget-wide v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pressedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->longFired:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 920
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->longFired:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v4, 0x384

    add-long/2addr v0, v4

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->ignoreUntil:J

    .line 921
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pressedIndex:I

    .line 922
    iput-wide v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pressedAt:J

    const/4 v1, -0x1

    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pressedIndex:I

    .line 923
    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->showMenu(I)V

    .line 924
    return-void

    .line 919
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$makeNativeAction$1$com-jmgo-setting-recovery-DashboardUnifiedController(ILandroid/view/View;)V
    .locals 0

    .line 220
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->click(I)V

    return-void
.end method

.method synthetic lambda$makeVacant$4$com-jmgo-setting-recovery-DashboardUnifiedController(ILandroid/view/View;)V
    .locals 0

    .line 341
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->choose(I)V

    return-void
.end method

.method synthetic lambda$render$6$com-jmgo-setting-recovery-DashboardUnifiedController(ILandroid/view/View;)V
    .locals 0

    .line 420
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->showMenu(I)V

    return-void
.end method

.method synthetic lambda$render$7$com-jmgo-setting-recovery-DashboardUnifiedController(ILandroid/view/View;)Z
    .locals 0

    .line 422
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->showMenu(I)V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$render$8$com-jmgo-setting-recovery-DashboardUnifiedController()V
    .locals 0

    .line 452
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->auditCardBounds()V

    return-void
.end method

.method synthetic lambda$restoreFocus$9$com-jmgo-setting-recovery-DashboardUnifiedController(Landroid/view/View;)V
    .locals 1

    .line 670
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->hasWindowFocus()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->cursorAnchor:Landroid/view/View;

    if-eqz p1, :cond_0

    .line 672
    const/4 p1, -0x1

    iput p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->pendingFocus:I

    .line 673
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->cursorAnchor:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 675
    :cond_0
    return-void
.end method

.method synthetic lambda$showMenu$12$com-jmgo-setting-recovery-DashboardUnifiedController(Landroid/view/View;Z)V
    .locals 2

    .line 798
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, p2, v1}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method synthetic lambda$showMenu$13$com-jmgo-setting-recovery-DashboardUnifiedController(Landroid/app/Dialog;IILandroid/view/View;)V
    .locals 0

    .line 800
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 801
    if-nez p2, :cond_0

    invoke-direct {p0, p3}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->choose(I)V

    goto :goto_0

    .line 802
    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    .line 803
    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moving:Z

    iput p3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moveOrigin:I

    iput p3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->moveTarget:I

    .line 804
    invoke-direct {p0, p3}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->restoreFocus(I)V

    .line 805
    iget-object p2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    sget-object p3, Lcom/jmgo/setting/plus/Tr;->s124:Ljava/lang/String;

    invoke-static/range {p3 .. p3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 807
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 808
    :cond_1
    const/4 p1, 0x2

    if-ne p2, p1, :cond_2

    invoke-direct {p0, p3}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->remove(I)V

    .line 809
    :cond_2
    :goto_0
    return-void
.end method

.method refreshOemTiles()V
    .locals 5

    .line 851
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->views:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 852
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->views:Ljava/util/IdentityHashMap;

    invoke-virtual {v2, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 853
    const/16 v3, 0x18

    if-ge v2, v3, :cond_0

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v3, v2}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->isAnchor(I)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 854
    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->actions:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v4, v2}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->get(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->unifiedRefreshTile(Landroid/view/View;Ljava/lang/String;)V

    .line 855
    :cond_0
    goto :goto_0

    .line 856
    :cond_1
    return-void
.end method

.method render()V
    .locals 14

    .line 380
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->views:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->clear()V

    .line 381
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->visuallySelected:Landroid/view/View;

    .line 382
    const/4 v1, -0x1

    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->logicalIndex:I

    .line 383
    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->cursorAnchor:Landroid/view/View;

    .line 386
    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisColumn:I

    .line 387
    iput v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->axisOwner:I

    .line 388
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->telemetry:Lcom/jmgo/setting/recovery/DashboardTelemetry;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->resetUnifiedTelemetryRefs()V

    .line 389
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->canvas:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 390
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->board:Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->tiles()Ljava/util/List;

    move-result-object v0

    .line 391
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v3, 0x33

    const/16 v4, 0x8

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v2, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;

    .line 393
    iget-object v8, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->key:Ljava/lang/String;

    const-string v9, "empty"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-string v10, "metric:"

    const-string v11, "history"

    if-eqz v8, :cond_0

    iget v8, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->index:I

    invoke-direct {p0, v8}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->makeVacant(I)Landroid/view/View;

    move-result-object v8

    goto :goto_1

    .line 394
    :cond_0
    iget-object v8, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->key:Ljava/lang/String;

    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    iget-object v8, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->telemetry:Lcom/jmgo/setting/recovery/DashboardTelemetry;

    invoke-virtual {v8}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->makeUnifiedHistory()Landroid/view/View;

    move-result-object v8

    goto :goto_1

    .line 395
    :cond_1
    iget-object v8, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->key:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 396
    iget-object v8, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->telemetry:Lcom/jmgo/setting/recovery/DashboardTelemetry;

    iget-object v12, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->key:Ljava/lang/String;

    const/4 v13, 0x7

    invoke-virtual {v12, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v8, v12}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->makeUnifiedMetric(I)Landroid/view/View;

    move-result-object v8

    goto :goto_1

    .line 397
    :cond_2
    iget-object v8, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->key:Ljava/lang/String;

    iget v12, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->index:I

    invoke-direct {p0, v8, v12}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->makeNativeAction(Ljava/lang/String;I)Landroid/view/View;

    move-result-object v8

    .line 398
    :goto_1
    if-eqz v8, :cond_a

    .line 403
    invoke-virtual {v8, v5}, Landroid/view/View;->setTranslationY(F)V

    .line 404
    invoke-virtual {v8, v5}, Landroid/view/View;->setTranslationX(F)V

    .line 405
    invoke-virtual {v8, v6}, Landroid/view/View;->setFocusable(Z)V

    .line 406
    invoke-virtual {v8, v6}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 407
    instance-of v5, v8, Landroid/view/ViewGroup;

    if-eqz v5, :cond_3

    .line 408
    move-object v5, v8

    check-cast v5, Landroid/view/ViewGroup;

    const/high16 v12, 0x60000

    invoke-virtual {v5, v12}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    .line 410
    :cond_3
    invoke-virtual {v8}, Landroid/view/View;->getId()I

    move-result v5

    if-ne v5, v1, :cond_4

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v5

    invoke-virtual {v8, v5}, Landroid/view/View;->setId(I)V

    .line 411
    :cond_4
    iget-object v5, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->key:Ljava/lang/String;

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    .line 416
    iget v5, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->span:I

    if-le v5, v7, :cond_5

    move v6, v7

    :cond_5
    invoke-static {v8, v6}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->decorateCard(Landroid/view/View;Z)V

    .line 418
    :cond_6
    iget v5, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->index:I

    .line 419
    iget-object v6, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->key:Ljava/lang/String;

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    iget-object v6, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->key:Ljava/lang/String;

    invoke-virtual {v6, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 420
    :cond_7
    new-instance v6, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda8;

    invoke-direct {v6, p0, v5}, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda8;-><init>(Lcom/jmgo/setting/recovery/DashboardUnifiedController;I)V

    invoke-virtual {v8, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 421
    :cond_8
    iget-object v6, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->key:Ljava/lang/String;

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    .line 422
    new-instance v6, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda9;

    invoke-direct {v6, p0, v5}, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda9;-><init>(Lcom/jmgo/setting/recovery/DashboardUnifiedController;I)V

    invoke-virtual {v8, v6}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 426
    :cond_9
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    iget v6, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->span:I

    const/16 v9, 0x3e

    mul-int/2addr v6, v9

    iget v10, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->span:I

    sub-int/2addr v10, v7

    mul-int/2addr v10, v4

    add-int/2addr v6, v10

    .line 427
    invoke-direct {p0, v6}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v4

    invoke-direct {p0, v9}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v6

    invoke-direct {v5, v4, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 428
    iput v3, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 429
    iget v3, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->column:I

    mul-int/lit8 v3, v3, 0x46

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v3

    iput v3, v5, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 430
    iget v3, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->row:I

    mul-int/lit8 v3, v3, 0x46

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->dp(I)I

    move-result v3

    iput v3, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 431
    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->canvas:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v8, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 432
    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->views:Ljava/util/IdentityHashMap;

    iget v2, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->index:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v8, v2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 433
    goto/16 :goto_0

    .line 398
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Missing tile "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v2, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard$Tile;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 436
    :cond_b
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 437
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setId(I)V

    .line 438
    invoke-virtual {v0, v7}, Landroid/view/View;->setFocusable(Z)V

    .line 439
    invoke-virtual {v0, v7}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 440
    invoke-virtual {v0, v5}, Landroid/view/View;->setAlpha(F)V

    .line 441
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 442
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 443
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->canvas:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->cursorAnchor:Landroid/view/View;

    .line 445
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->bindSettingsDownToBrightness()V

    .line 446
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FIXED_GRID_RENDER cells=24 rows=6 views="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->views:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " boardWidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x110

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "dp height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x19c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "dp side="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "dp gap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "dp top="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x58

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "dp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO_UNIFIED_GRID"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->canvas:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController$$ExternalSyntheticLambda10;-><init>(Lcom/jmgo/setting/recovery/DashboardUnifiedController;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 453
    return-void
.end method
