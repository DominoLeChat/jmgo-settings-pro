.class final Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;
.super Landroid/view/View;
.source "SoundEqVerticalBand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/SoundEqVerticalBand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Track"
.end annotation


# instance fields
.field private final paint:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 112
    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 111
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->paint:Landroid/graphics/Paint;

    .line 112
    invoke-virtual {p0, p2}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->setClickable(Z)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->setFocusable(Z)V

    return-void
.end method

.method private rect(Landroid/graphics/Canvas;FFFFFI)V
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p7, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p7, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 115
    new-instance p7, Landroid/graphics/RectF;

    invoke-direct {p7, p2, p3, p4, p5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p2, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p7, p6, p6, p2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 116
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    .line 118
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 119
    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->getWidth()I

    move-result v0

    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->getHeight()I

    move-result v1

    .line 120
    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float v10, v0, v2

    iget-object v0, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v0, v11}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->access$000(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;F)I

    move-result v0

    int-to-float v12, v0

    iget-object v0, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    invoke-static {v0, v11}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->access$000(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;F)I

    move-result v0

    sub-int/2addr v1, v0

    int-to-float v5, v1

    .line 121
    add-float v0, v12, v5

    div-float v13, v0, v2

    .line 122
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->access$100(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;)I

    move-result v0

    const/4 v14, 0x6

    rsub-int/lit8 v0, v0, 0x6

    int-to-float v0, v0

    sub-float v15, v5, v12

    mul-float/2addr v0, v15

    div-float/2addr v0, v11

    add-float v7, v12, v0

    .line 123
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->access$000(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;F)I

    move-result v0

    int-to-float v6, v0

    .line 124
    sub-float v16, v10, v6

    add-float v17, v10, v6

    const v18, -0xc1b5b2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v16

    move v3, v12

    move/from16 v4, v17

    move/from16 v19, v6

    move/from16 v20, v7

    move/from16 v7, v18

    invoke-direct/range {v0 .. v7}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->rect(Landroid/graphics/Canvas;FFFFFI)V

    .line 126
    const/4 v0, -0x6

    move v6, v0

    :goto_0
    if-gt v6, v14, :cond_4

    .line 127
    rsub-int/lit8 v0, v6, 0x6

    int-to-float v0, v0

    mul-float/2addr v0, v15

    div-float/2addr v0, v11

    add-float v4, v12, v0

    .line 128
    if-eqz v6, :cond_1

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-ne v0, v14, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    const/high16 v1, 0x41000000    # 8.0f

    goto :goto_2

    :cond_1
    :goto_1
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    const/high16 v1, 0x41700000    # 15.0f

    :goto_2
    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->access$000(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;F)I

    move-result v0

    int-to-float v0, v0

    .line 129
    iget-object v1, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->paint:Landroid/graphics/Paint;

    if-nez v6, :cond_2

    const v2, -0x4e403f

    goto :goto_3

    :cond_2
    const v2, -0x877a78

    :goto_3
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 130
    iget-object v1, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->paint:Landroid/graphics/Paint;

    iget-object v2, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    if-nez v6, :cond_3

    const/high16 v3, 0x3fc00000    # 1.5f

    goto :goto_4

    :cond_3
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_4
    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->access$000(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 131
    iget-object v1, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    invoke-static {v1, v11}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->access$000(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;F)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v10

    iget-object v2, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    .line 132
    invoke-static {v2, v11}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->access$000(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v10

    add-float v3, v2, v0

    iget-object v5, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->paint:Landroid/graphics/Paint;

    .line 131
    move-object/from16 v0, p1

    move v2, v4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 126
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 134
    :cond_4
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->access$100(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;)I

    move-result v0

    if-lez v0, :cond_5

    .line 135
    const v7, -0x732559

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v16

    move/from16 v3, v20

    move/from16 v4, v17

    move v5, v13

    move/from16 v6, v19

    invoke-direct/range {v0 .. v7}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->rect(Landroid/graphics/Canvas;FFFFFI)V

    goto :goto_5

    .line 136
    :cond_5
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->access$100(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;)I

    move-result v0

    if-gez v0, :cond_6

    .line 137
    const v7, -0x732559

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v16

    move v3, v13

    move/from16 v4, v17

    move/from16 v5, v20

    move/from16 v6, v19

    invoke-direct/range {v0 .. v7}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->rect(Landroid/graphics/Canvas;FFFFFI)V

    .line 139
    :cond_6
    :goto_5
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 140
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->hasFocus()Z

    move-result v1

    if-eqz v1, :cond_7

    const v1, -0xa0009

    goto :goto_6

    :cond_7
    const v1, -0x3d1530

    :goto_6
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 141
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->hasFocus()Z

    move-result v1

    if-eqz v1, :cond_8

    const/high16 v1, 0x41100000    # 9.0f

    goto :goto_7

    :cond_8
    const/high16 v1, 0x40e00000    # 7.0f

    :goto_7
    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->access$000(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;F)I

    move-result v0

    int-to-float v0, v0

    iget-object v1, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->paint:Landroid/graphics/Paint;

    move/from16 v12, v20

    invoke-virtual {v9, v10, v12, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 142
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->paint:Landroid/graphics/Paint;

    const v1, -0xaa889a

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 143
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->access$000(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;F)I

    move-result v0

    int-to-float v0, v0

    iget-object v1, v8, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v10, v12, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 144
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 146
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 147
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_2

    .line 155
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eq v0, v1, :cond_2

    .line 156
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    nop

    .line 155
    :goto_1
    return v1

    .line 148
    :cond_3
    :goto_2
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->requestFocus()Z

    .line 149
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v0, v2}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->access$000(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->getHeight()I

    move-result v3

    iget-object v4, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    invoke-static {v4, v2}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->access$000(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;F)I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    .line 150
    cmpg-float v4, v3, v0

    if-gtz v4, :cond_4

    return v1

    .line 151
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sub-float/2addr p1, v0

    sub-float/2addr v3, v0

    div-float/2addr p1, v3

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 152
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->this$0:Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    mul-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    rsub-int/lit8 p1, p1, 0x6

    invoke-static {v0, p1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->access$200(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;I)V

    .line 153
    return v1
.end method
