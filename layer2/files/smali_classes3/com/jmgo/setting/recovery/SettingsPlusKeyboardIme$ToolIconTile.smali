.class final Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;
.super Landroid/view/View;
.source "SettingsPlusKeyboardIme.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ToolIconTile"
.end annotation


# instance fields
.field final arc:Landroid/graphics/RectF;

.field final kind:Ljava/lang/String;

.field final pen:Landroid/graphics/Paint;

.field selected:Z

.field final synthetic this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Ljava/lang/String;)V
    .locals 3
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

    .line 155
    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    .line 156
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 152
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->selected:Z

    .line 153
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    .line 154
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->arc:Landroid/graphics/RectF;

    .line 157
    iput-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->kind:Ljava/lang/String;

    .line 158
    invoke-virtual {p0, v2}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->setClickable(Z)V

    invoke-virtual {p0, v2}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->setFocusable(Z)V

    .line 159
    const-string v1, "QR"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s638:Ljava/lang/String;

    goto :goto_0

    .line 160
    :cond_0
    const-string v1, "MIC"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s639:Ljava/lang/String;

    goto :goto_0

    .line 161
    :cond_1
    const-string v1, "LEFT"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s640:Ljava/lang/String;

    goto :goto_0

    :cond_2
    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s641:Ljava/lang/String;

    .line 162
    :goto_0
    invoke-virtual {p0, p2}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 163
    const p2, -0xc5bfbc

    invoke-static {p1, p2, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$000(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 164
    return-void
.end method


# virtual methods
.method finder(Landroid/graphics/Canvas;FF)V
    .locals 9

    .line 171
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 172
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 173
    const/high16 v0, 0x40e00000    # 7.0f

    add-float v4, p2, v0

    add-float v5, p3, v0

    const v7, 0x3f4ccccd    # 0.8f

    iget-object v8, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const v6, 0x3f4ccccd    # 0.8f

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 174
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 175
    const v0, 0x40266666    # 2.6f

    add-float v2, p2, v0

    add-float v3, p3, v0

    const v0, 0x408ccccd    # 4.4f

    add-float v4, p2, v0

    add-float v5, p3, v0

    iget-object v6, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 176
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 178
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 179
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->getHeight()I

    move-result v1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    .line 180
    const/high16 v2, 0x41c00000    # 24.0f

    div-float/2addr v0, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 181
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 182
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v2

    invoke-virtual {p1, v1, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 183
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 184
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->selected:Z

    if-eqz v1, :cond_0

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    const v1, -0xa080b

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 185
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 186
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 187
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const/high16 v1, 0x40200000    # 2.5f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 188
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 189
    const-string v0, "QR"

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 190
    const/high16 v0, -0x3ee00000    # -10.0f

    invoke-virtual {p0, p1, v0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->finder(Landroid/graphics/Canvas;FF)V

    .line 191
    const/high16 v1, 0x40400000    # 3.0f

    invoke-virtual {p0, p1, v1, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->finder(Landroid/graphics/Canvas;FF)V

    .line 192
    invoke-virtual {p0, p1, v0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->finder(Landroid/graphics/Canvas;FF)V

    .line 193
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 194
    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    new-array v2, v0, [F

    fill-array-data v2, :array_1

    new-array v3, v0, [F

    fill-array-data v3, :array_2

    new-array v4, v0, [F

    fill-array-data v4, :array_3

    new-array v5, v0, [F

    fill-array-data v5, :array_4

    new-array v6, v0, [F

    fill-array-data v6, :array_5

    filled-new-array/range {v1 .. v6}, [[F

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_1
    const/4 v3, 0x6

    if-ge v2, v3, :cond_4

    aget-object v3, v0, v2

    .line 195
    aget v5, v3, v1

    const/4 v4, 0x1

    aget v6, v3, v4

    aget v7, v3, v1

    const v8, 0x400ccccd    # 2.2f

    add-float/2addr v7, v8

    aget v3, v3, v4

    add-float/2addr v8, v3

    iget-object v9, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 194
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 197
    :cond_1
    const-string v0, "MIC"

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 200
    const/4 v0, 0x0

    const/high16 v1, -0x40000000    # -2.0f

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 201
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 202
    const/high16 v10, 0x40800000    # 4.0f

    iget-object v11, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const/high16 v5, -0x3f800000    # -4.0f

    const/high16 v6, -0x3ef00000    # -9.0f

    const/high16 v7, 0x40800000    # 4.0f

    const/high16 v8, 0x40400000    # 3.0f

    const/high16 v9, 0x40800000    # 4.0f

    move-object v4, p1

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 203
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 204
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const/high16 v1, 0x40100000    # 2.25f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 205
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->arc:Landroid/graphics/RectF;

    const/high16 v1, -0x3f400000    # -6.0f

    const/high16 v2, 0x41200000    # 10.0f

    const/high16 v4, -0x3f000000    # -8.0f

    invoke-virtual {v0, v4, v1, v3, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 206
    iget-object v6, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->arc:Landroid/graphics/RectF;

    const/4 v9, 0x0

    iget-object v10, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const/4 v7, 0x0

    const/high16 v8, 0x43340000    # 180.0f

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 207
    const/high16 v4, 0x41500000    # 13.0f

    iget-object v5, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v3, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 208
    const/high16 v10, 0x41500000    # 13.0f

    iget-object v11, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const/high16 v7, -0x3f600000    # -5.0f

    const/high16 v8, 0x41500000    # 13.0f

    const/high16 v9, 0x40a00000    # 5.0f

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_2

    .line 209
    :cond_2
    const-string v0, "LEFT"

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 211
    const/high16 v5, 0x41000000    # 8.0f

    iget-object v6, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const/high16 v2, -0x3ed00000    # -11.0f

    const/high16 v3, -0x3f000000    # -8.0f

    const/high16 v4, -0x3ed00000    # -11.0f

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 212
    const/4 v11, 0x0

    iget-object v12, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const/high16 v8, -0x3f600000    # -5.0f

    const/4 v9, 0x0

    const/high16 v10, 0x41300000    # 11.0f

    move-object v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 213
    const/high16 v4, -0x3f400000    # -6.0f

    iget-object v5, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const/high16 v1, -0x3f600000    # -5.0f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 214
    const/high16 v10, 0x40c00000    # 6.0f

    iget-object v11, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const/high16 v7, -0x3f600000    # -5.0f

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 215
    :cond_3
    const-string v0, "RIGHT"

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 217
    const/high16 v5, 0x41000000    # 8.0f

    iget-object v6, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const/high16 v2, 0x41300000    # 11.0f

    const/high16 v3, -0x3f000000    # -8.0f

    const/high16 v4, 0x41300000    # 11.0f

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 218
    const/4 v11, 0x0

    iget-object v12, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const/high16 v8, -0x3ed00000    # -11.0f

    const/4 v9, 0x0

    const/high16 v10, 0x40a00000    # 5.0f

    move-object v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 219
    const/high16 v4, -0x3f400000    # -6.0f

    iget-object v5, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const/high16 v1, 0x40a00000    # 5.0f

    const/4 v2, 0x0

    const/high16 v3, -0x40800000    # -1.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 220
    const/high16 v10, 0x40c00000    # 6.0f

    iget-object v11, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->pen:Landroid/graphics/Paint;

    const/high16 v7, 0x40a00000    # 5.0f

    const/4 v8, 0x0

    const/high16 v9, -0x40800000    # -1.0f

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 222
    :cond_4
    :goto_2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 223
    return-void

    nop

    :array_0
    .array-data 4
        0x40400000    # 3.0f
        0x40400000    # 3.0f
    .end array-data

    :array_1
    .array-data 4
        0x40e00000    # 7.0f
        0x40400000    # 3.0f
    .end array-data

    :array_2
    .array-data 4
        0x40400000    # 3.0f
        0x40e00000    # 7.0f
    .end array-data

    :array_3
    .array-data 4
        0x41000000    # 8.0f
        0x41000000    # 8.0f
    .end array-data

    :array_4
    .array-data 4
        0x40e00000    # 7.0f
        -0x40800000    # -1.0f
    .end array-data

    :array_5
    .array-data 4
        -0x40800000    # -1.0f
        0x41000000    # 8.0f
    .end array-data
.end method

.method select(Z)V
    .locals 2

    .line 166
    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->selected:Z

    .line 167
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    if-eqz p1, :cond_0

    const v1, -0xa49995

    goto :goto_0

    :cond_0
    const v1, -0xc5bfbc

    :goto_0
    if-eqz p1, :cond_1

    const p1, -0x3a2714

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    invoke-static {v0, v1, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$000(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 168
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->invalidate()V

    .line 169
    return-void
.end method
