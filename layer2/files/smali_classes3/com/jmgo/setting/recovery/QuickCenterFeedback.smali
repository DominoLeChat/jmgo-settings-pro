.class public final Lcom/jmgo/setting/recovery/QuickCenterFeedback;
.super Ljava/lang/Object;
.source "QuickCenterFeedback.java"


# static fields
.field private static final H:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "JMGO_QUICK_CENTER"

.field private static hide:Ljava/lang/Runnable;

.field private static label:Landroid/widget/TextView;

.field private static wm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 17
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->H:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$show$0(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->show(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$show$1()V
    .locals 3

    .line 55
    sget-object v0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->label:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    :try_start_0
    sget-object v0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->label:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "JMGO_QUICK_CENTER"

    const-string v2, "CENTER_HIDE_FAILED"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 57
    :cond_0
    :goto_0
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->wm:Landroid/view/WindowManager;

    sput-object v0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->label:Landroid/widget/TextView;

    sput-object v0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->hide:Ljava/lang/Runnable;

    .line 58
    return-void
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;)V
    .locals 11

    .line 23
    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 24
    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_1

    sget-object v0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->H:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/QuickCenterFeedback$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/QuickCenterFeedback$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 25
    :cond_1
    sget-object v0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->hide:Ljava/lang/Runnable;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->H:Landroid/os/Handler;

    sget-object v2, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sput-object v1, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->hide:Ljava/lang/Runnable;

    .line 26
    :cond_2
    sget-object v0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->label:Landroid/widget/TextView;

    if-nez v0, :cond_3

    .line 27
    :try_start_0
    const-string v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    sput-object v0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->wm:Landroid/view/WindowManager;

    .line 28
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 29
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 30
    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 31
    const/high16 v3, 0x41980000    # 19.0f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 32
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v4, v3

    float-to-int v3, v4

    .line 33
    mul-int/lit8 v4, v3, 0x2

    invoke-virtual {v0, v4, v3, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 34
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 35
    const v4, -0x12d6d2cd

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 36
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41600000    # 14.0f

    mul-float/2addr v4, v5

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 37
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 38
    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    const/16 v9, 0x118

    const/4 v10, -0x3

    const/4 v6, -0x2

    const/4 v7, -0x2

    const/16 v8, 0x7f0

    move-object v5, v3

    invoke-direct/range {v5 .. v10}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 45
    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 46
    sget-object v2, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->wm:Landroid/view/WindowManager;

    invoke-interface {v2, v0, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 47
    sput-object v0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->label:Landroid/widget/TextView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    goto :goto_0

    .line 48
    :catchall_0
    move-exception v0

    .line 49
    const-string v2, "JMGO_QUICK_CENTER"

    const-string v3, "CENTER_OVERLAY_NOT_AVAILABLE"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 50
    sput-object v1, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->label:Landroid/widget/TextView;

    sput-object v1, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->wm:Landroid/view/WindowManager;

    .line 52
    :cond_3
    :goto_0
    sget-object v0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->label:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    sget-object p0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->label:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 53
    :cond_4
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 54
    :goto_1
    new-instance p0, Lcom/jmgo/setting/recovery/QuickCenterFeedback$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/QuickCenterFeedback$$ExternalSyntheticLambda1;-><init>()V

    sput-object p0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->hide:Ljava/lang/Runnable;

    .line 59
    sget-object p0, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->H:Landroid/os/Handler;

    sget-object p1, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->hide:Ljava/lang/Runnable;

    const-wide/16 v0, 0x4e2

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 60
    return-void

    .line 23
    :cond_5
    :goto_2
    return-void
.end method
