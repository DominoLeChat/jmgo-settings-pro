.class public final Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;
.super Ljava/lang/Object;
.source "JmgoTempAlertOverlay.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "JmgoM4Warning"

.field private static banner:Landroid/widget/TextView;

.field private static dismiss:Ljava/lang/Runnable;

.field private static lastCategory:Ljava/lang/String;

.field private static lastShown:J

.field private static wm:Landroid/view/WindowManager;


# direct methods
.method public static synthetic $r8$lambda$76y-DQVehiSDfvRTmSSq1FcRqds()V
    .locals 0

    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->remove()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 16
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->MAIN:Landroid/os/Handler;

    .line 21
    const-string v0, ""

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->lastCategory:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static enabled(Landroid/content/Context;Z)V
    .locals 2

    .line 27
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_diag_m4"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "movie_warning_overlay"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 28
    if-nez p1, :cond_0

    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->hide()V

    .line 29
    :cond_0
    return-void
.end method

.method public static enabled(Landroid/content/Context;)Z
    .locals 2

    .line 24
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_diag_m4"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "movie_warning_overlay"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static hide()V
    .locals 2

    .line 72
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 73
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->remove()V

    .line 74
    return-void
.end method

.method static synthetic lambda$show$0(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static remove()V
    .locals 4

    .line 76
    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->dismiss:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->dismiss:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 77
    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->dismiss:Ljava/lang/Runnable;

    .line 78
    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->banner:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->wm:Landroid/view/WindowManager;

    if-eqz v1, :cond_1

    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->wm:Landroid/view/WindowManager;

    sget-object v2, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->banner:Landroid/widget/TextView;

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    const-string v2, "JmgoM4Warning"

    const-string v3, "Overlay removal"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 79
    :cond_1
    :goto_0
    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->banner:Landroid/widget/TextView;

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->wm:Landroid/view/WindowManager;

    .line 80
    return-void
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    invoke-static {}, Lcom/jmgo/setting/plus/Plus;->isStockLayout()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 31
    :cond_0
    if-eqz p0, :cond_5

    invoke-static {p0}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_1

    .line 32
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 33
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "JmgoM4Warning"

    if-nez v0, :cond_2

    .line 34
    const-string p0, "Overlay permission missing; warning saved in journal only"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    return-void

    .line 37
    :cond_2
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v0, v2, :cond_3

    .line 38
    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 40
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 41
    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->lastCategory:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-wide v4, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->lastShown:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x7530

    cmp-long v0, v4, v6

    if-gez v0, :cond_4

    return-void

    .line 42
    :cond_4
    sput-object p1, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->lastCategory:Ljava/lang/String;

    sput-wide v2, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->lastShown:J

    .line 44
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->remove()V

    .line 45
    const-string p1, "window"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    sput-object p1, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->wm:Landroid/view/WindowManager;

    .line 46
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s196:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->eventText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    const/high16 p2, 0x41700000    # 15.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 49
    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 50
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x3f000000    # 0.5f

    add-float/2addr p0, p2

    float-to-int p0, p0

    .line 51
    mul-int/lit8 p2, p0, 0x18

    mul-int/lit8 v0, p0, 0xc

    invoke-virtual {p1, p2, v0, p2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 52
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 53
    const v2, -0x1389d4cb

    invoke-virtual {p2, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 54
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 55
    new-instance p2, Landroid/view/WindowManager$LayoutParams;

    const/16 v6, 0x138

    const/4 v7, -0x3

    const/4 v3, -0x2

    const/4 v4, -0x2

    const/16 v5, 0x7f6

    move-object v2, p2

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 63
    const/16 v0, 0x31

    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 64
    mul-int/lit8 p0, p0, 0x2a

    iput p0, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 65
    sget-object p0, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->wm:Landroid/view/WindowManager;

    invoke-interface {p0, p1, p2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    sput-object p1, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->banner:Landroid/widget/TextView;

    .line 67
    new-instance p0, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay$$ExternalSyntheticLambda2;

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay$$ExternalSyntheticLambda2;-><init>()V

    sput-object p0, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->dismiss:Ljava/lang/Runnable;

    .line 68
    sget-object p0, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->dismiss:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1b58

    invoke-virtual {p0, p1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "Warning overlay failed, journal remains active"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->remove()V

    .line 70
    :goto_0
    return-void

    .line 31
    :cond_5
    :goto_1
    return-void
.end method
