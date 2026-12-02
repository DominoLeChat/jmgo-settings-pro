.class final Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;
.super Landroid/graphics/drawable/Drawable;
.source "GlassDashboardTheme.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/GlassDashboardTheme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FrostedBackdrop"
.end annotation


# instance fields
.field private alpha:I

.field private final boundary:Landroid/graphics/Path;

.field private cached:Landroid/graphics/Bitmap;

.field private cachedAlpha:I

.field private final ctx:Landroid/content/Context;

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 76
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 71
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    .line 72
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->boundary:Landroid/graphics/Path;

    .line 73
    const/16 v0, 0xff

    iput v0, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->alpha:I

    .line 75
    const/4 v0, -0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->cachedAlpha:I

    .line 76
    iput-object p1, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->ctx:Landroid/content/Context;

    return-void
.end method

.method private diffuse(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFFI)V
    .locals 9

    .line 79
    iget-object v0, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 80
    iget-object v0, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 81
    iget-object v0, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->alpha:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 82
    iget-object v0, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/RadialGradient;

    const v1, 0xffffff

    and-int/2addr v1, p6

    const/4 v2, 0x0

    filled-new-array {p6, v1, v2}, [I

    move-result-object v5

    const/4 p6, 0x3

    new-array v6, p6, [F

    fill-array-data v6, :array_0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v8

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-direct/range {v1 .. v7}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 85
    iget-object p3, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 86
    iget-object p1, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 87
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f051eb8    # 0.52f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawOriginal(Landroid/graphics/Canvas;)V
    .locals 23

    .line 108
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 109
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 110
    :cond_0
    new-instance v9, Landroid/graphics/RectF;

    invoke-direct {v9, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 111
    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v10

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v11

    .line 112
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->ctx:Landroid/content/Context;

    const/high16 v1, 0x41b80000    # 23.0f

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->access$000(Landroid/content/Context;F)I

    move-result v0

    int-to-float v12, v0

    .line 113
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->boundary:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 114
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->boundary:Landroid/graphics/Path;

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v9, v12, v12, v1}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 115
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v13

    .line 116
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->boundary:Landroid/graphics/Path;

    invoke-virtual {v8, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 117
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 118
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    iget v1, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->alpha:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 119
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    iget v15, v9, Landroid/graphics/RectF;->left:F

    iget v2, v9, Landroid/graphics/RectF;->top:F

    iget v3, v9, Landroid/graphics/RectF;->left:F

    iget v4, v9, Landroid/graphics/RectF;->bottom:F

    const v5, -0x3e5e1e0

    const v6, -0x1eae6e5

    const v14, -0x2dedad9

    filled-new-array {v14, v5, v6}, [I

    move-result-object v19

    const/16 v20, 0x0

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v14, v1

    move/from16 v16, v2

    move/from16 v17, v3

    move/from16 v18, v4

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 123
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v9, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 124
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    const/4 v14, 0x0

    invoke-virtual {v0, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 127
    invoke-static {v10, v11}, Ljava/lang/Math;->max(FF)F

    move-result v15

    .line 128
    iget v0, v9, Landroid/graphics/RectF;->left:F

    const v1, 0x3e23d70a    # 0.16f

    mul-float/2addr v1, v10

    add-float v3, v0, v1

    iget v0, v9, Landroid/graphics/RectF;->top:F

    const v1, 0x3f5c28f6    # 0.86f

    mul-float/2addr v1, v11

    add-float v4, v0, v1

    const v0, 0x3f1eb852    # 0.62f

    mul-float v5, v15, v0

    const v6, 0x354e705b

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v9

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->diffuse(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFFI)V

    .line 130
    iget v0, v9, Landroid/graphics/RectF;->left:F

    const v1, 0x3f70a3d7    # 0.94f

    mul-float/2addr v1, v10

    add-float v3, v0, v1

    iget v0, v9, Landroid/graphics/RectF;->top:F

    const v1, 0x3e051eb8    # 0.13f

    mul-float/2addr v1, v11

    add-float v4, v0, v1

    const v0, 0x3f11eb85    # 0.57f

    mul-float v5, v15, v0

    const v6, 0x2a4b5b6a

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->diffuse(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFFI)V

    .line 132
    iget v0, v9, Landroid/graphics/RectF;->left:F

    const v1, 0x3f2147ae    # 0.63f

    mul-float/2addr v10, v1

    add-float v3, v0, v10

    iget v0, v9, Landroid/graphics/RectF;->top:F

    const v1, 0x3f3ae148    # 0.73f

    mul-float/2addr v1, v11

    add-float v4, v0, v1

    const v0, 0x3f051eb8    # 0.52f

    mul-float v5, v15, v0

    const v6, 0x22544b5d

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->diffuse(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFFI)V

    .line 135
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 136
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    iget v1, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->alpha:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 137
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    iget v2, v9, Landroid/graphics/RectF;->left:F

    iget v3, v9, Landroid/graphics/RectF;->top:F

    iget v4, v9, Landroid/graphics/RectF;->left:F

    iget v5, v9, Landroid/graphics/RectF;->top:F

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v11, v6

    add-float v19, v5, v11

    const v5, 0x9ffffff

    const v6, 0xffffff

    filled-new-array {v5, v6}, [I

    move-result-object v20

    const/16 v21, 0x0

    sget-object v22, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v15, v1

    move/from16 v16, v2

    move/from16 v17, v3

    move/from16 v18, v4

    invoke-direct/range {v15 .. v22}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 141
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v9, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 142
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 143
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 144
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    iget-object v1, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->ctx:Landroid/content/Context;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->access$000(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 145
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    const v1, 0x42596366

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 146
    new-instance v0, Landroid/graphics/RectF;

    iget v1, v9, Landroid/graphics/RectF;->left:F

    iget-object v2, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->ctx:Landroid/content/Context;

    .line 147
    const/high16 v3, 0x3f000000    # 0.5f

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->access$000(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget v2, v9, Landroid/graphics/RectF;->top:F

    iget-object v4, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->ctx:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->access$000(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v2, v4

    iget v4, v9, Landroid/graphics/RectF;->right:F

    iget-object v5, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->ctx:Landroid/content/Context;

    .line 148
    invoke-static {v5, v3}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->access$000(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v4, v5

    iget v5, v9, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->ctx:Landroid/content/Context;

    invoke-static {v6, v3}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->access$000(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v5, v3

    invoke-direct {v0, v1, v2, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    .line 146
    invoke-virtual {v8, v0, v12, v12, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 150
    iget-object v0, v7, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 151
    invoke-virtual {v8, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 152
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 89
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 90
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 91
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 92
    iget-object v3, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->cached:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->cached:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    if-ne v3, v1, :cond_1

    iget-object v3, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->cached:Landroid/graphics/Bitmap;

    .line 93
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    if-ne v3, v2, :cond_1

    iget v3, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->cachedAlpha:I

    iget v4, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->alpha:I

    if-eq v3, v4, :cond_2

    .line 94
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 95
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->cached:Landroid/graphics/Bitmap;

    .line 97
    new-instance v5, Landroid/graphics/Canvas;

    iget-object v6, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->cached:Landroid/graphics/Bitmap;

    invoke-direct {v5, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 98
    iget v6, v0, Landroid/graphics/Rect;->left:I

    neg-int v6, v6

    int-to-float v6, v6

    iget v7, v0, Landroid/graphics/Rect;->top:I

    neg-int v7, v7

    int-to-float v7, v7

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Canvas;->translate(FF)V

    .line 99
    invoke-direct {p0, v5}, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->drawOriginal(Landroid/graphics/Canvas;)V

    .line 100
    iget v5, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->alpha:I

    iput v5, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->cachedAlpha:I

    .line 101
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "FROST_CACHE_REBUILT_MS "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 102
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v3

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " pixels="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "x"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 101
    const-string v2, "JMGO_HUAWEI_GRAPHITE"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    :cond_2
    iget-object v1, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->cached:Landroid/graphics/Bitmap;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 106
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 159
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 154
    const/16 v0, 0xff

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->alpha:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->cached:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->invalidateSelf()V

    .line 155
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->cached:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;->invalidateSelf()V

    .line 158
    return-void
.end method
