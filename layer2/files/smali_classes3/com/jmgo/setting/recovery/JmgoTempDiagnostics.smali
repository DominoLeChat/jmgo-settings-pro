.class public final Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;
.super Ljava/lang/Object;
.source "JmgoTempDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;
    }
.end annotation


# static fields
.field private static final FG:I = -0x11160e

.field private static final GREEN:I = -0x9f2a71

.field private static final MUTED:I = -0x54594a

.field private static final RED:I = -0x8884

.field private static final TAG:Ljava/lang/String; = "JmgoTempM4"

.field private static final running:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;",
            ">;"
        }
    .end annotation
.end field

.field private static visiblePane:Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->running:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized attach(Landroid/view/ViewGroup;Landroid/content/Context;)V
    .locals 5

    const-class v0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;

    monitor-enter v0

    .line 66
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->running:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->stop()V

    .line 67
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p1, v1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {p1, v3}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p1, v1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p1, v3}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p0, v2, v4, v1, v3}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 68
    new-instance v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;-><init>(Landroid/view/View;Landroid/content/Context;)V

    sget-object v2, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->running:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sput-object v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->visiblePane:Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;

    .line 69
    iget-object v2, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->root:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    new-instance v2, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$1;

    invoke-direct {v2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$1;-><init>()V

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 74
    invoke-static {p1}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->ensure(Landroid/content/Context;)V

    .line 75
    invoke-virtual {v1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    monitor-exit v0

    return-void

    .line 65
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static dp(Landroid/content/Context;F)I
    .locals 0

    .line 58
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

.method private static hasText(Landroid/view/View;Ljava/lang/String;)Z
    .locals 4

    .line 52
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 53
    :cond_0
    instance-of v1, p0, Landroid/widget/TextView;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v2

    .line 54
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    check-cast p0, Landroid/view/ViewGroup;

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_3

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->hasText(Landroid/view/View;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    return v2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 55
    :cond_3
    return v0
.end method

.method public static onRemoteKey(Landroid/app/Dialog;Landroid/view/KeyEvent;)Z
    .locals 6

    .line 34
    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->visiblePane:Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;

    .line 35
    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v2, v0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->host:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 37
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 38
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "list_module"

    const-string v5, "id"

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v4, v5, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 39
    invoke-virtual {p0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 40
    instance-of v2, p0, Landroid/view/ViewGroup;

    if-nez v2, :cond_1

    return v1

    .line 41
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getSelectorIndex"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 42
    move-object v3, p0

    check-cast v3, Landroid/view/ViewGroup;

    .line 43
    if-ltz v2, :cond_2

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v2, v4, :cond_2

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    .line 44
    :goto_0
    const-string v3, "JMGO Temp"

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->hasText(Landroid/view/View;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 45
    iput-boolean v1, v0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusInPage:Z

    .line 46
    return v1

    .line 48
    :cond_3
    invoke-virtual {v0, p1, p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->remote(Landroid/view/KeyEvent;Landroid/view/View;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 49
    :catchall_0
    move-exception p0

    const-string p1, "JmgoTempM4"

    const-string v0, "TV remote navigation failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1

    .line 35
    :cond_4
    :goto_1
    return v1
.end method

.method static shape(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 59
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p1, 0x41100000    # 9.0f

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method public static declared-synchronized start(Landroid/view/View;)V
    .locals 2

    const-class v0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;

    monitor-enter v0

    .line 78
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->running:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;

    .line 79
    if-eqz p0, :cond_0

    .line 80
    sput-object p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->visiblePane:Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;

    .line 81
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusInPage:Z

    .line 82
    const/4 v1, -0x1

    iput v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    .line 83
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->updateNavFocus()V

    .line 84
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 86
    :cond_0
    monitor-exit v0

    return-void

    .line 77
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized stop(Landroid/view/View;)V
    .locals 2

    const-class v0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;

    monitor-enter v0

    .line 87
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->running:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->stop()V

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusInPage:Z

    sget-object v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->visiblePane:Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;

    if-ne v1, p0, :cond_0

    const/4 p0, 0x0

    sput-object p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->visiblePane:Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v0

    return-void

    .line 87
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 61
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 62
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 63
    if-eqz p4, :cond_0

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_0
    return-object v0
.end method
