.class public final Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;
.super Ljava/lang/Object;
.source "SmartBrightnessOverlay3796.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "JMGO_SMART_OSD_3796"

.field private static epoch:I

.field private static hide:Ljava/lang/Runnable;

.field private static label:Landroid/widget/TextView;

.field private static manager:Landroid/view/WindowManager;

.field private static oemToastUntil:J

.field private static panel:Landroid/view/View;

.field private static progress:Landroid/widget/ProgressBar;


# direct methods
.method public static synthetic $r8$lambda$8S4PI6x3PoeuKanbnml8U8gV4WQ()V
    .locals 0

    invoke-static {}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->remove()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static display(Landroid/content/Context;IIIIZ)V
    .locals 16

    .line 100
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    sget v3, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->epoch:I

    move/from16 v4, p4

    if-eq v4, v3, :cond_0

    return-void

    .line 101
    :cond_0
    sget-object v3, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->panel:Landroid/view/View;

    const-string v4, "JMGO_SMART_OSD_3796"

    if-nez v3, :cond_1

    .line 103
    :try_start_0
    const-string v3, "window"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/WindowManager;

    sput-object v3, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->manager:Landroid/view/WindowManager;

    .line 104
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 105
    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 106
    const/16 v6, 0xe

    invoke-static {v0, v6}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->dp(Landroid/content/Context;I)I

    move-result v7

    const/4 v8, 0x7

    invoke-static {v0, v8}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {v0, v6}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->dp(Landroid/content/Context;I)I

    move-result v6

    const/16 v9, 0xf

    invoke-static {v0, v9}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v3, v7, v8, v6, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 107
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayPanel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 109
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 110
    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 111
    const v7, -0x181617

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 112
    const-string v7, "sans-serif-medium"

    const/4 v8, 0x0

    invoke-static {v7, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 113
    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 114
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 115
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x1a

    invoke-static {v0, v7}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->dp(Landroid/content/Context;I)I

    move-result v7

    const/4 v9, -0x1

    invoke-direct {v5, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    new-instance v5, Landroid/widget/ProgressBar;

    const/4 v7, 0x0

    const v10, 0x1010078

    invoke-direct {v5, v0, v7, v10}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 119
    const/16 v7, 0x16

    invoke-virtual {v5, v7}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 120
    invoke-virtual {v5, v8}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 121
    const v7, -0x7b2557

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 122
    nop

    .line 123
    const v7, -0xbfb6b3

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    .line 122
    invoke-virtual {v5, v7}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 124
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, 0x5

    invoke-static {v0, v8}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 125
    const/4 v8, 0x4

    invoke-static {v0, v8}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->dp(Landroid/content/Context;I)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 126
    invoke-virtual {v3, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 132
    const/16 v8, 0x1c2

    invoke-static {v0, v8}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->dp(Landroid/content/Context;I)I

    move-result v8

    const/16 v9, 0x14

    invoke-static {v0, v9}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->dp(Landroid/content/Context;I)I

    move-result v10

    sub-int/2addr v7, v10

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 133
    new-instance v7, Landroid/view/WindowManager$LayoutParams;

    const/16 v14, 0x138

    const/4 v15, -0x3

    const/4 v12, -0x2

    const/16 v13, 0x7f0

    move-object v10, v7

    invoke-direct/range {v10 .. v15}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 141
    const/16 v8, 0x51

    iput v8, v7, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 142
    invoke-static {v0, v9}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->dp(Landroid/content/Context;I)I

    move-result v0

    iput v0, v7, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 143
    sget-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->manager:Landroid/view/WindowManager;

    invoke-interface {v0, v3, v7}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    sput-object v3, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->panel:Landroid/view/View;

    sput-object v6, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->label:Landroid/widget/TextView;

    sput-object v5, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->progress:Landroid/widget/ProgressBar;

    .line 145
    const-string v0, "ATTACHED_BOTTOM_SINGLE_PANEL"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 150
    goto :goto_0

    .line 146
    :catchall_0
    move-exception v0

    .line 147
    const-string v1, "ATTACH_FAILED"

    invoke-static {v4, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 148
    invoke-static {}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->remove()V

    .line 149
    return-void

    .line 152
    :cond_1
    :goto_0
    sget-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 153
    if-eqz v0, :cond_2

    .line 156
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v3, 0xff

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 157
    sget-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 159
    :cond_2
    sget-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->label:Landroid/widget/TextView;

    invoke-static/range {p1 .. p2}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->status(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    sget-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 161
    sget-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->hide:Ljava/lang/Runnable;

    if-eqz v0, :cond_3

    sget-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->MAIN:Landroid/os/Handler;

    sget-object v3, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 162
    :cond_3
    new-instance v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->hide:Ljava/lang/Runnable;

    .line 163
    if-eqz p5, :cond_4

    .line 164
    sget-wide v5, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->oemToastUntil:J

    .line 165
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    const-wide/16 v9, 0xb54

    add-long/2addr v7, v9

    .line 164
    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    sput-wide v5, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->oemToastUntil:J

    .line 166
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "VENDOR_TOAST_VISUAL_SHIELD iris="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    :cond_4
    sget-wide v5, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->oemToastUntil:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    sub-long/2addr v5, v7

    .line 169
    const-wide/16 v7, 0x6a4

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    .line 170
    sget-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->MAIN:Landroid/os/Handler;

    sget-object v3, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v3, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "POSITION "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/22 LIGHT "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v2, p1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " IRIS "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " osd_ms="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 39
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method public static hide()V
    .locals 2

    .line 59
    sget v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->epoch:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->epoch:I

    .line 60
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->remove()V

    goto :goto_0

    .line 61
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 62
    :goto_0
    return-void
.end method

.method static synthetic lambda$display$1()V
    .locals 2

    .line 162
    invoke-static {}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->remove()V

    const-string v0, "JMGO_SMART_OSD_3796"

    const-string v1, "HIDDEN"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic lambda$show$0(Landroid/content/Context;IIIIZ)V
    .locals 0

    .line 95
    invoke-static/range {p0 .. p5}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->display(Landroid/content/Context;IIIIZ)V

    return-void
.end method

.method private static opacity(Landroid/content/Context;)I
    .locals 4

    .line 43
    const/16 v0, 0x64

    :try_start_0
    const-string v1, "com.jmgo.setting.recovery.PanelTransparency"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "read"

    const-class v3, Landroid/content/Context;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    .line 44
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 45
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v1, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 46
    :catchall_0
    move-exception p0

    return v0
.end method

.method public static position(II)I
    .locals 1

    .line 67
    const/4 v0, -0x7

    if-lt p0, v0, :cond_0

    if-gtz p0, :cond_0

    add-int/lit8 p0, p0, 0x7

    return p0

    .line 68
    :cond_0
    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/SmartRoute;->indexOf(II)I

    move-result p0

    .line 69
    if-gez p0, :cond_1

    const/4 p0, -0x1

    goto :goto_0

    :cond_1
    add-int/lit8 p0, p0, 0x8

    :goto_0
    return p0
.end method

.method private static remove()V
    .locals 4

    .line 49
    sget-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->hide:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 50
    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->hide:Ljava/lang/Runnable;

    .line 51
    sget-object v1, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->panel:Landroid/view/View;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->manager:Landroid/view/WindowManager;

    if-eqz v1, :cond_1

    .line 52
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->manager:Landroid/view/WindowManager;

    sget-object v2, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->panel:Landroid/view/View;

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    goto :goto_0

    :catchall_0
    move-exception v1

    const-string v2, "JMGO_SMART_OSD_3796"

    const-string v3, "REMOVE_FAILED"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 55
    :cond_1
    :goto_0
    sput-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->panel:Landroid/view/View;

    sput-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->progress:Landroid/widget/ProgressBar;

    sput-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->label:Landroid/widget/TextView;

    sput-object v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->manager:Landroid/view/WindowManager;

    .line 56
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->oemToastUntil:J

    .line 57
    return-void
.end method

.method public static show(Landroid/content/Context;II)V
    .locals 1

    .line 75
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->show(Landroid/content/Context;IIZ)V

    .line 76
    return-void
.end method

.method public static show(Landroid/content/Context;IIZ)V
    .locals 9

    .line 87
    if-nez p0, :cond_0

    return-void

    .line 88
    :cond_0
    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->position(II)I

    move-result v4

    .line 89
    if-gez v4, :cond_1

    .line 90
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "UNKNOWN_ROUTE iris="

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " brightness="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_SMART_OSD_3796"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    return-void

    .line 93
    :cond_1
    sget v0, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->epoch:I

    add-int/lit8 v5, v0, 0x1

    sput v5, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->epoch:I

    .line 94
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_2

    .line 95
    sget-object v7, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->MAIN:Landroid/os/Handler;

    new-instance v8, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda0;

    move-object v0, v8

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;IIIIZ)V

    invoke-virtual {v7, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 96
    :cond_2
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, v4

    move v4, v5

    move v5, p3

    invoke-static/range {v0 .. v5}, Lcom/jmgo/setting/recovery/SmartBrightnessOverlay3796;->display(Landroid/content/Context;IIIIZ)V

    .line 97
    :goto_0
    return-void
.end method

.method public static status(II)Ljava/lang/String;
    .locals 2

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s667:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s668:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
