.class public final Lcom/jmgo/setting/recovery/WeatherGlyph;
.super Landroid/view/View;
.source "WeatherGlyph.java"


# static fields
.field public static final CLEAR:I = 0x0

.field public static final CLOUD:I = 0x2

.field public static final FOG:I = 0x6

.field public static final PARTLY:I = 0x1

.field public static final RAIN:I = 0x3

.field public static final SNOW:I = 0x4

.field public static final STORM:I = 0x5

.field public static final UNKNOWN:I = -0x1


# instance fields
.field private condition:I

.field private final pen:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 15
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 13
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    .line 14
    const/4 p1, -0x1

    iput p1, p0, Lcom/jmgo/setting/recovery/WeatherGlyph;->condition:I

    .line 15
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/WeatherGlyph;->setFocusable(Z)V

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/WeatherGlyph;->setClickable(Z)V

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/WeatherGlyph;->setVisibility(I)V

    return-void
.end method

.method private cloud(Landroid/graphics/Canvas;FF)V
    .locals 5

    .line 35
    const v0, -0x262018

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/WeatherGlyph;->fill(I)V

    .line 36
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x41100000    # 9.0f

    sub-float v1, p2, v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v2, p3, v2

    const/high16 v3, 0x41200000    # 10.0f

    add-float/2addr v3, p2

    const/high16 v4, 0x40e00000    # 7.0f

    add-float/2addr v4, p3

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 37
    const v0, 0x4059999a    # 3.4f

    sub-float v0, p2, v0

    const/high16 v1, 0x40000000    # 2.0f

    sub-float v1, p3, v1

    const v3, 0x40a33333    # 5.1f

    iget-object v4, p0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 38
    const v0, 0x406ccccd    # 3.7f

    add-float/2addr p2, v0

    sub-float/2addr p3, v2

    const v0, 0x40d66666    # 6.7f

    iget-object v1, p0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 39
    return-void
.end method

.method private fill(I)V
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private stroke(IF)V
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    return-void
.end method

.method private sun(Landroid/graphics/Canvas;FF)V
    .locals 12

    .line 25
    const v0, 0x3fd9999a    # 1.7f

    const/16 v1, -0x318b

    invoke-direct {p0, v1, v0}, Lcom/jmgo/setting/recovery/WeatherGlyph;->stroke(IF)V

    .line 26
    const/4 v0, 0x0

    :goto_0
    const/16 v2, 0x8

    if-ge v0, v2, :cond_0

    .line 27
    int-to-double v2, v0

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4010000000000000L    # 4.0

    div-double/2addr v2, v4

    .line 28
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v4, v5

    add-float v7, p2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v4, v8

    mul-float/2addr v4, v5

    add-float v8, p3, v4

    .line 29
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    const/high16 v5, 0x41280000    # 10.5f

    mul-float/2addr v4, v5

    add-float v9, p2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v5

    add-float v10, p3, v2

    .line 30
    iget-object v11, p0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 26
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 32
    :cond_0
    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/WeatherGlyph;->fill(I)V

    const v0, 0x40a66666    # 5.2f

    iget-object v1, p0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 33
    return-void
.end method


# virtual methods
.method public getCondition()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/jmgo/setting/recovery/WeatherGlyph;->condition:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    .line 41
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 42
    iget v1, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->condition:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    return-void

    .line 43
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/WeatherGlyph;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42000000    # 32.0f

    div-float/2addr v1, v2

    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/WeatherGlyph;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41e00000    # 28.0f

    div-float/2addr v2, v3

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 44
    iget v1, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->condition:I

    const/high16 v8, 0x41600000    # 14.0f

    const/high16 v9, 0x41800000    # 16.0f

    if-nez v1, :cond_1

    invoke-direct {v0, v7, v9, v8}, Lcom/jmgo/setting/recovery/WeatherGlyph;->sun(Landroid/graphics/Canvas;FF)V

    goto/16 :goto_1

    .line 45
    :cond_1
    iget v1, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->condition:I

    const/high16 v10, 0x41980000    # 19.0f

    const/high16 v2, 0x41300000    # 11.0f

    const/high16 v11, 0x41400000    # 12.0f

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2

    invoke-direct {v0, v7, v11, v2}, Lcom/jmgo/setting/recovery/WeatherGlyph;->sun(Landroid/graphics/Canvas;FF)V

    const/high16 v1, 0x41880000    # 17.0f

    invoke-direct {v0, v7, v10, v1}, Lcom/jmgo/setting/recovery/WeatherGlyph;->cloud(Landroid/graphics/Canvas;FF)V

    goto/16 :goto_1

    .line 46
    :cond_2
    iget v1, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->condition:I

    const/4 v12, 0x2

    if-ne v1, v12, :cond_3

    const/high16 v1, 0x41700000    # 15.0f

    invoke-direct {v0, v7, v9, v1}, Lcom/jmgo/setting/recovery/WeatherGlyph;->cloud(Landroid/graphics/Canvas;FF)V

    goto/16 :goto_1

    .line 47
    :cond_3
    iget v1, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->condition:I

    const/4 v3, 0x6

    if-ne v1, v3, :cond_4

    .line 48
    const v1, -0x262018

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {v0, v1, v2}, Lcom/jmgo/setting/recovery/WeatherGlyph;->stroke(IF)V

    .line 49
    const/high16 v5, 0x41100000    # 9.0f

    iget-object v6, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41100000    # 9.0f

    const/high16 v4, 0x41d80000    # 27.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v5, 0x41700000    # 15.0f

    iget-object v6, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    const/high16 v2, 0x41000000    # 8.0f

    const/high16 v3, 0x41700000    # 15.0f

    const/high16 v4, 0x41c80000    # 25.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v5, 0x41a80000    # 21.0f

    iget-object v6, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41a80000    # 21.0f

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 51
    :cond_4
    invoke-direct {v0, v7, v9, v2}, Lcom/jmgo/setting/recovery/WeatherGlyph;->cloud(Landroid/graphics/Canvas;FF)V

    .line 52
    iget v1, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->condition:I

    const/4 v13, 0x5

    const/4 v2, 0x3

    if-eq v1, v2, :cond_5

    iget v1, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->condition:I

    if-ne v1, v13, :cond_6

    .line 53
    :cond_5
    const v1, -0x7b3b06

    const v2, 0x4019999a    # 2.4f

    invoke-direct {v0, v1, v2}, Lcom/jmgo/setting/recovery/WeatherGlyph;->stroke(IF)V

    .line 54
    const/high16 v5, 0x41c00000    # 24.0f

    iget-object v6, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    const/high16 v2, 0x41100000    # 9.0f

    const/high16 v3, 0x41a00000    # 20.0f

    const/high16 v4, 0x40e00000    # 7.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v6, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    const/high16 v2, 0x41980000    # 19.0f

    const/high16 v4, 0x41880000    # 17.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 56
    :cond_6
    iget v1, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->condition:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_7

    .line 57
    const v1, -0x341101

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1, v2}, Lcom/jmgo/setting/recovery/WeatherGlyph;->stroke(IF)V

    .line 58
    const/16 v1, 0x9

    const/16 v2, 0x14

    filled-new-array {v1, v2}, [I

    move-result-object v14

    const/4 v1, 0x0

    move v15, v1

    :goto_0
    if-ge v15, v12, :cond_7

    aget v6, v14, v15

    .line 59
    add-int/lit8 v1, v6, -0x3

    int-to-float v2, v1

    add-int/lit8 v1, v6, 0x3

    int-to-float v4, v1

    const/high16 v5, 0x41b00000    # 22.0f

    iget-object v3, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    const/high16 v16, 0x41b00000    # 22.0f

    move-object/from16 v1, p1

    move-object/from16 v17, v3

    move/from16 v3, v16

    move v10, v6

    move-object/from16 v6, v17

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    int-to-float v4, v10

    const/high16 v5, 0x41c80000    # 25.0f

    iget-object v6, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    const/high16 v3, 0x41980000    # 19.0f

    move v2, v4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 60
    add-int/lit8 v6, v10, -0x2

    int-to-float v6, v6

    add-int/lit8 v1, v10, 0x2

    int-to-float v10, v1

    const/high16 v5, 0x41c00000    # 24.0f

    iget-object v4, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    const/high16 v3, 0x41a00000    # 20.0f

    move-object/from16 v1, p1

    move v2, v6

    move-object/from16 v17, v4

    move v4, v10

    move/from16 v18, v6

    move-object/from16 v6, v17

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v6, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    move v2, v10

    move/from16 v4, v18

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 58
    add-int/lit8 v15, v15, 0x1

    const/high16 v10, 0x41980000    # 19.0f

    goto :goto_0

    .line 63
    :cond_7
    iget v1, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->condition:I

    if-ne v1, v13, :cond_8

    .line 64
    const/16 v1, -0x2e92

    invoke-direct {v0, v1}, Lcom/jmgo/setting/recovery/WeatherGlyph;->fill(I)V

    .line 65
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 66
    invoke-virtual {v1, v9, v9}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-virtual {v1, v11, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v3, 0x41a80000    # 21.0f

    invoke-virtual {v1, v9, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 67
    const/high16 v3, 0x41d80000    # 27.0f

    invoke-virtual {v1, v8, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v3, 0x41980000    # 19.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v2, 0x41900000    # 18.0f

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v3, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 68
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v2, v0, Lcom/jmgo/setting/recovery/WeatherGlyph;->pen:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 71
    :cond_8
    :goto_1
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 72
    return-void
.end method

.method public setCondition(I)V
    .locals 1

    .line 17
    iput p1, p0, Lcom/jmgo/setting/recovery/WeatherGlyph;->condition:I

    .line 18
    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/WeatherGlyph;->setVisibility(I)V

    .line 19
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/WeatherGlyph;->invalidate()V

    .line 20
    return-void
.end method
