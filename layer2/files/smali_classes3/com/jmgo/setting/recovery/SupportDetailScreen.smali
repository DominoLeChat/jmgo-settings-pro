.class public final Lcom/jmgo/setting/recovery/SupportDetailScreen;
.super Ljava/lang/Object;
.source "SupportDetailScreen.java"


# static fields
.field private static final AV:Ljava/lang/String; = "https://4pda.to/forum/index.php?showuser=1648616"

.field private static final RR:Ljava/lang/String; = "https://4pda.to/forum/index.php?showuser=2948885"

.field private static final TAG:Ljava/lang/String; = "JMGO_SUPPORT_3781"

.field private static final WIDTH_TAG:Ljava/lang/String; = "jmgo_support_fill_standard_panel"

.field private static final WRAPPER_TAG:Ljava/lang/String; = "jmgo_support_page_overlay"

.field private static attachedPage:Landroid/view/ViewGroup;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addSpacer(Landroid/content/Context;Landroid/widget/LinearLayout;I)V
    .locals 3

    .line 84
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 85
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    int-to-float p2, p2

    const/4 v2, -0x1

    invoke-direct {p0, v2, v1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    return-void
.end method

.method public static attach(Landroid/view/ViewGroup;Landroid/content/Context;)V
    .locals 3

    .line 56
    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 57
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getTag()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "jmgo_support_page_overlay"

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 58
    :cond_1
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setTag(Ljava/lang/Object;)V

    .line 63
    new-instance v0, Lcom/jmgo/setting/recovery/SupportDetailScreen$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/SupportDetailScreen$$ExternalSyntheticLambda3;-><init>(Landroid/view/ViewGroup;)V

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 73
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    .line 74
    const/high16 v0, 0x438c0000    # 280.0f

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 75
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/lit8 v1, v1, 0x3

    .line 74
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->make(Landroid/content/Context;I)Landroid/view/View;

    move-result-object p1

    .line 76
    instance-of v0, p0, Landroid/widget/LinearLayout;

    const/4 v1, -0x1

    if-eqz v0, :cond_2

    .line 77
    move-object v0, p0

    check-cast v0, Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 79
    :cond_2
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    :goto_0
    sput-object p0, Lcom/jmgo/setting/recovery/SupportDetailScreen;->attachedPage:Landroid/view/ViewGroup;

    .line 81
    const-string p0, "JMGO_SUPPORT_3781"

    const-string p1, "SUPPORT_ATTACHED_IN_OEM_SECOND_PANE"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    return-void

    .line 56
    :cond_3
    :goto_1
    return-void
.end method

.method private static author(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 190
    const/16 v0, 0xc

    const v1, -0x6e2a06

    const/4 v2, 0x1

    invoke-static {p0, p2, v0, v1, v2}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 191
    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v3, v4, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 192
    const v1, 0x344d6e83

    const/4 v3, 0x7

    invoke-static {p0, v1, v3}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->background(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 193
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 194
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 195
    new-instance v1, Lcom/jmgo/setting/recovery/SupportDetailScreen$$ExternalSyntheticLambda0;

    invoke-direct {v1, p3, p0, p2}, Lcom/jmgo/setting/recovery/SupportDetailScreen$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 202
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x41d00000    # 26.0f

    invoke-static {p0, p3}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 p3, -0x2

    invoke-direct {p2, p3, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 203
    return-void
.end method

.method private static background(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 50
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 51
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 52
    int-to-float p1, p2

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 53
    return-object v0
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 36
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method private static fillNativeContentWidth(Landroid/view/View;)V
    .locals 5

    .line 208
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 209
    :cond_0
    nop

    .line 210
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 211
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 212
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 213
    if-nez v1, :cond_2

    return-void

    .line 214
    :cond_2
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 215
    iget v3, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v4, -0x1

    if-eq v3, v4, :cond_3

    .line 216
    iput v4, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 217
    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 220
    nop

    .line 221
    new-instance v1, Lcom/jmgo/setting/recovery/SupportDetailScreen$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, v0, v2}, Lcom/jmgo/setting/recovery/SupportDetailScreen$$ExternalSyntheticLambda2;-><init>(Landroid/view/View;II)V

    invoke-virtual {p0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 225
    return-void

    .line 208
    :cond_4
    :goto_1
    return-void
.end method

.method public static hide(Landroid/view/View;)V
    .locals 0

    .line 234
    return-void
.end method

.method static synthetic lambda$attach$0(Landroid/view/ViewGroup;)V
    .locals 0

    .line 63
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->fillNativeContentWidth(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$author$1(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 197
    :try_start_0
    new-instance p3, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-direct {p3, v0, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 198
    const/high16 p0, 0x10000000

    invoke-virtual {p3, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 199
    invoke-virtual {p1, p3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 200
    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "AUTHOR_URL_NOT_OPENED "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "JMGO_SUPPORT_3781"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 201
    :goto_0
    return-void
.end method

.method static synthetic lambda$fillNativeContentWidth$2(Landroid/view/View;II)V
    .locals 2

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SUPPORT_WIDTH_CHECK root="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 222
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " parent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " previousSpec="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " params="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 224
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    iget p0, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 221
    const-string p1, "JMGO_SUPPORT_3781"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic lambda$show$3(Landroid/view/View;)V
    .locals 0

    .line 228
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->fillNativeContentWidth(Landroid/view/View;)V

    return-void
.end method

.method private static make(Landroid/content/Context;I)Landroid/view/View;
    .locals 16

    .line 88
    move-object/from16 v1, p0

    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 89
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 90
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 91
    const/4 v5, 0x2

    invoke-virtual {v2, v5}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 92
    const-string v0, "jmgo_support_page_overlay"

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->setTag(Ljava/lang/Object;)V

    .line 93
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setFocusable(Z)V

    .line 94
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 95
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 96
    const/high16 v0, 0x41700000    # 15.0f

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v1, v8}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v10, 0x41300000    # 11.0f

    invoke-static {v1, v10}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v6, v7, v9, v0, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 97
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 99
    const/16 v0, 0x15

    const v7, -0xb090b

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s811:Ljava/lang/String;

    invoke-static {v1, v9, v0, v7, v3}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 100
    const/16 v7, 0x11

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 101
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    const/4 v11, -0x2

    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 103
    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v1, v12}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 104
    invoke-virtual {v6, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    invoke-static {v1, v6, v3}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->addSpacer(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    .line 107
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s812:Ljava/lang/String;

    const v9, -0xa080c

    invoke-static {v1, v0, v7, v9, v3}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 108
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 109
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 110
    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {v1, v12}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 111
    invoke-virtual {v6, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    const/16 v0, 0xe

    const v9, -0x221c1e

    sget-object v12, Lcom/jmgo/setting/plus/Tr;->s813:Ljava/lang/String;

    invoke-static {v1, v12, v0, v9, v4}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 117
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 118
    const/high16 v9, 0x40800000    # 4.0f

    invoke-static {v1, v9}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v12

    int-to-float v12, v12

    const v13, 0x3f851eb8    # 1.04f

    invoke-virtual {v0, v12, v13}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 119
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 120
    invoke-static {v1, v8}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 121
    invoke-virtual {v6, v0, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 124
    invoke-virtual {v12, v3}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 125
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v12, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 126
    const/16 v0, 0xa

    invoke-static {v1, v10, v0}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->background(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 127
    const/high16 v13, 0x40e00000    # 7.0f

    invoke-static {v1, v13}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v1, v13}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v1, v13}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v1, v13}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v12, v0, v14, v15, v9}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 130
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v9, "support_qr.png"

    invoke-virtual {v0, v9}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 131
    :try_start_1
    invoke-static {v9}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 132
    if-eqz v9, :cond_0

    :try_start_2
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    .line 133
    :cond_0
    if-eqz v0, :cond_1

    .line 134
    invoke-virtual {v12, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 135
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s814:Ljava/lang/String;

    invoke-virtual {v12, v0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 139
    goto :goto_1

    .line 133
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v9, "QR decode failed"

    invoke-direct {v0, v9}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 130
    :catchall_0
    move-exception v0

    move-object v14, v0

    if-eqz v9, :cond_2

    :try_start_3
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v9, v0

    :try_start_4
    invoke-virtual {v14, v9}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw v14
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 136
    :catchall_2
    move-exception v0

    .line 137
    const-string v9, "JMGO_SUPPORT_3781"

    const-string v14, "SUPPORT_QR_UNAVAILABLE"

    invoke-static {v9, v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 138
    const/16 v0, 0x8

    invoke-virtual {v12, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 140
    :goto_1
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x432f0000    # 175.0f

    invoke-static {v1, v9}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v1, v9}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v0, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 141
    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 142
    const/high16 v9, 0x41980000    # 19.0f

    invoke-static {v1, v9}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 143
    invoke-virtual {v6, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    const/16 v0, 0xd

    const v9, -0x3a292e

    sget-object v12, Lcom/jmgo/setting/plus/Tr;->s815:Ljava/lang/String;

    invoke-static {v1, v12, v0, v9, v3}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 146
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 147
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 148
    invoke-static {v1, v8}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 149
    invoke-virtual {v6, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    invoke-static {v1, v6, v5}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->addSpacer(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    .line 154
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 155
    const v5, 0x33596a70

    invoke-virtual {v0, v5}, Landroid/view/View;->setBackgroundColor(I)V

    .line 156
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v1, v8}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v5, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 157
    invoke-static {v1, v13}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 158
    invoke-virtual {v6, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 159
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s816:Ljava/lang/String;

    const v5, -0x4d3e40

    const/16 v9, 0xc

    invoke-static {v1, v0, v9, v5, v3}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 160
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 161
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x41900000    # 18.0f

    invoke-static {v1, v12}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-direct {v5, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 163
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 164
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 165
    const-string v5, "Avlaak"

    const-string v12, "https://4pda.to/forum/index.php?showuser=1648616"

    invoke-static {v1, v0, v5, v12}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->author(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    const-string v5, ",  "

    const v12, -0x514342

    invoke-static {v1, v5, v9, v12, v4}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 167
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x41d00000    # 26.0f

    invoke-static {v1, v14}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-direct {v13, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    const-string v5, "rrrr44"

    const-string v13, "https://4pda.to/forum/index.php?showuser=2948885"

    invoke-static {v1, v0, v5, v13}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->author(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s817:Ljava/lang/String;

    invoke-static {v1, v5, v9, v12, v4}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 170
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1, v14}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-direct {v12, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    const-string v5, "Yurilla"

    const v12, -0x6e2a06

    invoke-static {v1, v5, v9, v12, v3}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 172
    const/high16 v5, 0x40a00000    # 5.0f

    invoke-static {v1, v5}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v5}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v9, v4, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 173
    const v5, 0x344d6e83

    const/4 v9, 0x7

    invoke-static {v1, v5, v9}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->background(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 174
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1, v14}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v5, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42000000    # 32.0f

    invoke-static {v1, v5}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v3, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 176
    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v1, v5}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 177
    invoke-virtual {v6, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    const/16 v0, 0xb

    const v3, -0x554748

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s818:Ljava/lang/String;

    invoke-static {v1, v9, v0, v3, v4}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 181
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 182
    invoke-static {v1, v5}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 183
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 184
    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v1, v4}, Lcom/jmgo/setting/recovery/SupportDetailScreen;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 185
    invoke-virtual {v6, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v10, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    return-object v2
.end method

.method public static show(Landroid/view/View;)V
    .locals 1

    .line 227
    if-eqz p0, :cond_0

    .line 228
    new-instance v0, Lcom/jmgo/setting/recovery/SupportDetailScreen$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/SupportDetailScreen$$ExternalSyntheticLambda1;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 230
    :cond_0
    const-string p0, "JMGO_SUPPORT_3781"

    const-string v0, "SUPPORT_STANDARD_NATIVE_PANE"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    return-void
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 39
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 40
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 41
    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 42
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 43
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 44
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 45
    if-eqz p4, :cond_0

    const-string p1, "sans-serif-medium"

    invoke-static {p1, p0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 46
    :cond_0
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 47
    return-object v0
.end method
