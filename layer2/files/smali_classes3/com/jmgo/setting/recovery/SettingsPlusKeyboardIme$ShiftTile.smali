.class final Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;
.super Landroid/view/View;
.source "SettingsPlusKeyboardIme.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ShiftTile"
.end annotation


# instance fields
.field private final arrow:Landroid/graphics/Path;

.field private highlighted:Z

.field private final iconPaint:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 243
    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    .line 244
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 240
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->iconPaint:Landroid/graphics/Paint;

    .line 241
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->arrow:Landroid/graphics/Path;

    .line 242
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->highlighted:Z

    .line 245
    invoke-virtual {p0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->setClickable(Z)V

    .line 246
    invoke-virtual {p0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->setFocusable(Z)V

    .line 247
    const-string v1, "Shift"

    invoke-virtual {p0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 248
    const v1, -0xc5bfbc

    invoke-static {p1, v1, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$000(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 249
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 256
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 257
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 258
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    .line 259
    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static {v1, v3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v4, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-static {v4, v5}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v6, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v6, v5}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    .line 260
    iget-object v5, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->arrow:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    .line 261
    iget-object v5, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->arrow:Landroid/graphics/Path;

    iget-object v6, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v6, v3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v2, v3

    invoke-virtual {v5, v0, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 262
    iget-object v3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->arrow:Landroid/graphics/Path;

    add-float v5, v0, v1

    iget-object v6, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v6, v7}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v2

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 263
    iget-object v3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->arrow:Landroid/graphics/Path;

    add-float v5, v0, v4

    iget-object v6, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v6, v7}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v2

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 264
    iget-object v3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->arrow:Landroid/graphics/Path;

    iget-object v6, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v6, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v2

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 265
    iget-object v3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->arrow:Landroid/graphics/Path;

    sub-float v4, v0, v4

    iget-object v5, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v5, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v2

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 266
    iget-object v3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->arrow:Landroid/graphics/Path;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v5, v7}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v2

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 267
    iget-object v3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->arrow:Landroid/graphics/Path;

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v1, v7}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v2, v1

    invoke-virtual {v3, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 268
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->arrow:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 269
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->iconPaint:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->highlighted:Z

    if-eqz v1, :cond_0

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    const v1, -0xa080b

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 270
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->iconPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 271
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->arrow:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 272
    return-void
.end method

.method select(Z)V
    .locals 2

    .line 251
    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->highlighted:Z

    .line 252
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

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

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 253
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->invalidate()V

    .line 254
    return-void
.end method
