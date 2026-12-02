.class public final Lcom/jmgo/setting/recovery/FirstRunNativeOverlay;
.super Ljava/lang/Object;
.source "FirstRunNativeOverlay.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final MARK:Ljava/lang/String; = "jmgo_auto_setup_v3825"

.field private static final PREF:Ljava/lang/String; = "jmgo_settingsplus_3825_setup_notice"

.field private static final TAG:Ljava/lang/String; = "JMGO_FIRST_NATIVE_3825"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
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

.method static synthetic lambda$onDialogStarted$0(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V
    .locals 1

    .line 85
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne v0, p1, :cond_0

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 86
    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    .line 87
    return-void
.end method

.method static synthetic lambda$onDialogStarted$1(Landroid/widget/FrameLayout;Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/FrameLayout;)V
    .locals 3

    .line 79
    const-string v0, "JMGO_FIRST_NATIVE_3825"

    :try_start_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 80
    :cond_0
    invoke-static {p1}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->ready(Landroid/content/Context;)Z

    move-result v1

    .line 81
    if-eqz v1, :cond_1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s179:Ljava/lang/String;

    goto :goto_0

    .line 82
    :cond_1
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s180:Ljava/lang/String;

    .line 81
    :goto_0
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AUTO_DIALOG_RESULT coreReady="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    sget-object p1, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay;->MAIN:Landroid/os/Handler;

    new-instance p2, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, p3}, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda1;-><init>(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V

    .line 87
    if-eqz v1, :cond_2

    const-wide/16 v1, 0x1f4

    goto :goto_1

    :cond_2
    const-wide/16 v1, 0xbb8

    .line 84
    :goto_1
    invoke-virtual {p1, p2, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    goto :goto_2

    :catchall_0
    move-exception p0

    const-string p1, "AUTO_RESULT_VIEW"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 89
    :goto_2
    return-void
.end method

.method public static onDialogStarted(Landroid/app/Dialog;)V
    .locals 10

    .line 30
    const-string v0, "jmgo_auto_setup_v3825"

    const-string v1, ""

    const-string v2, "JMGO_FIRST_NATIVE_3825"

    if-nez p0, :cond_0

    return-void

    .line 32
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 33
    invoke-static {v3}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->ensure(Landroid/content/Context;)V

    .line 34
    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "jmgo_settingsplus_3825_setup_notice"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 35
    invoke-static {v3}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->ready(Landroid/content/Context;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v7, "last_core_miss"

    if-eqz v5, :cond_2

    .line 36
    :try_start_1
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v7}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 37
    invoke-static {v3}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->notificationEnabled(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 38
    const-string p0, "CORE_READY_OPTIONAL_LISTENER_MISSING laser_idle_unavailable"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    :cond_1
    return-void

    .line 43
    :cond_2
    invoke-static {v3}, Lcom/jmgo/setting/recovery/PortabilityAutoSetup;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    const-string v8, " listener=true"

    .line 44
    invoke-virtual {v5, v8, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-string v8, " listener=false"

    invoke-virtual {v5, v8, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 45
    invoke-interface {v4, v7, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    return-void

    .line 46
    :cond_3
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v7, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 48
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 49
    if-nez p0, :cond_4

    return-void

    .line 50
    :cond_4
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 51
    instance-of v1, p0, Landroid/widget/FrameLayout;

    if-nez v1, :cond_5

    return-void

    .line 52
    :cond_5
    check-cast p0, Landroid/widget/FrameLayout;

    .line 53
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_6

    return-void

    .line 54
    :cond_6
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 55
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 56
    const/16 v5, 0x12

    invoke-static {v3, v5}, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v8, 0xc

    invoke-static {v3, v8}, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {v3, v5}, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v3, v8}, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v1, v7, v9, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 57
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 58
    const v7, -0xdbd2cc

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v7, 0xe

    invoke-static {v3, v7}, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay;->dp(Landroid/content/Context;I)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 59
    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay;->dp(Landroid/content/Context;I)I

    move-result v4

    const v7, -0x9d7e73

    invoke-virtual {v5, v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 60
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 61
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 62
    const-string v5, "JMGO Settings+"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 63
    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41880000    # 17.0f

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 64
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 65
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 66
    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s181:Ljava/lang/String;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 67
    const v7, -0x26120f

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 68
    const/4 v7, 0x5

    invoke-static {v3, v7}, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v4, v6, v7, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 69
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 70
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 71
    invoke-virtual {v6, v0}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 72
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v0, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 74
    const/16 v1, 0x186

    invoke-static {v3, v1}, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v8, 0x20

    invoke-static {v3, v8}, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay;->dp(Landroid/content/Context;I)I

    move-result v8

    sub-int/2addr v5, v8

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v5, 0x11

    invoke-direct {v0, v1, v7, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 76
    invoke-virtual {p0, v6, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    sget-object v0, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda0;

    invoke-direct {v1, v6, v3, v4, p0}, Lcom/jmgo/setting/recovery/FirstRunNativeOverlay$$ExternalSyntheticLambda0;-><init>(Landroid/widget/FrameLayout;Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/FrameLayout;)V

    const-wide/16 v3, 0x7d0

    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 90
    const-string p0, "CORE_SETUP_ONCE_SHOWN"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 91
    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v0, "AUTO_SETUP_DIALOG_FAILED"

    invoke-static {v2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 92
    :goto_0
    return-void
.end method
