.class public final Lcom/jmgo/setting/recovery/QuickFeedback;
.super Ljava/lang/Object;
.source "QuickFeedback.java"


# static fields
.field private static final H:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "JmgoQuickFeedback"

.field private static fallback:Landroid/widget/Toast;

.field private static hide:Ljava/lang/Runnable;

.field private static indicator:Landroid/widget/TextView;

.field private static manager:Landroid/view/WindowManager;

.field private static volatile suppressNativeBrightnessUntil:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 17
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->H:Landroid/os/Handler;

    .line 22
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/jmgo/setting/recovery/QuickFeedback;->suppressNativeBrightnessUntil:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$show$1(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 53
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/QuickFeedback;->show(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$show$2()V
    .locals 4

    .line 94
    sget-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->indicator:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 95
    :try_start_0
    sget-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->manager:Landroid/view/WindowManager;

    sget-object v2, Lcom/jmgo/setting/recovery/QuickFeedback;->indicator:Landroid/widget/TextView;

    invoke-interface {v0, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v2, "JmgoQuickFeedback"

    const-string v3, "Overlay cleanup failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 96
    :goto_0
    sput-object v1, Lcom/jmgo/setting/recovery/QuickFeedback;->indicator:Landroid/widget/TextView;

    sput-object v1, Lcom/jmgo/setting/recovery/QuickFeedback;->manager:Landroid/view/WindowManager;

    .line 98
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->fallback:Landroid/widget/Toast;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->fallback:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    sput-object v1, Lcom/jmgo/setting/recovery/QuickFeedback;->fallback:Landroid/widget/Toast;

    .line 99
    :cond_1
    sput-object v1, Lcom/jmgo/setting/recovery/QuickFeedback;->hide:Ljava/lang/Runnable;

    .line 100
    return-void
.end method

.method static synthetic lambda$suppressNativeBrightnessTopOverlay$0()V
    .locals 3

    .line 27
    sget-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->indicator:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->manager:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    .line 28
    :try_start_0
    sget-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->manager:Landroid/view/WindowManager;

    sget-object v2, Lcom/jmgo/setting/recovery/QuickFeedback;->indicator:Landroid/widget/TextView;

    invoke-interface {v0, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 29
    :goto_0
    sput-object v1, Lcom/jmgo/setting/recovery/QuickFeedback;->indicator:Landroid/widget/TextView;

    sput-object v1, Lcom/jmgo/setting/recovery/QuickFeedback;->manager:Landroid/view/WindowManager;

    .line 31
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->fallback:Landroid/widget/Toast;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->fallback:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    sput-object v1, Lcom/jmgo/setting/recovery/QuickFeedback;->fallback:Landroid/widget/Toast;

    .line 32
    :cond_1
    sget-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->hide:Ljava/lang/Runnable;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->H:Landroid/os/Handler;

    sget-object v2, Lcom/jmgo/setting/recovery/QuickFeedback;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sput-object v1, Lcom/jmgo/setting/recovery/QuickFeedback;->hide:Ljava/lang/Runnable;

    .line 33
    :cond_2
    return-void
.end method

.method private static readDlp(I)I
    .locals 3

    .line 38
    :try_start_0
    const-string v0, "com.jmgo.setting.recovery.OemDlpBinderClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    .line 39
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    return p0

    .line 40
    :catch_0
    move-exception p0

    const/4 p0, -0x1

    return p0
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;)V
    .locals 11

    .line 52
    const-string v0, "JmgoQuickFeedback"

    if-eqz p0, :cond_7

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 53
    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_1

    sget-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->H:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/QuickFeedback$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/QuickFeedback$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 54
    :cond_1
    sget-object v1, Lcom/jmgo/setting/recovery/QuickFeedback;->hide:Ljava/lang/Runnable;

    if-eqz v1, :cond_2

    sget-object v1, Lcom/jmgo/setting/recovery/QuickFeedback;->H:Landroid/os/Handler;

    sget-object v2, Lcom/jmgo/setting/recovery/QuickFeedback;->hide:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 55
    :cond_2
    sget-object v1, Lcom/jmgo/setting/recovery/QuickFeedback;->indicator:Landroid/widget/TextView;

    const/4 v2, 0x0

    if-nez v1, :cond_3

    .line 57
    :try_start_0
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    sput-object v1, Lcom/jmgo/setting/recovery/QuickFeedback;->manager:Landroid/view/WindowManager;

    .line 58
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 59
    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 60
    const/high16 v3, 0x41a80000    # 21.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 61
    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 62
    const/16 v3, 0x14

    const/16 v4, 0x28

    invoke-virtual {v1, v4, v3, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 63
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 64
    const v4, -0x17d5dbcb

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 65
    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 66
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 67
    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    const/16 v9, 0x118

    const/4 v10, -0x3

    const/4 v6, -0x2

    const/4 v7, -0x2

    const/16 v8, 0x7f0

    move-object v5, v3

    invoke-direct/range {v5 .. v10}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 74
    const/16 v4, 0x31

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 75
    const/16 v4, 0x4e

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 76
    sget-object v4, Lcom/jmgo/setting/recovery/QuickFeedback;->manager:Landroid/view/WindowManager;

    invoke-interface {v4, v1, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    sput-object v1, Lcom/jmgo/setting/recovery/QuickFeedback;->indicator:Landroid/widget/TextView;

    .line 78
    const-string v1, "Persistent accessibility indicator attached"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 82
    goto :goto_0

    .line 79
    :catch_0
    move-exception v1

    .line 80
    const-string v3, "Accessibility overlay unavailable, fallback toast"

    invoke-static {v0, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 81
    sput-object v2, Lcom/jmgo/setting/recovery/QuickFeedback;->indicator:Landroid/widget/TextView;

    sput-object v2, Lcom/jmgo/setting/recovery/QuickFeedback;->manager:Landroid/view/WindowManager;

    .line 84
    :cond_3
    :goto_0
    sget-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->indicator:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 85
    sget-object p0, Lcom/jmgo/setting/recovery/QuickFeedback;->fallback:Landroid/widget/Toast;

    if-eqz p0, :cond_4

    sget-object p0, Lcom/jmgo/setting/recovery/QuickFeedback;->fallback:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->cancel()V

    sput-object v2, Lcom/jmgo/setting/recovery/QuickFeedback;->fallback:Landroid/widget/Toast;

    .line 86
    :cond_4
    sget-object p0, Lcom/jmgo/setting/recovery/QuickFeedback;->indicator:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 89
    :cond_5
    sget-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->fallback:Landroid/widget/Toast;

    if-eqz v0, :cond_6

    sget-object p0, Lcom/jmgo/setting/recovery/QuickFeedback;->fallback:Landroid/widget/Toast;

    invoke-virtual {p0, p1}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 90
    :cond_6
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    sput-object p0, Lcom/jmgo/setting/recovery/QuickFeedback;->fallback:Landroid/widget/Toast;

    .line 91
    :goto_1
    sget-object p0, Lcom/jmgo/setting/recovery/QuickFeedback;->fallback:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 93
    :goto_2
    new-instance p0, Lcom/jmgo/setting/recovery/QuickFeedback$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/QuickFeedback$$ExternalSyntheticLambda1;-><init>()V

    sput-object p0, Lcom/jmgo/setting/recovery/QuickFeedback;->hide:Ljava/lang/Runnable;

    .line 101
    sget-object p0, Lcom/jmgo/setting/recovery/QuickFeedback;->H:Landroid/os/Handler;

    sget-object p1, Lcom/jmgo/setting/recovery/QuickFeedback;->hide:Ljava/lang/Runnable;

    const-wide/16 v0, 0x5dc

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 102
    return-void

    .line 52
    :cond_7
    :goto_3
    return-void
.end method

.method public static showOpticalStatus(Landroid/content/Context;)V
    .locals 7

    .line 43
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/jmgo/setting/recovery/QuickFeedback;->suppressNativeBrightnessUntil:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    return-void

    .line 44
    :cond_0
    const/16 v0, 0x200

    invoke-static {v0}, Lcom/jmgo/setting/recovery/QuickFeedback;->readDlp(I)I

    move-result v0

    const/16 v1, 0x213

    invoke-static {v1}, Lcom/jmgo/setting/recovery/QuickFeedback;->readDlp(I)I

    move-result v1

    .line 45
    const/16 v2, 0xa

    const/16 v3, 0x64

    if-ne v0, v3, :cond_1

    goto :goto_0

    :cond_1
    if-ltz v0, :cond_2

    const/16 v4, 0x63

    if-gt v0, v4, :cond_2

    div-int/lit8 v0, v0, 0xb

    add-int/lit8 v0, v0, 0x1

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    goto :goto_0

    :cond_2
    const/4 v2, -0x1

    .line 46
    :goto_0
    if-lez v2, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s538:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/10"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s539:Ljava/lang/String;

    .line 47
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s540:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-lt v1, v3, :cond_4

    rem-int/lit8 v2, v1, 0x64

    if-nez v2, :cond_4

    .line 48
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    int-to-double v3, v1

    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "F/%.1f"

    invoke-static {v2, v3, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_4
    const-string v1, "\u2014"

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 49
    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/QuickFeedback;->show(Landroid/content/Context;Ljava/lang/String;)V

    .line 50
    return-void
.end method

.method public static suppressNativeBrightnessTopOverlay()V
    .locals 4

    .line 25
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0xed8

    add-long/2addr v0, v2

    sput-wide v0, Lcom/jmgo/setting/recovery/QuickFeedback;->suppressNativeBrightnessUntil:J

    .line 26
    sget-object v0, Lcom/jmgo/setting/recovery/QuickFeedback;->H:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/QuickFeedback$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/jmgo/setting/recovery/QuickFeedback$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 34
    return-void
.end method
