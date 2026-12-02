.class final Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;
.super Landroid/view/View;
.source "AirMouseIntegrated.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/AirMouseIntegrated;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Pointer"
.end annotation


# instance fields
.field private final pen:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Landroid/content/Context;)V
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

    .line 351
    iput-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 350
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->pen:Landroid/graphics/Paint;

    .line 351
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 353
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$1000(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)F

    move-result v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$1100(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)F

    move-result v8

    .line 354
    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->pen:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->pen:Landroid/graphics/Paint;

    const v2, -0xeee6dd

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 355
    const/high16 v1, 0x41400000    # 12.0f

    iget-object v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->pen:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v8, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 356
    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->pen:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->pen:Landroid/graphics/Paint;

    const/high16 v2, 0x40400000    # 3.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->pen:Landroid/graphics/Paint;

    const v2, -0x60301

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 357
    const/high16 v1, 0x41300000    # 11.0f

    iget-object v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->pen:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v8, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 358
    const/high16 v9, 0x41a00000    # 20.0f

    sub-float v3, v0, v9

    const/high16 v10, 0x41600000    # 14.0f

    sub-float v5, v0, v10

    iget-object v7, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->pen:Landroid/graphics/Paint;

    move-object v2, p1

    move v4, v8

    move v6, v8

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 359
    add-float v3, v0, v10

    add-float v5, v0, v9

    iget-object v7, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->pen:Landroid/graphics/Paint;

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 360
    sub-float v3, v8, v9

    sub-float v5, v8, v10

    iget-object v6, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->pen:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, v0

    move v4, v0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 361
    add-float v3, v8, v10

    add-float v5, v8, v9

    iget-object v6, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->pen:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 362
    return-void
.end method
