.class final Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;
.super Landroid/widget/FrameLayout;
.source "SettingsPlusKeyboardIme.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "LetterTile"
.end annotation


# instance fields
.field final primary:Landroid/widget/TextView;

.field final secondary:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 277
    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    .line 278
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 279
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->setFocusable(Z)V

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->setClickable(Z)V

    .line 280
    const v1, -0xc5bfbc

    const/4 v2, 0x0

    invoke-static {p1, v1, v2}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$000(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 281
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->primary:Landroid/widget/TextView;

    .line 282
    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->primary:Landroid/widget/TextView;

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    iget-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->primary:Landroid/widget/TextView;

    const v1, -0xa080b

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 284
    iget-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->primary:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 285
    iget-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->primary:Landroid/widget/TextView;

    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 286
    iget-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->primary:Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 287
    iget-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->primary:Landroid/widget/TextView;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {p1, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    move-result v1

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {p1, v3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    move-result v3

    invoke-virtual {p2, v2, v1, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 288
    iget-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->primary:Landroid/widget/TextView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->secondary:Landroid/widget/TextView;

    .line 290
    iget-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->secondary:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 291
    iget-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->secondary:Landroid/widget/TextView;

    const p3, -0x47383c

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 292
    iget-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->secondary:Landroid/widget/TextView;

    const/high16 p3, 0x41200000    # 10.0f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 293
    iget-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->secondary:Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 294
    iget-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->secondary:Landroid/widget/TextView;

    const/16 p3, 0x35

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 295
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p2, v0, v0, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 296
    const/high16 p3, 0x40000000    # 2.0f

    invoke-static {p1, p3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    move-result p3

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I

    move-result p1

    invoke-virtual {p2, v2, p3, p1, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 297
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->secondary:Landroid/widget/TextView;

    invoke-virtual {p0, p1, p2}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 298
    return-void
.end method


# virtual methods
.method select(Z)V
    .locals 3

    .line 300
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    if-eqz p1, :cond_0

    const v1, -0xa49995

    goto :goto_0

    :cond_0
    const v1, -0xc5bfbc

    :goto_0
    if-eqz p1, :cond_1

    const v2, -0x3a2714

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$000(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 301
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->primary:Landroid/widget/TextView;

    const v1, -0xa080b

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 302
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->secondary:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    const p1, -0x260d1e

    goto :goto_2

    :cond_2
    const p1, -0x47383c

    :goto_2
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 303
    return-void
.end method
