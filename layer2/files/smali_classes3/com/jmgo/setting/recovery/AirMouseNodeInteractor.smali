.class public final Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;
.super Ljava/lang/Object;
.source "AirMouseNodeInteractor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;
    }
.end annotation


# static fields
.field private static final NODE_CAP:I = 0x140

.field private static final TAG:Ljava/lang/String; = "JMGO_V69_MOUSE_NODE"


# instance fields
.field private final host:Landroid/accessibilityservice/AccessibilityService;

.field private lastFocusAt:J

.field private lastFocusIdentity:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;->lastFocusAt:J

    .line 18
    const-string v0, ""

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;->lastFocusIdentity:Ljava/lang/String;

    .line 19
    iput-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;->host:Landroid/accessibilityservice/AccessibilityService;

    return-void
.end method

.method private best(IIZ)Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;
    .locals 8

    .line 45
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;->host:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v1}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    nop

    .line 47
    if-nez v2, :cond_0

    return-object v0

    .line 48
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 49
    const/4 v3, 0x0

    filled-new-array {v3}, [I

    move-result-object v7

    const/4 v5, 0x0

    move v3, p1

    move v4, p2

    move-object v6, v1

    invoke-static/range {v2 .. v7}, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;->collect(Landroid/view/accessibility/AccessibilityNodeInfo;IIILjava/util/List;[I)V

    .line 50
    new-instance v2, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$$ExternalSyntheticLambda0;

    invoke-direct {v2, p3}, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$$ExternalSyntheticLambda0;-><init>(Z)V

    invoke-static {v2}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v2

    new-instance v3, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$$ExternalSyntheticLambda1;-><init>()V

    .line 51
    invoke-interface {v2, v3}, Ljava/util/Comparator;->thenComparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v2

    new-instance v3, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$$ExternalSyntheticLambda2;-><init>()V

    .line 52
    invoke-interface {v2, v3}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v2

    .line 50
    invoke-interface {v1, v2}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 53
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;

    .line 54
    iget-object v3, v2, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v3, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_2

    if-eqz p3, :cond_1

    iget-object v3, v2, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    return-object v2

    .line 55
    :cond_2
    goto :goto_0

    .line 56
    :cond_3
    return-object v0

    .line 46
    :catchall_0
    move-exception p1

    const-string p2, "JMGO_V69_MOUSE_NODE"

    const-string p3, "No window root"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private static collect(Landroid/view/accessibility/AccessibilityNodeInfo;IIILjava/util/List;[I)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "III",
            "Ljava/util/List<",
            "Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;",
            ">;[I)V"
        }
    .end annotation

    .line 28
    move-object/from16 v1, p0

    move/from16 v2, p3

    if-eqz v1, :cond_7

    const/4 v9, 0x0

    aget v0, p5, v9

    add-int/lit8 v3, v0, 0x1

    aput v3, p5, v9

    const/16 v10, 0x140

    if-gt v0, v10, :cond_7

    const/16 v0, 0x1a

    if-le v2, v0, :cond_0

    goto/16 :goto_6

    .line 29
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 31
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v3

    if-nez v3, :cond_1

    return-void

    .line 32
    :cond_1
    invoke-virtual {v1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 33
    move/from16 v11, p1

    move/from16 v12, p2

    invoke-virtual {v0, v11, v12}, Landroid/graphics/Rect;->contains(II)Z

    move-result v3

    if-nez v3, :cond_2

    return-void

    .line 34
    :cond_2
    invoke-virtual/range {p0 .. p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v3

    const/4 v13, 0x1

    if-nez v3, :cond_4

    invoke-virtual/range {p0 .. p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isFocusable()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    :cond_3
    move-object/from16 v14, p4

    goto :goto_1

    :cond_4
    :goto_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-le v3, v13, :cond_5

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-le v3, v13, :cond_5

    .line 35
    new-instance v3, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;

    invoke-direct {v3, v1, v0, v2}, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;-><init>(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;I)V

    move-object/from16 v14, p4

    invoke-interface {v14, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 34
    :cond_5
    move-object/from16 v14, p4

    .line 36
    :goto_1
    invoke-virtual/range {p0 .. p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v0

    const/16 v3, 0x30

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v15

    .line 37
    move v8, v9

    :goto_2
    if-ge v8, v15, :cond_6

    aget v0, p5, v9
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_2

    if-ge v0, v10, :cond_6

    .line 38
    :try_start_1
    invoke-virtual {v1, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_2

    add-int/lit8 v6, v2, 0x1

    move/from16 v4, p1

    move/from16 v5, p2

    move-object/from16 v7, p4

    move/from16 v16, v8

    move-object/from16 v8, p5

    :try_start_2
    invoke-static/range {v3 .. v8}, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;->collect(Landroid/view/accessibility/AccessibilityNodeInfo;IIILjava/util/List;[I)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_2

    .line 39
    :goto_3
    goto :goto_5

    :catch_0
    move-exception v0

    goto :goto_4

    :catch_1
    move-exception v0

    move/from16 v16, v8

    :goto_4
    :try_start_3
    const-string v3, "JMGO_V69_MOUSE_NODE"

    const-string v4, "child unavailable"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_3

    .line 37
    :goto_5
    add-int/lit8 v8, v16, 0x1

    goto :goto_2

    .line 41
    :catch_2
    move-exception v0

    :cond_6
    nop

    .line 42
    return-void

    .line 28
    :cond_7
    :goto_6
    return-void
.end method

.method static synthetic lambda$best$0(ZLcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;)I
    .locals 0

    .line 50
    if-eqz p0, :cond_0

    iget-object p0, p1, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_0
    iget-object p0, p1, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isFocusable()Z

    move-result p0

    if-eqz p0, :cond_1

    :goto_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static synthetic lambda$best$1(Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;)Ljava/lang/Integer;
    .locals 0

    .line 52
    iget p0, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->depth:I

    neg-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method click(II)Z
    .locals 4

    .line 76
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;->best(IIZ)Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;

    move-result-object v0

    .line 77
    const/4 v1, 0x0

    const-string v2, "JMGO_V69_MOUSE_NODE"

    if-nez v0, :cond_0

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CLICK_NODE_NOT_FOUND x="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " y="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    return v1

    .line 82
    :cond_0
    :try_start_0
    iget-object p1, v0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    const/16 p2, 0x10

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result p1

    .line 83
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CLICK_NODE action="

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " bounds="

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v3, v0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " class="

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, v0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 84
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 83
    invoke-static {v2, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 85
    return p1

    .line 86
    :catchall_0
    move-exception p1

    const-string p2, "CLICK_NODE_EXCEPTION"

    invoke-static {v2, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method hover(II)V
    .locals 7

    .line 60
    const-string v0, "JMGO_V69_MOUSE_NODE"

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 61
    iget-wide v3, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;->lastFocusAt:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x8c

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    return-void

    .line 62
    :cond_0
    iput-wide v1, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;->lastFocusAt:J

    .line 63
    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v1}, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;->best(IIZ)Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;

    move-result-object p1

    .line 64
    if-eqz p1, :cond_4

    iget-object p2, p1, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isFocusable()Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_1

    .line 65
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "/"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v1, p1, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 66
    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;->lastFocusIdentity:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    .line 68
    :cond_2
    :try_start_0
    iget-object p1, p1, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 69
    iput-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;->lastFocusIdentity:Ljava/lang/String;

    .line 70
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HOVER_FOCUS "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    :cond_3
    goto :goto_0

    :catchall_0
    move-exception p1

    const-string p2, "Focus rejected"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 73
    :goto_0
    return-void

    .line 64
    :cond_4
    :goto_1
    return-void
.end method
