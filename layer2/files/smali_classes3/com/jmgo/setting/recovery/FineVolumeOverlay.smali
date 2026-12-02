.class public final Lcom/jmgo/setting/recovery/FineVolumeOverlay;
.super Ljava/lang/Object;
.source "FineVolumeOverlay.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "JMGO_FINE_VOLUME_OSD"

.field private static bar:Landroid/widget/ProgressBar;

.field private static epoch:I

.field private static hideRunnable:Ljava/lang/Runnable;

.field private static manager:Landroid/view/WindowManager;

.field private static number:Landroid/widget/TextView;

.field private static panel:Landroid/view/View;


# direct methods
.method public static synthetic $r8$lambda$kVmRgw8_tNlrdBf3aHMgZEQk-wQ()V
    .locals 0

    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->remove()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 22
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->MAIN:Landroid/os/Handler;

    .line 28
    const/4 v0, 0x0

    sput v0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->epoch:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static background(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 36
    invoke-static {p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayPanel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method private static display(Landroid/content/Context;II)V
    .locals 11

    .line 80
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->epoch:I

    if-eq p2, v0, :cond_0

    return-void

    .line 81
    :cond_0
    sget-object p2, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->panel:Landroid/view/View;

    const-string v0, "JMGO_FINE_VOLUME_OSD"

    if-nez p2, :cond_1

    .line 83
    :try_start_0
    const-string p2, "window"

    invoke-virtual {p0, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/WindowManager;

    sput-object p2, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->manager:Landroid/view/WindowManager;

    .line 84
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 85
    const/4 v1, 0x1

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 86
    const/16 v2, 0xb

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v4, 0x5

    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v5, 0x8

    invoke-static {p0, v5}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {p2, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 87
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->background(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 90
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 91
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 92
    const v3, -0x181617

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 93
    const-string v3, "sans-serif-medium"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 94
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 95
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 96
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x18

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v5, -0x1

    invoke-direct {v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    new-instance v1, Landroid/widget/ProgressBar;

    const/4 v3, 0x0

    const v6, 0x1010078

    invoke-direct {v1, p0, v3, v6}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 98
    const/16 v3, 0x64

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 99
    invoke-virtual {v1, v4}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 100
    const v3, -0x7b2557

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 101
    const v3, -0xbfb6b3

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 102
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x4

    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 103
    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 104
    invoke-virtual {p2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 108
    const/16 v4, 0x118

    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0x14

    invoke-static {p0, v5}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->dp(Landroid/content/Context;I)I

    move-result v5

    sub-int/2addr v3, v5

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 109
    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    const/16 v9, 0x138

    const/4 v10, -0x3

    const/4 v7, -0x2

    const/16 v8, 0x7f0

    move-object v5, v3

    invoke-direct/range {v5 .. v10}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 117
    const/16 v4, 0x51

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 118
    const/16 v4, 0x10

    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 119
    sget-object v4, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->manager:Landroid/view/WindowManager;

    invoke-interface {v4, p2, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    sput-object p2, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->panel:Landroid/view/View;

    sput-object v1, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->bar:Landroid/widget/ProgressBar;

    sput-object v2, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->number:Landroid/widget/TextView;

    .line 121
    const-string p2, "OSD_ATTACHED window=accessibility"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 126
    goto :goto_0

    .line 122
    :catchall_0
    move-exception p0

    .line 123
    const-string p1, "OSD_ATTACH_FAILED"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 124
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->remove()V

    .line 125
    return-void

    .line 128
    :cond_1
    :goto_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->syncMainMenuOpacity(Landroid/content/Context;)V

    .line 129
    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->bar:Landroid/widget/ProgressBar;

    invoke-virtual {p0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 130
    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->number:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s151:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->hideRunnable:Ljava/lang/Runnable;

    if-eqz p0, :cond_2

    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->MAIN:Landroid/os/Handler;

    sget-object p2, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->hideRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 132
    :cond_2
    new-instance p0, Lcom/jmgo/setting/recovery/FineVolumeOverlay$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/FineVolumeOverlay$$ExternalSyntheticLambda1;-><init>()V

    sput-object p0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->hideRunnable:Ljava/lang/Runnable;

    .line 133
    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->MAIN:Landroid/os/Handler;

    sget-object p2, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->hideRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x6a4

    invoke-virtual {p0, p2, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 134
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "OSD_LEVEL level="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 32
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

    .line 67
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->epoch:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->epoch:I

    .line 68
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->remove()V

    return-void

    .line 69
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/FineVolumeOverlay$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/jmgo/setting/recovery/FineVolumeOverlay$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 70
    return-void
.end method

.method static synthetic lambda$display$1()V
    .locals 2

    .line 132
    invoke-static {}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->remove()V

    const-string v0, "JMGO_FINE_VOLUME_OSD"

    const-string v1, "OSD_HIDDEN"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic lambda$show$0(Landroid/content/Context;II)V
    .locals 0

    .line 76
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->display(Landroid/content/Context;II)V

    return-void
.end method

.method private static mainMenuOpacity(Landroid/content/Context;)I
    .locals 4

    .line 40
    const/16 v0, 0x64

    :try_start_0
    const-string v1, "com.jmgo.setting.recovery.PanelTransparency"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "read"

    const-class v3, Landroid/content/Context;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    .line 41
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 42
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

    .line 43
    :catchall_0
    move-exception p0

    .line 44
    const-string v1, "JMGO_FINE_VOLUME_OSD"

    const-string v2, "TRANSPARENCY_FALLBACK_FULL"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 45
    return v0
.end method

.method private static remove()V
    .locals 4

    .line 58
    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->hideRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->hideRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 59
    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->hideRunnable:Ljava/lang/Runnable;

    .line 60
    sget-object v1, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->manager:Landroid/view/WindowManager;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->panel:Landroid/view/View;

    if-eqz v1, :cond_1

    .line 61
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->manager:Landroid/view/WindowManager;

    sget-object v2, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->panel:Landroid/view/View;

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 62
    goto :goto_0

    :catchall_0
    move-exception v1

    const-string v2, "JMGO_FINE_VOLUME_OSD"

    const-string v3, "OSD_REMOVE_FAILED"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 64
    :cond_1
    :goto_0
    sput-object v0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->panel:Landroid/view/View;

    sput-object v0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->bar:Landroid/widget/ProgressBar;

    sput-object v0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->number:Landroid/widget/TextView;

    sput-object v0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->manager:Landroid/view/WindowManager;

    .line 65
    return-void
.end method

.method public static show(Landroid/content/Context;I)V
    .locals 3

    .line 72
    if-nez p0, :cond_0

    return-void

    .line 73
    :cond_0
    const/16 v0, 0x64

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 74
    sget v0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->epoch:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->epoch:I

    .line 75
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_1

    .line 76
    sget-object v1, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/recovery/FineVolumeOverlay$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, v0}, Lcom/jmgo/setting/recovery/FineVolumeOverlay$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;II)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 77
    :cond_1
    invoke-static {p0, p1, v0}, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->display(Landroid/content/Context;II)V

    .line 78
    :goto_0
    return-void
.end method

.method private static syncMainMenuOpacity(Landroid/content/Context;)V
    .locals 1

    .line 49
    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->panel:Landroid/view/View;

    if-nez p0, :cond_0

    return-void

    .line 50
    :cond_0
    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->panel:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 51
    if-nez p0, :cond_1

    return-void

    .line 54
    :cond_1
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    const/16 v0, 0xff

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 55
    sget-object p0, Lcom/jmgo/setting/recovery/FineVolumeOverlay;->panel:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 56
    return-void
.end method
