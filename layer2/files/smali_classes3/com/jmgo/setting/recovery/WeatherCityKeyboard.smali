.class public final Lcom/jmgo/setting/recovery/WeatherCityKeyboard;
.super Ljava/lang/Object;
.source "WeatherCityKeyboard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/WeatherCityKeyboard$Accept;
    }
.end annotation


# static fields
.field private static final COMMANDS:[Ljava/lang/String;

.field private static final EN:[[Ljava/lang/String;

.field private static final MAIN:Landroid/os/Handler;

.field private static final RU:[[Ljava/lang/String;

.field private static volatile active:Lcom/jmgo/setting/recovery/WeatherCityKeyboard;


# instance fields
.field private final c:Landroid/content/Context;

.field private col:I

.field private final dialog:Landroid/app/Dialog;

.field private final entry:Landroid/widget/TextView;

.field private final input:Ljava/lang/StringBuilder;

.field private final keys:Landroid/widget/LinearLayout;

.field private final language:Landroid/widget/TextView;

.field private final onSearch:Lcom/jmgo/setting/recovery/WeatherCityKeyboard$Accept;

.field private row:I

.field private final rows:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/ArrayList<",
            "Landroid/widget/TextView;",
            ">;>;"
        }
    .end annotation
.end field

.field private russian:Z


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->MAIN:Landroid/os/Handler;

    .line 26
    const-string v11, "\u0437"

    const-string v12, "\u0445"

    const-string v2, "\u0439"

    const-string v3, "\u0446"

    const-string v4, "\u0443"

    const-string v5, "\u043a"

    const-string v6, "\u0435"

    const-string v7, "\u043d"

    const-string v8, "\u0433"

    const-string v9, "\u0448"

    const-string v10, "\u0449"

    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    move-result-object v0

    const-string v10, "\u0436"

    const-string v11, "\u044d"

    const-string v1, "\u0444"

    const-string v2, "\u044b"

    const-string v3, "\u0432"

    const-string v4, "\u0430"

    const-string v5, "\u043f"

    const-string v6, "\u0440"

    const-string v7, "\u043e"

    const-string v8, "\u043b"

    const-string v9, "\u0434"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v1

    const-string v11, "\u0451"

    const-string v12, "\u044a"

    const-string v2, "\u044f"

    const-string v3, "\u0447"

    const-string v4, "\u0441"

    const-string v5, "\u043c"

    const-string v6, "\u0438"

    const-string v7, "\u0442"

    const-string v8, "\u044c"

    const-string v9, "\u0431"

    const-string v10, "\u044e"

    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->RU:[[Ljava/lang/String;

    .line 31
    const-string v9, "o"

    const-string v10, "p"

    const-string v1, "q"

    const-string v2, "w"

    const-string v3, "e"

    const-string v4, "r"

    const-string v5, "t"

    const-string v6, "y"

    const-string v7, "u"

    const-string v8, "i"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    const-string v8, "k"

    const-string v9, "l"

    const-string v1, "a"

    const-string v2, "s"

    const-string v3, "d"

    const-string v4, "f"

    const-string v5, "g"

    const-string v6, "h"

    const-string v7, "j"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    const-string v9, "\'"

    const-string v10, "."

    const-string v2, "z"

    const-string v3, "x"

    const-string v4, "c"

    const-string v5, "v"

    const-string v6, "b"

    const-string v7, "n"

    const-string v8, "m"

    filled-new-array/range {v2 .. v10}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->EN:[[Ljava/lang/String;

    .line 36
    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s828:Ljava/lang/String;

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s829:Ljava/lang/String;

    const-string v1, "RU / EN"

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s830:Ljava/lang/String;

    const-string v3, "-"

    const-string v4, "\u232b"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->COMMANDS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/jmgo/setting/recovery/WeatherCityKeyboard$Accept;)V
    .locals 7

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->rows:Ljava/util/ArrayList;

    .line 44
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->russian:Z

    invoke-static {}, Lcom/jmgo/setting/plus/Plus;->isRu()Z

    move-result v0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->russian:Z

    const/4 v0, 0x1

    .line 45
    const/4 v1, 0x0

    iput v1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->row:I

    iput v1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->col:I

    .line 47
    iput-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->c:Landroid/content/Context;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->onSearch:Lcom/jmgo/setting/recovery/WeatherCityKeyboard$Accept;

    .line 48
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    const/16 p3, 0x50

    if-gt p1, p3, :cond_0

    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    :cond_0
    new-instance p1, Landroid/app/Dialog;

    iget-object p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->c:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dialog:Landroid/app/Dialog;

    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 50
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->c:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 51
    const/16 p2, 0x12

    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dp(I)I

    move-result p3

    const/16 v2, 0xe

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dp(I)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dp(I)I

    move-result p2

    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dp(I)I

    move-result v4

    invoke-virtual {p1, p3, v2, p2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const p2, -0xd9dcd2

    const p3, -0x8f9c8a

    invoke-direct {p0, p2, p3, v0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->bg(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 52
    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s831:Ljava/lang/String;

    const/16 p3, 0x14

    invoke-direct {p0, p2, p3, v0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p2

    .line 53
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x24

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dp(I)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s832:Ljava/lang/String;

    const/16 v2, 0xc

    invoke-direct {p0, p2, v2, v1}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->language:Landroid/widget/TextView;

    .line 55
    iget-object p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->language:Landroid/widget/TextView;

    const v4, -0x424e3c

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 56
    iget-object p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->language:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x1b

    invoke-direct {p0, v6}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dp(I)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 57
    const-string p2, ""

    invoke-direct {p0, p2, p3, v0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->entry:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->entry:Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->entry:Landroid/widget/TextView;

    sget-object p3, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 58
    iget-object p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->entry:Landroid/widget/TextView;

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setGravity(I)V

    iget-object p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->entry:Landroid/widget/TextView;

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dp(I)I

    move-result p3

    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dp(I)I

    move-result v2

    invoke-virtual {p2, p3, v1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 59
    iget-object p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->entry:Landroid/widget/TextView;

    const p3, -0xcacdc1

    const v2, -0xa3ac9c

    invoke-direct {p0, p3, v2, v0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->bg(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 60
    iget-object p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->entry:Landroid/widget/TextView;

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x30

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dp(I)I

    move-result v2

    invoke-direct {p3, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->c:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->keys:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 62
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p2, v5, v1, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 63
    const/16 p3, 0xd

    invoke-direct {p0, p3}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dp(I)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object p3, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    iget-object p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dialog:Landroid/app/Dialog;

    invoke-virtual {p2, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 65
    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dialog:Landroid/app/Dialog;

    new-instance p2, Lcom/jmgo/setting/recovery/WeatherCityKeyboard$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 66
    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dialog:Landroid/app/Dialog;

    new-instance p2, Lcom/jmgo/setting/recovery/WeatherCityKeyboard$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/WeatherCityKeyboard;)V

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 67
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->refreshInput()V

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->rebuild()V

    .line 68
    return-void
.end method

.method private bg(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 71
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 p1, 0x7

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-direct {p0, p3}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private dispatch(I)V
    .locals 3

    .line 157
    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    .line 158
    :cond_0
    const/16 v0, 0x17

    if-eq p1, v0, :cond_7

    const/16 v0, 0x42

    if-eq p1, v0, :cond_7

    const/16 v0, 0xa0

    if-ne p1, v0, :cond_1

    goto :goto_2

    .line 161
    :cond_1
    const/16 v0, 0x15

    const/4 v1, 0x1

    if-ne p1, v0, :cond_2

    iget p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->row:I

    iget v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->col:I

    sub-int/2addr v0, v1

    invoke-direct {p0, p1, v0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->focus(II)V

    goto :goto_1

    .line 162
    :cond_2
    const/16 v0, 0x16

    if-ne p1, v0, :cond_3

    iget p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->row:I

    iget v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->col:I

    add-int/2addr v0, v1

    invoke-direct {p0, p1, v0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->focus(II)V

    goto :goto_1

    .line 163
    :cond_3
    const/16 v0, 0x13

    if-eq p1, v0, :cond_4

    const/16 v2, 0x14

    if-ne p1, v2, :cond_6

    .line 164
    :cond_4
    iget v2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->row:I

    if-ne p1, v0, :cond_5

    const/4 p1, -0x1

    goto :goto_0

    :cond_5
    move p1, v1

    :goto_0
    add-int/2addr v2, p1

    .line 165
    if-ltz v2, :cond_6

    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->rows:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v2, p1, :cond_6

    .line 166
    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->rows:Ljava/util/ArrayList;

    iget v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->row:I

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v1

    .line 167
    iget v1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->col:I

    int-to-float v1, v1

    int-to-float v0, v0

    mul-float/2addr v1, v0

    int-to-float p1, p1

    div-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-direct {p0, v2, p1}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->focus(II)V

    .line 170
    :cond_6
    :goto_1
    return-void

    .line 159
    :cond_7
    :goto_2
    iget p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->row:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_8

    sget-object p1, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->COMMANDS:[Ljava/lang/String;

    goto :goto_4

    :cond_8
    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->russian:Z

    if-eqz p1, :cond_9

    sget-object p1, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->RU:[[Ljava/lang/String;

    goto :goto_3

    :cond_9
    sget-object p1, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->EN:[[Ljava/lang/String;

    :goto_3
    iget v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->row:I

    aget-object p1, p1, v0

    :goto_4
    iget v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->col:I

    aget-object p1, p1, v0

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->key(Ljava/lang/String;)V

    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 69
    int-to-float p1, p1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private static dpStatic(Landroid/content/Context;I)I
    .locals 0

    .line 94
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private focus(II)V
    .locals 1

    .line 152
    if-ltz p1, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 153
    :cond_0
    iput p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->row:I

    iget-object v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->col:I

    .line 154
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->paint()V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->rows:Ljava/util/ArrayList;

    iget p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->row:I

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    iget p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->col:I

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->requestFocus()Z

    .line 155
    return-void

    .line 152
    :cond_1
    :goto_0
    return-void
.end method

.method private key(Ljava/lang/String;)V
    .locals 5

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/plus/Plus;->weatherCommand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 124
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "\u041e\u0447\u0438\u0441\u0442\u0438\u0442\u044c"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_1

    :sswitch_1
    const-string v0, "\u041f\u0440\u043e\u0431\u0435\u043b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_1

    :sswitch_2
    const-string v0, "\u041d\u0430\u0439\u0442\u0438"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_3
    const-string v0, "\u232b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v4

    goto :goto_1

    :sswitch_4
    const-string v0, "RU / EN"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 134
    iget-object v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/16 v1, 0x4b

    if-ge v0, v1, :cond_3

    .line 135
    iget-object v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_2

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    .line 130
    :pswitch_0
    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 131
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lt v0, v2, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->onSearch:Lcom/jmgo/setting/recovery/WeatherCityKeyboard$Accept;

    invoke-interface {v0, p1}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard$Accept;->search(Ljava/lang/String;)V

    goto :goto_2

    :cond_1
    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->entry:Landroid/widget/TextView;

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s833:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 132
    :goto_2
    return-void

    .line 128
    :pswitch_1
    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_3

    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p1

    const/16 v0, 0x20

    if-eq p1, v0, :cond_3

    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 127
    :pswitch_2
    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_4

    .line 126
    :pswitch_3
    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_3

    iget-object p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 125
    :pswitch_4
    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->russian:Z

    xor-int/2addr p1, v4

    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->russian:Z

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->rebuild()V

    invoke-direct {p0, v1, v3}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->focus(II)V

    return-void

    .line 135
    :cond_2
    :goto_3
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    :cond_3
    :goto_4
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->refreshInput()V

    .line 139
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7b5c4a09 -> :sswitch_4
        0x232b -> :sswitch_3
        0x3bee5d9c -> :sswitch_2
        0x462a891a -> :sswitch_1
        0x66c1e6b2 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic lambda$new$0(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 65
    invoke-static {p2}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->onRemoteKey(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$onRemoteKey$4(Lcom/jmgo/setting/recovery/WeatherCityKeyboard;I)V
    .locals 1

    .line 185
    sget-object v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->active:Lcom/jmgo/setting/recovery/WeatherCityKeyboard;

    if-ne v0, p0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dispatch(I)V

    :cond_0
    return-void
.end method

.method public static onRemoteKey(Landroid/view/KeyEvent;)Z
    .locals 7

    .line 173
    sget-object v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->active:Lcom/jmgo/setting/recovery/WeatherCityKeyboard;

    .line 174
    const/4 v1, 0x0

    if-eqz v0, :cond_6

    if-eqz p0, :cond_6

    iget-object v2, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dialog:Landroid/app/Dialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_1

    .line 175
    :cond_0
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    .line 176
    const/16 v3, 0x13

    const/4 v4, 0x4

    const/16 v5, 0x42

    const/16 v6, 0x17

    if-eq v2, v3, :cond_1

    const/16 v3, 0x14

    if-eq v2, v3, :cond_1

    const/16 v3, 0x15

    if-eq v2, v3, :cond_1

    const/16 v3, 0x16

    if-eq v2, v3, :cond_1

    if-eq v2, v6, :cond_1

    if-eq v2, v5, :cond_1

    const/16 v3, 0xa0

    if-eq v2, v3, :cond_1

    if-eq v2, v4, :cond_1

    .line 179
    return v1

    .line 180
    :cond_1
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    return v3

    .line 181
    :cond_2
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p0

    if-lez p0, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_3

    if-ne v2, v4, :cond_4

    .line 182
    :cond_3
    return v3

    .line 183
    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "key="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " row="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v1, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->row:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " col="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v1, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->col:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "JMGO_RUKeyboard"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne p0, v1, :cond_5

    invoke-direct {v0, v2}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dispatch(I)V

    goto :goto_0

    .line 185
    :cond_5
    sget-object p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/WeatherCityKeyboard$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0, v2}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard$$ExternalSyntheticLambda2;-><init>(Lcom/jmgo/setting/recovery/WeatherCityKeyboard;I)V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 186
    :goto_0
    return v3

    .line 174
    :cond_6
    :goto_1
    return v1
.end method

.method private paint()V
    .locals 8

    .line 141
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->rows:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_6

    .line 142
    move v2, v0

    :goto_1
    iget-object v3, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->rows:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 143
    iget-object v3, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->rows:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 144
    iget v4, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->row:I

    const/4 v5, 0x1

    if-ne v1, v4, :cond_0

    iget v4, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->col:I

    if-ne v2, v4, :cond_0

    move v4, v5

    goto :goto_2

    :cond_0
    move v4, v0

    .line 145
    :goto_2
    if-eqz v4, :cond_1

    const v6, -0x919c87

    goto :goto_3

    :cond_1
    const v6, -0xc5cabe

    .line 146
    :goto_3
    if-eqz v4, :cond_2

    const v7, -0xa1301

    goto :goto_4

    :cond_2
    const v7, -0xaeb5a6

    :goto_4
    if-eqz v4, :cond_3

    const/4 v5, 0x3

    .line 145
    :cond_3
    invoke-direct {p0, v6, v7, v5}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->bg(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 147
    if-eqz v4, :cond_4

    const/4 v4, -0x1

    goto :goto_5

    :cond_4
    const v4, -0x192015

    :goto_5
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 142
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 141
    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 150
    :cond_6
    return-void
.end method

.method private rebuild()V
    .locals 16

    .line 96
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v1, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->rows:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 97
    iget-boolean v1, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->russian:Z

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->RU:[[Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->EN:[[Ljava/lang/String;

    .line 98
    :goto_0
    const/4 v2, 0x0

    move v3, v2

    :goto_1
    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x1

    if-ge v3, v4, :cond_4

    .line 99
    if-ne v3, v5, :cond_1

    sget-object v4, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->COMMANDS:[Ljava/lang/String;

    goto :goto_2

    :cond_1
    aget-object v4, v1, v3

    .line 100
    :goto_2
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->c:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v8, 0x11

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 101
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v9, v2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 102
    const/4 v11, 0x5

    invoke-direct {v0, v11}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dp(I)I

    move-result v11

    iput v11, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v11, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {v11, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iget-object v11, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->rows:Ljava/util/ArrayList;

    invoke-virtual {v11, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 104
    move v11, v2

    :goto_3
    array-length v12, v4

    if-ge v11, v12, :cond_3

    .line 105
    aget-object v12, v4, v11

    .line 106
    if-ne v3, v5, :cond_2

    const/16 v13, 0xf

    goto :goto_4

    :cond_2
    const/16 v13, 0x14

    :goto_4
    invoke-direct {v0, v12, v13, v2}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v13

    .line 107
    invoke-virtual {v13, v6}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-virtual {v13, v6}, Landroid/widget/TextView;->setClickable(Z)V

    .line 108
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v2, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 109
    const/4 v15, 0x2

    invoke-direct {v0, v15}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dp(I)I

    move-result v2

    iput v2, v14, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-direct {v0, v15}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dp(I)I

    move-result v2

    iput v2, v14, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 110
    invoke-virtual {v7, v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    nop

    .line 114
    new-instance v2, Lcom/jmgo/setting/recovery/WeatherCityKeyboard$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard$$ExternalSyntheticLambda3;-><init>(Lcom/jmgo/setting/recovery/WeatherCityKeyboard;)V

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 115
    new-instance v2, Lcom/jmgo/setting/recovery/WeatherCityKeyboard$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0, v3, v11, v12}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard$$ExternalSyntheticLambda4;-><init>(Lcom/jmgo/setting/recovery/WeatherCityKeyboard;IILjava/lang/String;)V

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    add-int/lit8 v11, v11, 0x1

    const/4 v2, 0x0

    goto :goto_3

    .line 98
    :cond_3
    add-int/lit8 v3, v3, 0x1

    const/4 v2, 0x0

    goto :goto_1

    .line 118
    :cond_4
    iget v1, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->row:I

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->row:I

    iget v1, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->col:I

    iget-object v2, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->rows:Ljava/util/ArrayList;

    iget v3, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->row:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v6

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->col:I

    .line 119
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->paint()V

    .line 120
    iget-object v1, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->language:Landroid/widget/TextView;

    iget-boolean v2, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->russian:Z

    if-eqz v2, :cond_5

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s834:Ljava/lang/String;

    goto :goto_5

    :cond_5
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s835:Ljava/lang/String;

    :goto_5
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    return-void
.end method

.method private refreshInput()V
    .locals 2

    .line 122
    iget-object v0, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->entry:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->input:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s836:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;Lcom/jmgo/setting/recovery/WeatherCityKeyboard$Accept;)V
    .locals 5

    .line 80
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 81
    :cond_0
    new-instance v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;

    invoke-direct {v0, p0, p1, p2}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/jmgo/setting/recovery/WeatherCityKeyboard$Accept;)V

    .line 82
    iget-object p1, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 83
    :cond_1
    const/16 p2, 0x7f6

    invoke-virtual {p1, p2}, Landroid/view/Window;->setType(I)V

    .line 84
    new-instance p2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {p2, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, p2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 85
    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/Window;->clearFlags(I)V

    .line 86
    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/view/Window;->addFlags(I)V

    .line 87
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    const v2, 0x3f28f5c3    # 0.66f

    iput v2, p2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    invoke-virtual {p1, p2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 88
    iget-object p2, v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dialog:Landroid/app/Dialog;

    invoke-virtual {p2}, Landroid/app/Dialog;->show()V

    sput-object v0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->active:Lcom/jmgo/setting/recovery/WeatherCityKeyboard;

    .line 89
    const/16 p2, 0x320

    invoke-static {p0, p2}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dpStatic(Landroid/content/Context;I)I

    move-result p2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v3, 0x1e

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dpStatic(Landroid/content/Context;I)I

    move-result v4

    sub-int/2addr v2, v4

    invoke-static {p2, v2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 90
    const/16 v2, 0x1a0

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dpStatic(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->dpStatic(Landroid/content/Context;I)I

    move-result p0

    sub-int/2addr v4, p0

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 91
    invoke-virtual {p1, p2, p0}, Landroid/view/Window;->setLayout(II)V

    .line 92
    invoke-direct {v0, v1, v1}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->focus(II)V

    .line 93
    return-void
.end method

.method private text(Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 2

    .line 74
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const p1, -0x90d09

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 75
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 76
    if-eqz p3, :cond_0

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 p2, 0x1

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 77
    :cond_0
    return-object v0
.end method


# virtual methods
.method synthetic lambda$new$1$com-jmgo-setting-recovery-WeatherCityKeyboard(Landroid/content/DialogInterface;)V
    .locals 0

    .line 66
    sget-object p1, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->active:Lcom/jmgo/setting/recovery/WeatherCityKeyboard;

    if-ne p1, p0, :cond_0

    const/4 p1, 0x0

    sput-object p1, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->active:Lcom/jmgo/setting/recovery/WeatherCityKeyboard;

    :cond_0
    return-void
.end method

.method synthetic lambda$rebuild$2$com-jmgo-setting-recovery-WeatherCityKeyboard(Landroid/view/View;Z)V
    .locals 0

    .line 114
    if-eqz p2, :cond_0

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->paint()V

    :cond_0
    return-void
.end method

.method synthetic lambda$rebuild$3$com-jmgo-setting-recovery-WeatherCityKeyboard(IILjava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 115
    iput p1, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->row:I

    iput p2, p0, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->col:I

    invoke-direct {p0, p3}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->key(Ljava/lang/String;)V

    return-void
.end method
