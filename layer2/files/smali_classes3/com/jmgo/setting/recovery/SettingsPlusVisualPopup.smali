.class public final Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;
.super Ljava/lang/Object;
.source "SettingsPlusVisualPopup.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "JMGO_POPUP_3827"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static action(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 2

    .line 45
    const/16 v0, 0x10

    const/4 v1, -0x1

    invoke-static {p0, p1, v0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 46
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 47
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 48
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 49
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setFocusableInTouchMode(Z)V

    .line 50
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->background(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 51
    new-instance v0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1, p0}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda3;-><init>(Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 55
    new-instance p0, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda4;

    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    return-object p1
.end method

.method private static background(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 30
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 31
    if-eqz p1, :cond_0

    const v1, -0xbc9ca6

    goto :goto_0

    :cond_0
    const v1, -0xd8cfc7

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 32
    const/16 v1, 0xd

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 33
    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result p0

    if-eqz p1, :cond_1

    const p1, -0x6e3053

    goto :goto_1

    :cond_1
    const p1, -0xa8938b

    :goto_1
    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 34
    return-object v0
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 27
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$action$0(Landroid/widget/TextView;Landroid/content/Context;Landroid/view/View;Z)V
    .locals 0

    .line 52
    invoke-static {p1, p3}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->background(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 53
    if-eqz p3, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const p1, -0x25171e

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 54
    return-void
.end method

.method static synthetic lambda$action$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 55
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$show$2([Landroid/widget/PopupWindow;)V
    .locals 2

    .line 94
    const/4 v0, 0x0

    aget-object v1, p0, v0

    if-eqz v1, :cond_0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 95
    :cond_0
    return-void
.end method

.method static synthetic lambda$show$3(Ljava/lang/Runnable;[ZLandroid/content/Context;[Landroid/widget/PopupWindow;)V
    .locals 3

    .line 99
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 100
    :cond_0
    aput-boolean v0, p1, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 105
    aget-object p0, p3, v1

    if-eqz p0, :cond_1

    aget-object p0, p3, v1

    :goto_0
    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    goto :goto_1

    .line 101
    :catchall_0
    move-exception p0

    .line 102
    :try_start_1
    const-string p1, "JMGO_POPUP_3827"

    const-string v2, "CONFIRM_ACTION_FAILED"

    invoke-static {p1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 103
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s666:Ljava/lang/String;

    invoke-static {p2, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 105
    aget-object p0, p3, v1

    if-eqz p0, :cond_1

    aget-object p0, p3, v1

    goto :goto_0

    .line 107
    :cond_1
    :goto_1
    return-void

    .line 105
    :catchall_1
    move-exception p0

    aget-object p1, p3, v1

    if-eqz p1, :cond_2

    aget-object p1, p3, v1

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 106
    :cond_2
    throw p0
.end method

.method static synthetic lambda$show$4([ZLjava/lang/Runnable;)V
    .locals 1

    .line 136
    const/4 v0, 0x0

    aget-boolean p0, p0, v0

    if-nez p0, :cond_0

    if-eqz p1, :cond_0

    .line 137
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "JMGO_POPUP_3827"

    const-string v0, "CANCEL_ACTION_FAILED"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 139
    :cond_0
    :goto_0
    return-void
.end method

.method public static show(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)Z
    .locals 16

    .line 66
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    const-string v3, "JMGO_POPUP_3827"

    const/4 v4, 0x0

    if-eqz v0, :cond_7

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v5

    if-nez v5, :cond_0

    move v1, v4

    goto/16 :goto_3

    .line 70
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    .line 71
    const/4 v6, 0x1

    new-array v7, v6, [Landroid/widget/PopupWindow;

    const/4 v8, 0x0

    aput-object v8, v7, v4

    .line 72
    new-array v8, v6, [Z

    aput-boolean v4, v8, v4

    .line 74
    :try_start_0
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 75
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 76
    const/16 v10, 0x15

    invoke-static {v5, v10}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v11

    const/16 v12, 0x10

    invoke-static {v5, v12}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-static {v5, v10}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-static {v5, v12}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v9, v11, v13, v14, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 77
    invoke-static {v5, v4}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->background(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 79
    const/4 v11, -0x1

    invoke-static {v5, v1, v10, v11}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    .line 80
    const-string v12, "sans-serif-medium"

    invoke-static {v12, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 81
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x30

    invoke-static {v5, v13}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-direct {v12, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    const/16 v10, 0xf

    const v12, -0x251b19

    move-object/from16 v14, p2

    invoke-static {v5, v14, v10, v12}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    .line 84
    const/16 v12, 0x8

    invoke-static {v5, v12}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v12

    const/16 v14, 0xe

    invoke-static {v5, v14}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-virtual {v10, v4, v12, v4, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 85
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    invoke-direct {v12, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 88
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 89
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x35

    invoke-static {v5, v14}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-direct {v12, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 90
    const/16 v14, 0xa

    invoke-static {v5, v14}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v14

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 92
    if-nez p5, :cond_1

    sget-object v14, Lcom/jmgo/setting/plus/Tr;->s141:Ljava/lang/String;

    goto :goto_0

    :cond_1
    move-object/from16 v14, p5

    .line 93
    :goto_0
    new-instance v13, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda0;

    invoke-direct {v13, v7}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda0;-><init>([Landroid/widget/PopupWindow;)V

    invoke-static {v5, v14, v13}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->action(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v13

    .line 96
    if-eqz v2, :cond_2

    .line 97
    new-instance v14, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda1;

    move-object/from16 v15, p4

    invoke-direct {v14, v15, v8, v5, v7}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;[ZLandroid/content/Context;[Landroid/widget/PopupWindow;)V

    invoke-static {v5, v2, v14}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->action(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 108
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v14, v4, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 109
    const/4 v6, 0x5

    invoke-static {v5, v6}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v14, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 110
    invoke-virtual {v10, v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, 0x0

    invoke-direct {v4, v13, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 112
    invoke-static {v5, v6}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 113
    invoke-virtual {v10, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 115
    goto :goto_1

    .line 116
    :cond_2
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 119
    :goto_1
    invoke-virtual {v9, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v5}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 122
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 123
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 124
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v11, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v9, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    const/16 v4, 0x230

    invoke-static {v5, v4}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v9, 0x30

    invoke-static {v5, v9}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v9

    sub-int/2addr v6, v9

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 127
    const/16 v6, 0x28a

    invoke-static {v5, v6}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v9

    iget v9, v9, Landroid/util/DisplayMetrics;->heightPixels:I

    const/16 v11, 0x38

    invoke-static {v5, v11}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v11

    sub-int/2addr v9, v11

    invoke-static {v6, v9}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 128
    if-lez v4, :cond_5

    if-gtz v6, :cond_3

    goto :goto_2

    .line 129
    :cond_3
    new-instance v9, Landroid/widget/PopupWindow;

    const/4 v11, 0x1

    invoke-direct {v9, v2, v4, v6, v11}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 130
    const/4 v2, 0x0

    aput-object v9, v7, v2

    .line 131
    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v9, v4}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 132
    const/4 v2, 0x1

    invoke-virtual {v9, v2}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 133
    const/16 v2, 0xe

    invoke-static {v5, v2}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup;->dp(Landroid/content/Context;I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v9, v2}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 134
    const/4 v2, 0x2

    invoke-virtual {v9, v2}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    .line 135
    new-instance v2, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda2;

    move-object/from16 v4, p6

    invoke-direct {v2, v8, v4}, Lcom/jmgo/setting/recovery/SettingsPlusVisualPopup$$ExternalSyntheticLambda2;-><init>([ZLjava/lang/Runnable;)V

    invoke-virtual {v9, v2}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 141
    const/16 v2, 0x11

    const/4 v4, 0x0

    invoke-virtual {v9, v0, v2, v4, v4}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 142
    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 143
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 144
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "POPUP_SHOWN title="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " token=true"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 145
    const/4 v0, 0x1

    return v0

    .line 128
    :cond_5
    :goto_2
    const/4 v1, 0x0

    return v1

    .line 146
    :catchall_0
    move-exception v0

    .line 147
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "POPUP_SHOW_FAILED title="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 148
    const/4 v1, 0x0

    aget-object v0, v7, v1

    if-eqz v0, :cond_6

    aget-object v0, v7, v1

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_6

    aget-object v0, v7, v1

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 149
    :cond_6
    return v1

    .line 66
    :cond_7
    move v1, v4

    .line 67
    :goto_3
    const-string v0, "NO_ATTACHED_WINDOW_TOKEN"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    return v1
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 37
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 38
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 39
    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 40
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 41
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 42
    return-object v0
.end method
