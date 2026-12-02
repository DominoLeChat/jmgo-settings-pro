.class public final Lcom/jmgo/setting/recovery/SoundEqVerticalBand;
.super Landroid/widget/LinearLayout;
.source "SoundEqVerticalBand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;,
        Lcom/jmgo/setting/recovery/SoundEqVerticalBand$ChangeListener;
    }
.end annotation


# instance fields
.field private actionFocus:Landroid/view/View;

.field private focusHelp:Ljava/lang/Runnable;

.field private final frequency:Ljava/lang/String;

.field private gain:I

.field private onChange:Lcom/jmgo/setting/recovery/SoundEqVerticalBand$ChangeListener;

.field private final title:Ljava/lang/String;

.field private final titleView:Landroid/widget/TextView;

.field private final track:Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;

.field private final valueView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 7

    .line 46
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 47
    iput-object p2, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->title:Ljava/lang/String;

    .line 48
    iput-object p3, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->frequency:Ljava/lang/String;

    .line 49
    const/4 v0, 0x6

    invoke-static {v0, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    const/4 v0, -0x6

    invoke-static {v0, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    iput p4, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->gain:I

    .line 50
    const/4 p4, 0x1

    invoke-virtual {p0, p4}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setOrientation(I)V

    .line 51
    invoke-virtual {p0, p4}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setFocusable(Z)V

    .line 52
    invoke-virtual {p0, p4}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setClickable(Z)V

    .line 53
    const/high16 p4, 0x40400000    # 3.0f

    invoke-direct {p0, p4}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->dp(F)I

    move-result v0

    invoke-direct {p0, p4}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->dp(F)I

    move-result v1

    invoke-direct {p0, p4}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->dp(F)I

    move-result v2

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->dp(F)I

    move-result v3

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setPadding(IIII)V

    .line 54
    const/4 v0, 0x0

    invoke-static {p1, v0, v0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 55
    const v5, -0x431634

    const/16 v6, 0x1e

    const-string v3, ""

    const/16 v4, 0xf

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->label(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->valueView:Landroid/widget/TextView;

    .line 56
    new-instance v0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;

    invoke-direct {v0, p0, p1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;-><init>(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->track:Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;

    .line 57
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42e60000    # 115.0f

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->dp(F)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 58
    invoke-direct {p0, p4}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 59
    invoke-direct {p0, p4}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->dp(F)I

    move-result p4

    iput p4, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 60
    iget-object p4, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->track:Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;

    invoke-virtual {p0, p4, v0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    const v5, -0x171313

    const/16 v6, 0x1c

    const/16 v4, 0xc

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->label(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->titleView:Landroid/widget/TextView;

    .line 62
    const v4, -0x4a4242

    const/16 v5, 0x15

    const/16 v3, 0xa

    move-object v0, p0

    move-object v1, p1

    move-object v2, p3

    invoke-direct/range {v0 .. v5}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->label(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    .line 63
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->refresh()V

    .line 64
    new-instance p2, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;Landroid/content/Context;)V

    invoke-virtual {p0, p2}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 71
    new-instance p1, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;)V

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 87
    new-instance p1, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$$ExternalSyntheticLambda2;-><init>(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;)V

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 90
    return-void
.end method

.method static synthetic access$000(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;F)I
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;)I
    .locals 0

    .line 19
    iget p0, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->gain:I

    return p0
.end method

.method static synthetic access$200(Lcom/jmgo/setting/recovery/SoundEqVerticalBand;I)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->propose(I)V

    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 33
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr v0, p1

    float-to-int p1, v0

    return p1
.end method

.method private label(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;
    .locals 1

    .line 36
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 37
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 38
    int-to-float p1, p3

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 39
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 40
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 41
    const/4 p1, 0x2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 42
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p2, p5

    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->dp(F)I

    move-result p2

    const/4 p3, -0x1

    invoke-direct {p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, p1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 43
    return-object v0
.end method

.method private propose(I)V
    .locals 1

    .line 99
    const/4 v0, 0x6

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, -0x6

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 100
    iget v0, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->gain:I

    if-ne p1, v0, :cond_0

    return-void

    .line 101
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->onChange:Lcom/jmgo/setting/recovery/SoundEqVerticalBand$ChangeListener;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->onChange:Lcom/jmgo/setting/recovery/SoundEqVerticalBand$ChangeListener;

    invoke-interface {v0, p1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$ChangeListener;->onChange(I)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 102
    :cond_1
    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setValueSilently(I)V

    .line 103
    return-void

    .line 101
    :cond_2
    :goto_0
    return-void
.end method

.method private refresh()V
    .locals 3

    .line 105
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->valueView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->gain:I

    if-lez v2, :cond_0

    const-string v2, "+"

    goto :goto_0

    :cond_0
    const-string v2, ""

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->gain:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s682:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->frequency:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->gain:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s683:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 107
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->track:Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->invalidate()V

    .line 108
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$com-jmgo-setting-recovery-SoundEqVerticalBand(Landroid/content/Context;Landroid/view/View;Z)V
    .locals 0

    .line 65
    const/4 p2, 0x0

    invoke-static {p1, p3, p2}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 66
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->titleView:Landroid/widget/TextView;

    if-eqz p3, :cond_0

    const/4 p2, -0x1

    goto :goto_0

    :cond_0
    const p2, -0x171313

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 67
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->valueView:Landroid/widget/TextView;

    if-eqz p3, :cond_1

    const p2, -0x2b0021

    goto :goto_1

    :cond_1
    const p2, -0x431634

    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 68
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->track:Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;

    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand$Track;->invalidate()V

    .line 69
    if-eqz p3, :cond_2

    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->focusHelp:Ljava/lang/Runnable;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->focusHelp:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 70
    :cond_2
    return-void
.end method

.method synthetic lambda$new$1$com-jmgo-setting-recovery-SoundEqVerticalBand(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 72
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x0

    if-eqz p1, :cond_0

    return p3

    .line 73
    :cond_0
    const/16 p1, 0x13

    const/4 v0, 0x1

    if-ne p2, p1, :cond_1

    .line 74
    iget p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->gain:I

    add-int/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->propose(I)V

    return v0

    .line 76
    :cond_1
    const/16 p1, 0x14

    if-ne p2, p1, :cond_2

    .line 77
    iget p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->gain:I

    sub-int/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->propose(I)V

    return v0

    .line 79
    :cond_2
    const/16 p1, 0x17

    if-eq p2, p1, :cond_4

    const/16 p1, 0x42

    if-ne p2, p1, :cond_3

    goto :goto_0

    .line 85
    :cond_3
    return p3

    .line 81
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->actionFocus:Landroid/view/View;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->actionFocus:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 82
    :cond_5
    return v0
.end method

.method synthetic lambda$new$2$com-jmgo-setting-recovery-SoundEqVerticalBand(Landroid/view/View;)V
    .locals 0

    .line 88
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->actionFocus:Landroid/view/View;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->actionFocus:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 89
    :cond_0
    return-void
.end method

.method public setActionFocus(Landroid/view/View;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->actionFocus:Landroid/view/View;

    return-void
.end method

.method public setFocusHelp(Ljava/lang/Runnable;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->focusHelp:Ljava/lang/Runnable;

    return-void
.end method

.method public setListener(Lcom/jmgo/setting/recovery/SoundEqVerticalBand$ChangeListener;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->onChange:Lcom/jmgo/setting/recovery/SoundEqVerticalBand$ChangeListener;

    return-void
.end method

.method public setValueSilently(I)V
    .locals 1

    .line 96
    const/4 v0, 0x6

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, -0x6

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->gain:I

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->refresh()V

    .line 97
    return-void
.end method

.method public value()I
    .locals 1

    .line 94
    iget v0, p0, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->gain:I

    return v0
.end method
