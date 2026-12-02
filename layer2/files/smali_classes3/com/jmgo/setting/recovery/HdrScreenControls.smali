.class public final Lcom/jmgo/setting/recovery/HdrScreenControls;
.super Ljava/lang/Object;
.source "HdrScreenControls.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;,
        Lcom/jmgo/setting/recovery/HdrScreenControls$BinderBackend;
    }
.end annotation


# static fields
.field private static final IO:Ljava/util/concurrent/ExecutorService;

.field private static final TAG:Ljava/lang/String; = "JMGO_HDR_SCREEN_3826"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/HdrScreenControls;->IO:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 18
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/HdrScreenControls;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Ljava/util/concurrent/ExecutorService;
    .locals 1

    .line 18
    sget-object v0, Lcom/jmgo/setting/recovery/HdrScreenControls;->IO:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method static synthetic access$200()Z
    .locals 1

    .line 18
    invoke-static {}, Lcom/jmgo/setting/recovery/HdrScreenControls;->supported()Z

    move-result v0

    return v0
.end method

.method public static attach(Landroid/view/View;)V
    .locals 6

    .line 53
    const-string v0, "JMGO_HDR_SCREEN_3826"

    invoke-static {}, Lcom/jmgo/setting/recovery/HdrScreenControls;->supported()Z

    move-result v1

    if-eqz v1, :cond_6

    instance-of v1, p0, Landroid/view/ViewGroup;

    if-nez v1, :cond_0

    goto :goto_2

    .line 55
    :cond_0
    :try_start_0
    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    .line 56
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_5

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    if-ge v2, v3, :cond_1

    goto :goto_0

    .line 57
    :cond_1
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 58
    instance-of v4, v1, Landroid/widget/LinearLayout;

    if-nez v4, :cond_2

    return-void

    .line 59
    :cond_2
    check-cast v1, Landroid/widget/LinearLayout;

    .line 60
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v4

    if-eq v4, v3, :cond_3

    return-void

    .line 61
    :cond_3
    new-instance v4, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v4, p0}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;-><init>(Landroid/content/Context;)V

    .line 62
    invoke-virtual {v4, v0}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->setTag(Ljava/lang/Object;)V

    .line 63
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p0

    sub-int/2addr p0, v3

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, p0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 65
    new-instance p0, Lcom/jmgo/setting/recovery/HdrScreenControls$1;

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/HdrScreenControls$1;-><init>(Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;)V

    invoke-virtual {v4, p0}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 69
    invoke-virtual {v4}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {v4}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->refresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 70
    :cond_4
    goto :goto_1

    .line 56
    :cond_5
    :goto_0
    return-void

    .line 70
    :catchall_0
    move-exception p0

    const-string v1, "HDR screen controls not attached"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 71
    :goto_1
    return-void

    .line 53
    :cond_6
    :goto_2
    return-void
.end method

.method public static dynamicLabel(Z)Z
    .locals 0

    .line 30
    if-nez p0, :cond_1

    invoke-static {}, Lcom/jmgo/setting/recovery/HdrScreenControls;->supported()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static modeChanged(Landroid/view/View;)V
    .locals 4

    .line 74
    const-string v0, "JMGO_HDR_SCREEN_3826"

    invoke-static {}, Lcom/jmgo/setting/recovery/HdrScreenControls;->supported()Z

    move-result v1

    if-eqz v1, :cond_4

    if-nez p0, :cond_0

    goto :goto_3

    .line 76
    :cond_0
    nop

    .line 77
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x6

    if-ge v1, v2, :cond_3

    if-eqz p0, :cond_3

    .line 78
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 79
    instance-of v3, v2, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;

    if-eqz v3, :cond_1

    check-cast v2, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;

    invoke-virtual {v2}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->refresh()V

    return-void

    .line 80
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 81
    instance-of v2, p0, Landroid/view/View;

    if-eqz v2, :cond_2

    check-cast p0, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    .line 77
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 83
    :catchall_0
    move-exception p0

    const-string v1, "HDR mode refresh"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2

    :cond_3
    nop

    .line 84
    :goto_2
    return-void

    .line 74
    :cond_4
    :goto_3
    return-void
.end method

.method public static regionalTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 33
    invoke-static {}, Lcom/jmgo/setting/recovery/HdrScreenControls;->supported()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s188:Ljava/lang/String;

    const-string v0, "Hide legacy dialog (not StrongLock)"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/HdrScreenControls;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 34
    :cond_0
    nop

    .line 33
    :goto_0
    return-object p0
.end method

.method private static russian()Z
    .locals 2

    .line 26
    invoke-static {}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->locale()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ru"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static supported()Z
    .locals 2

    .line 23
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    sget-object v1, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/HdrScreenParams;->supported(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 28
    invoke-static {}, Lcom/jmgo/setting/recovery/HdrScreenControls;->russian()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, p1

    :goto_0
    return-object p0
.end method
