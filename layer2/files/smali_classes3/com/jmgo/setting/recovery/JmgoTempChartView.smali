.class public final Lcom/jmgo/setting/recovery/JmgoTempChartView;
.super Landroid/view/View;
.source "JmgoTempChartView.java"


# static fields
.field public static final CPU:I = 0x2

.field private static final CPU_COLORS:[I

.field private static final CPU_NAMES:[Ljava/lang/String;

.field public static final FANS:I = 0x1

.field private static final FAN_COLORS:[I

.field private static final FAN_NAMES:[Ljava/lang/String;

.field public static final TEMPERATURE:I

.field private static final TEMP_COLORS:[I

.field private static final TEMP_NAMES:[Ljava/lang/String;


# instance fields
.field private final bg:I

.field private first:J

.field private last:J

.field private final mode:I

.field private final paint:Landroid/graphics/Paint;

.field private final points:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[F>;"
        }
    .end annotation
.end field

.field private threshold:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 19
    const/16 v0, -0x7173

    const v1, -0x94325e

    const v2, -0x775503

    filled-new-array {v0, v1, v2}, [I

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->TEMP_COLORS:[I

    .line 20
    const v0, -0x9b2b3b

    const/16 v1, -0x3f88

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->FAN_COLORS:[I

    .line 21
    const v0, -0x19750f

    filled-new-array {v0, v2}, [I

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->CPU_COLORS:[I

    .line 22
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s86:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "CPU"

    const-string v2, "DMD"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->TEMP_NAMES:[Ljava/lang/String;

    .line 23
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s197:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s198:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->FAN_NAMES:[Ljava/lang/String;

    .line 24
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s199:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s200:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->CPU_NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3

    .line 33
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    .line 26
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->points:Ljava/util/ArrayList;

    .line 28
    const p1, 0x273c3742

    iput p1, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->bg:I

    .line 29
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->first:J

    iput-wide v1, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->last:J

    .line 30
    const/high16 p1, 0x7fc00000    # Float.NaN

    iput p1, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->threshold:F

    .line 34
    if-ltz p2, :cond_0

    const/4 p1, 0x2

    if-gt p2, p1, :cond_0

    .line 35
    iput p2, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    .line 37
    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 38
    return-void

    .line 34
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "unknown chart"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 101
    iget-object p5, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    int-to-float p6, p6

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr p6, v0

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 102
    iget-object p5, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 103
    return-void
.end method

.method private static maxLaser(Lorg/json/JSONArray;)F
    .locals 5

    .line 88
    const/high16 v0, 0x7fc00000    # Float.NaN

    if-nez p0, :cond_0

    return v0

    .line 89
    :cond_0
    nop

    .line 90
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 91
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v2

    .line 92
    invoke-static {v2, v3}, Ljava/lang/Double;->isFinite(D)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    if-eqz v4, :cond_1

    double-to-float v0, v2

    goto :goto_1

    :cond_1
    double-to-float v2, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 90
    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 94
    :cond_3
    return v0
.end method

.method private static number(Lorg/json/JSONObject;Ljava/lang/String;)F
    .locals 3

    .line 79
    const/high16 v0, 0x7fc00000    # Float.NaN

    if-eqz p0, :cond_2

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 80
    :cond_0
    const-wide/high16 v1, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p0, p1, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide p0

    .line 81
    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v1

    if-eqz v1, :cond_1

    double-to-float v0, p0

    :cond_1
    return v0

    .line 79
    :cond_2
    :goto_0
    return v0
.end method

.method private static percentage(Lorg/json/JSONObject;Ljava/lang/String;)F
    .locals 0

    .line 84
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->number(Lorg/json/JSONObject;Ljava/lang/String;)F

    move-result p0

    .line 85
    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    cmpl-float p1, p0, p1

    if-ltz p1, :cond_0

    const/high16 p1, 0x42c80000    # 100.0f

    cmpg-float p1, p0, p1

    if-gtz p1, :cond_0

    goto :goto_0

    :cond_0
    const/high16 p0, 0x7fc00000    # Float.NaN

    :goto_0
    return p0
.end method

.method private stroke(IF)V
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 98
    return-void
.end method


# virtual methods
.method public durationSeconds()J
    .locals 4

    .line 76
    iget-wide v0, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->last:J

    iget-wide v2, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->first:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 28

    .line 105
    move-object/from16 v7, p0

    move-object/from16 v6, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 106
    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v5, v0, Landroid/util/DisplayMetrics;->density:F

    .line 107
    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->getWidth()I

    move-result v0

    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->getHeight()I

    move-result v1

    .line 108
    const/16 v2, 0x46

    if-lt v0, v2, :cond_22

    const/16 v2, 0x37

    if-ge v1, v2, :cond_0

    goto/16 :goto_19

    .line 109
    :cond_0
    iget-object v2, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    const v3, 0x273c3742

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 110
    int-to-float v0, v0

    int-to-float v1, v1

    const/high16 v16, 0x41100000    # 9.0f

    mul-float v14, v5, v16

    iget-object v15, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v8, p1

    move v11, v0

    move v12, v1

    move v13, v14

    invoke-virtual/range {v8 .. v15}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 111
    iget v2, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    const/4 v8, 0x1

    if-ne v2, v8, :cond_1

    const/16 v2, 0x2a

    goto :goto_0

    :cond_1
    const/16 v2, 0x22

    :goto_0
    int-to-float v2, v2

    mul-float v9, v2, v5

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v2, v5

    sub-float v10, v0, v2

    const/high16 v0, 0x41b80000    # 23.0f

    mul-float v11, v5, v0

    const/high16 v0, 0x41a80000    # 21.0f

    mul-float/2addr v0, v5

    sub-float v12, v1, v0

    .line 112
    iget-object v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->points:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 113
    const/high16 v0, 0x41b00000    # 22.0f

    mul-float/2addr v5, v0

    add-float v4, v11, v5

    const v5, -0x575a50

    const/16 v8, 0xb

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s201:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v9

    move v6, v8

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 114
    return-void

    .line 116
    :cond_2
    iget v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    if-nez v0, :cond_3

    const/high16 v0, 0x41a00000    # 20.0f

    move v14, v0

    goto :goto_1

    :cond_3
    const/4 v14, 0x0

    .line 117
    :goto_1
    iget v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    const/4 v15, 0x2

    if-nez v0, :cond_4

    const/high16 v0, 0x42d20000    # 105.0f

    goto :goto_2

    :cond_4
    iget v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    if-ne v0, v15, :cond_5

    const/high16 v0, 0x42c80000    # 100.0f

    goto :goto_2

    :cond_5
    const/high16 v0, 0x44960000    # 1200.0f

    .line 118
    :goto_2
    iget v1, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    if-ne v1, v8, :cond_9

    .line 119
    nop

    .line 120
    iget-object v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->points:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/high16 v1, 0x43fa0000    # 500.0f

    move v2, v1

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    move v4, v8

    :goto_3
    if-gt v4, v15, :cond_6

    .line 121
    aget v17, v3, v4

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->isFinite(F)Z

    move-result v17

    if-eqz v17, :cond_7

    aget v13, v3, v4

    invoke-static {v2, v13}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 120
    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 122
    :cond_8
    const/high16 v0, 0x42a00000    # 80.0f

    add-float/2addr v2, v0

    const/high16 v0, 0x43480000    # 200.0f

    div-float/2addr v2, v0

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    move v13, v0

    goto :goto_4

    .line 118
    :cond_9
    move v13, v0

    .line 124
    :goto_4
    const/4 v4, 0x0

    move v3, v4

    :goto_5
    const/4 v0, 0x4

    const/high16 v18, 0x40400000    # 3.0f

    const/high16 v19, 0x40800000    # 4.0f

    if-gt v3, v0, :cond_a

    .line 125
    sub-float v0, v12, v11

    int-to-float v2, v3

    mul-float/2addr v0, v2

    div-float v0, v0, v19

    add-float v20, v11, v0

    .line 126
    const v0, 0x305b5362

    invoke-direct {v7, v0, v5}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->stroke(IF)V

    .line 127
    iget-object v1, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move-object/from16 v21, v1

    move v1, v9

    move/from16 v22, v2

    move/from16 v2, v20

    move/from16 v23, v3

    move v3, v10

    move v8, v4

    move/from16 v4, v20

    move/from16 v24, v5

    move-object/from16 v5, v21

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 128
    sub-float v0, v13, v14

    mul-float v0, v0, v22

    div-float v0, v0, v19

    sub-float v0, v13, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    mul-float v3, v24, v18

    mul-float v5, v24, v19

    add-float v4, v20, v5

    const v5, -0x52584b

    const/16 v18, 0x9

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 124
    add-int/lit8 v3, v23, 0x1

    move-object/from16 v6, p1

    move v4, v8

    move/from16 v5, v24

    const/4 v8, 0x1

    goto :goto_5

    .line 130
    :cond_a
    move v8, v4

    move/from16 v24, v5

    iget v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    const/high16 v6, 0x40a00000    # 5.0f

    const v20, 0x3f8ccccd    # 1.1f

    if-nez v0, :cond_b

    iget v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->threshold:F

    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_b

    iget v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->threshold:F

    cmpl-float v0, v0, v14

    if-ltz v0, :cond_b

    iget v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->threshold:F

    cmpg-float v0, v0, v13

    if-gtz v0, :cond_b

    .line 131
    iget v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->threshold:F

    sub-float/2addr v0, v14

    sub-float v1, v13, v14

    div-float/2addr v0, v1

    sub-float v1, v12, v11

    mul-float/2addr v0, v1

    sub-float v4, v12, v0

    .line 132
    const v0, -0x847a

    mul-float v1, v24, v20

    invoke-direct {v7, v0, v1}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->stroke(IF)V

    .line 133
    iget-object v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/DashPathEffect;

    mul-float v2, v24, v6

    mul-float v3, v24, v19

    new-array v5, v15, [F

    aput v2, v5, v8

    const/4 v2, 0x1

    aput v3, v5, v2

    const/4 v2, 0x0

    invoke-direct {v1, v5, v2}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 134
    iget-object v5, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v9

    move v2, v4

    move v3, v10

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 135
    iget-object v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    goto :goto_6

    .line 130
    :cond_b
    const/4 v6, 0x0

    .line 137
    :goto_6
    iget v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    if-nez v0, :cond_c

    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->TEMP_COLORS:[I

    :goto_7
    move-object/from16 v21, v0

    goto :goto_8

    :cond_c
    iget v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_d

    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->FAN_COLORS:[I

    goto :goto_7

    :cond_d
    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->CPU_COLORS:[I

    goto :goto_7

    .line 138
    :goto_8
    iget v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    if-nez v0, :cond_e

    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->TEMP_NAMES:[Ljava/lang/String;

    :goto_9
    move-object v5, v0

    goto :goto_a

    :cond_e
    iget v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_f

    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->FAN_NAMES:[Ljava/lang/String;

    goto :goto_9

    :cond_f
    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->CPU_NAMES:[Ljava/lang/String;

    goto :goto_9

    .line 139
    :goto_a
    const/4 v2, 0x1

    :goto_b
    array-length v0, v5

    const/high16 v23, 0x3f000000    # 0.5f

    if-gt v2, v0, :cond_19

    .line 140
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 141
    iget-object v1, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->points:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v4, v8

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_15

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 142
    aget v25, v3, v2

    .line 143
    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->isFinite(F)Z

    move-result v26

    if-eqz v26, :cond_14

    cmpg-float v26, v25, v14

    if-ltz v26, :cond_14

    cmpl-float v26, v25, v13

    if-lez v26, :cond_10

    move-object/from16 v27, v5

    move/from16 v26, v9

    goto :goto_f

    .line 144
    :cond_10
    const/16 v26, 0x6

    aget v26, v3, v26

    const/16 v17, 0x0

    cmpl-float v26, v26, v17

    if-lez v26, :cond_11

    move v4, v8

    .line 145
    :cond_11
    move/from16 v26, v9

    iget-wide v8, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->last:J

    move-object/from16 v27, v5

    iget-wide v5, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->first:J

    cmp-long v5, v8, v5

    if-lez v5, :cond_12

    const/4 v5, 0x0

    aget v3, v3, v5

    iget-wide v5, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->last:J

    iget-wide v8, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->first:J

    sub-long/2addr v5, v8

    long-to-float v5, v5

    div-float/2addr v3, v5

    goto :goto_d

    :cond_12
    move/from16 v3, v23

    :goto_d
    sub-float v5, v10, v26

    mul-float/2addr v3, v5

    add-float v9, v26, v3

    .line 146
    sub-float v25, v25, v14

    sub-float v3, v13, v14

    div-float v25, v25, v3

    sub-float v3, v12, v11

    mul-float v25, v25, v3

    sub-float v3, v12, v25

    .line 147
    if-nez v4, :cond_13

    invoke-virtual {v0, v9, v3}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v4, 0x1

    goto :goto_e

    .line 148
    :cond_13
    invoke-virtual {v0, v9, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 149
    :goto_e
    move/from16 v9, v26

    move-object/from16 v5, v27

    const/4 v6, 0x0

    const/4 v8, 0x0

    goto :goto_c

    .line 143
    :cond_14
    move-object/from16 v27, v5

    move/from16 v26, v9

    :goto_f
    move/from16 v9, v26

    move-object/from16 v5, v27

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    goto :goto_c

    .line 150
    :cond_15
    move-object/from16 v27, v5

    move/from16 v26, v9

    add-int/lit8 v1, v2, -0x1

    aget v3, v21, v1

    iget v4, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    if-ne v4, v15, :cond_16

    const v4, 0x3fd33333    # 1.65f

    goto :goto_10

    :cond_16
    const v4, 0x3ff33333    # 1.9f

    :goto_10
    mul-float v4, v4, v24

    invoke-direct {v7, v3, v4}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->stroke(IF)V

    .line 151
    iget v3, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    if-ne v3, v15, :cond_17

    if-ne v2, v15, :cond_17

    iget-object v3, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/DashPathEffect;

    const/high16 v5, 0x40a00000    # 5.0f

    mul-float v6, v24, v5

    mul-float v8, v24, v18

    new-array v9, v15, [F

    const/16 v22, 0x0

    aput v6, v9, v22

    const/4 v6, 0x1

    aput v8, v9, v6

    const/4 v6, 0x0

    invoke-direct {v4, v9, v6}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    goto :goto_11

    :cond_17
    const/high16 v5, 0x40a00000    # 5.0f

    .line 152
    :goto_11
    iget-object v3, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    invoke-virtual {v8, v0, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 153
    iget-object v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->points:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_18

    .line 154
    iget-object v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->points:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    aget v0, v0, v2

    .line 155
    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v3

    if-eqz v3, :cond_18

    cmpl-float v3, v0, v14

    if-ltz v3, :cond_18

    cmpg-float v3, v0, v13

    if-gtz v3, :cond_18

    .line 156
    iget-object v3, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    aget v1, v21, v1

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 157
    sub-float v1, v10, v26

    mul-float v1, v1, v23

    add-float v9, v26, v1

    sub-float/2addr v0, v14

    sub-float v1, v13, v14

    div-float/2addr v0, v1

    sub-float v1, v12, v11

    mul-float/2addr v0, v1

    sub-float v0, v12, v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v1, v1, v24

    iget-object v3, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v9, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 139
    :cond_18
    add-int/lit8 v2, v2, 0x1

    move/from16 v9, v26

    move-object/from16 v5, v27

    const/4 v8, 0x0

    goto/16 :goto_b

    .line 161
    :cond_19
    move-object/from16 v8, p1

    move-object/from16 v27, v5

    move/from16 v26, v9

    iget v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    if-ne v0, v15, :cond_1d

    .line 162
    iget-object v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->points:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_12
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    const/4 v1, 0x5

    aget v1, v0, v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1b

    .line 163
    iget-wide v1, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->last:J

    iget-wide v3, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->first:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_1a

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-wide v1, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->last:J

    iget-wide v3, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->first:J

    sub-long/2addr v1, v3

    long-to-float v1, v1

    div-float/2addr v0, v1

    goto :goto_13

    :cond_1a
    move/from16 v0, v23

    :goto_13
    sub-float v1, v10, v26

    mul-float/2addr v0, v1

    add-float v3, v26, v0

    .line 164
    const v0, -0x6600928c

    mul-float v5, v24, v20

    invoke-direct {v7, v0, v5}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->stroke(IF)V

    iget-object v5, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v3

    move v2, v11

    move v4, v12

    move-object/from16 v13, v27

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_14

    .line 162
    :cond_1b
    move-object/from16 v13, v27

    :goto_14
    move-object/from16 v27, v13

    goto :goto_12

    :cond_1c
    move-object/from16 v13, v27

    goto :goto_15

    .line 161
    :cond_1d
    move-object/from16 v13, v27

    .line 167
    :goto_15
    new-instance v9, Ljava/text/SimpleDateFormat;

    iget-wide v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->last:J

    iget-wide v2, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->first:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x258

    cmp-long v0, v0, v2

    if-gez v0, :cond_1e

    const-string v0, "HH:mm:ss"

    goto :goto_16

    :cond_1e
    const-string v0, "HH:mm"

    :goto_16
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {v9, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 168
    new-instance v0, Ljava/util/Date;

    iget-wide v1, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->first:J

    const-wide/16 v22, 0x3e8

    mul-long v1, v1, v22

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v9, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    const/high16 v0, 0x41700000    # 15.0f

    mul-float v11, v24, v0

    add-float/2addr v12, v11

    const v5, -0x464c40

    const/16 v14, 0x9

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v26

    move v4, v12

    move v6, v14

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 169
    new-instance v0, Ljava/util/Date;

    iget-wide v1, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->last:J

    mul-long v1, v1, v22

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v9, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 170
    iget-object v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float v1, v1, v16

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 171
    iget-object v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    sub-float v3, v10, v0

    const/16 v6, 0x9

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 172
    nop

    .line 173
    const/4 v9, 0x0

    :goto_17
    array-length v0, v13

    if-ge v9, v0, :cond_21

    .line 174
    aget v0, v21, v9

    const/high16 v1, 0x40200000    # 2.5f

    mul-float v5, v24, v1

    invoke-direct {v7, v0, v5}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->stroke(IF)V

    .line 175
    iget v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    if-ne v0, v15, :cond_1f

    const/4 v10, 0x1

    if-ne v9, v10, :cond_20

    iget-object v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/DashPathEffect;

    mul-float v5, v24, v19

    mul-float v2, v24, v18

    new-array v3, v15, [F

    const/4 v12, 0x0

    aput v5, v3, v12

    aput v2, v3, v10

    const/4 v14, 0x0

    invoke-direct {v1, v3, v14}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    goto :goto_18

    :cond_1f
    const/4 v10, 0x1

    :cond_20
    const/4 v12, 0x0

    const/4 v14, 0x0

    .line 176
    :goto_18
    const/high16 v0, 0x41300000    # 11.0f

    mul-float v6, v24, v0

    const/high16 v0, 0x41000000    # 8.0f

    mul-float v5, v24, v0

    add-float v3, v26, v5

    iget-object v5, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v26

    move v2, v6

    move v4, v6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 177
    iget-object v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 178
    aget-object v2, v13, v9

    add-float v3, v26, v6

    const v6, -0x171e11

    const/16 v17, 0x9

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v11

    move-object/from16 v20, v5

    move v5, v6

    move/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 179
    iget-object v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float v1, v1, v16

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 180
    iget-object v0, v7, Lcom/jmgo/setting/recovery/JmgoTempChartView;->paint:Landroid/graphics/Paint;

    aget-object v1, v13, v9

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x41c00000    # 24.0f

    mul-float v5, v24, v1

    add-float/2addr v0, v5

    add-float v26, v26, v0

    .line 173
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_17

    .line 182
    :cond_21
    return-void

    .line 108
    :cond_22
    :goto_19
    return-void
.end method

.method public sampleCount()I
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->points:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public submit(Lorg/json/JSONArray;Lorg/json/JSONObject;)V
    .locals 18

    .line 40
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->points:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    const-wide/16 v3, 0x0

    iput-wide v3, v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->first:J

    iput-wide v3, v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->last:J

    const/high16 v5, 0x7fc00000    # Float.NaN

    iput v5, v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->threshold:F

    .line 41
    iget v5, v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    if-nez v5, :cond_0

    if-eqz v2, :cond_0

    .line 42
    const-string v5, "laser_derate"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v2, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v2, v5

    iput v2, v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->threshold:F

    .line 43
    :cond_0
    if-eqz v1, :cond_c

    .line 44
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    add-int/lit16 v2, v2, -0x2d0

    const/4 v5, 0x0

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 45
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v6

    sub-int/2addr v6, v2

    add-int/lit16 v6, v6, 0xef

    div-int/lit16 v6, v6, 0xf0

    const/4 v7, 0x1

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 46
    nop

    .line 47
    nop

    .line 48
    move v8, v2

    move-wide v9, v3

    move v11, v5

    :goto_0
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v8, v12, :cond_c

    .line 49
    invoke-virtual {v1, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 50
    if-nez v12, :cond_1

    move v11, v7

    goto/16 :goto_5

    .line 51
    :cond_1
    const-string v13, "ts"

    invoke-virtual {v12, v13, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    .line 52
    cmp-long v15, v13, v3

    if-gtz v15, :cond_2

    move v11, v7

    goto/16 :goto_5

    .line 53
    :cond_2
    const-string v15, "_gap"

    invoke-virtual {v12, v15}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_3

    .line 54
    invoke-virtual {v12, v15, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_5

    move v11, v7

    goto :goto_1

    .line 55
    :cond_3
    cmp-long v15, v9, v3

    if-lez v15, :cond_5

    cmp-long v15, v13, v9

    if-lez v15, :cond_4

    sub-long v9, v13, v9

    const-wide/16 v15, 0x10

    cmp-long v9, v9, v15

    if-lez v9, :cond_5

    :cond_4
    move v11, v7

    .line 56
    :cond_5
    :goto_1
    nop

    .line 57
    sub-int v9, v8, v2

    rem-int/2addr v9, v6

    if-eqz v9, :cond_6

    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v9

    sub-int/2addr v9, v7

    if-eq v8, v9, :cond_6

    move-wide v9, v13

    goto/16 :goto_5

    .line 58
    :cond_6
    iget-wide v9, v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->first:J

    cmp-long v9, v9, v3

    if-nez v9, :cond_7

    iput-wide v13, v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->first:J

    .line 59
    :cond_7
    iput-wide v13, v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->last:J

    .line 61
    const/4 v9, 0x7

    new-array v9, v9, [F

    iget-wide v3, v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->first:J

    sub-long v3, v13, v3

    long-to-float v3, v3

    aput v3, v9, v5

    .line 62
    const-string v3, "thr"

    invoke-virtual {v12, v3, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    if-eqz v3, :cond_8

    move v3, v4

    goto :goto_2

    :cond_8
    move v3, v10

    :goto_2
    const/16 v17, 0x5

    aput v3, v9, v17

    .line 63
    if-eqz v11, :cond_9

    goto :goto_3

    :cond_9
    move v4, v10

    :goto_3
    const/4 v3, 0x6

    aput v4, v9, v3

    .line 64
    iget v3, v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    const/4 v4, 0x2

    if-nez v3, :cond_a

    .line 65
    const-string v3, "dmd"

    invoke-static {v12, v3}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->number(Lorg/json/JSONObject;Ljava/lang/String;)F

    move-result v3

    aput v3, v9, v7

    const-string v3, "l"

    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-static {v3}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->maxLaser(Lorg/json/JSONArray;)F

    move-result v3

    aput v3, v9, v4

    const-string v3, "temp"

    invoke-static {v12, v3}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->number(Lorg/json/JSONObject;Ljava/lang/String;)F

    move-result v3

    const/4 v4, 0x3

    aput v3, v9, v4

    goto :goto_4

    .line 66
    :cond_a
    iget v3, v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->mode:I

    if-ne v3, v7, :cond_b

    .line 67
    const-string v3, "fan1"

    invoke-static {v12, v3}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->number(Lorg/json/JSONObject;Ljava/lang/String;)F

    move-result v3

    aput v3, v9, v7

    const-string v3, "fan2"

    invoke-static {v12, v3}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->number(Lorg/json/JSONObject;Ljava/lang/String;)F

    move-result v3

    aput v3, v9, v4

    goto :goto_4

    .line 69
    :cond_b
    const-string v3, "load"

    invoke-static {v12, v3}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->percentage(Lorg/json/JSONObject;Ljava/lang/String;)F

    move-result v3

    aput v3, v9, v7

    const-string v3, "fpct"

    invoke-static {v12, v3}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->percentage(Lorg/json/JSONObject;Ljava/lang/String;)F

    move-result v3

    aput v3, v9, v4

    .line 71
    :goto_4
    iget-object v3, v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;->points:Ljava/util/ArrayList;

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v11, v5

    move-wide v9, v13

    .line 48
    :goto_5
    add-int/lit8 v8, v8, 0x1

    const-wide/16 v3, 0x0

    goto/16 :goto_0

    .line 74
    :cond_c
    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->invalidate()V

    .line 75
    return-void
.end method
