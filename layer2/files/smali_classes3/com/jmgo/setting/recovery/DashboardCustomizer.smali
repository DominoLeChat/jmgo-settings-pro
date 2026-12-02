.class public final Lcom/jmgo/setting/recovery/DashboardCustomizer;
.super Ljava/lang/Object;
.source "DashboardCustomizer.java"


# static fields
.field private static final DEFAULT_TOP:[Ljava/lang/String;

.field private static final HOLD_MS:J = 0x339L

.field private static final METRIC_NAMES:[Ljava/lang/String;

.field private static final PREF:Ljava/lang/String; = "jmgo_dashboard_native_v2"

.field private static final STOCK_NAMES:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "JMGO_DASH_V75"

.field private static volatile active:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/jmgo/setting/recovery/DashboardCustomizer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final bottom:[Ljava/lang/String;

.field private final ctx:Landroid/content/Context;

.field private final dialog:Landroid/app/Dialog;

.field private final handler:Landroid/os/Handler;

.field private heldArea:I

.field private heldHalf:I

.field private heldSlot:I

.field private heldView:Landroid/view/View;

.field private holdTask:Ljava/lang/Runnable;

.field private holdTriggered:Z

.field private final lowerHalves:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final lowerViews:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private moveArea:I

.field private moveCursorHalf:I

.field private moveCursorSlot:I

.field private moveSourceHalf:I

.field private moveSourceSlot:I

.field private moving:Z

.field private final nativeTiles:[Landroid/view/View;

.field private final owner:Lcom/jmgo/setting/recovery/DashboardTelemetry;

.field private pendingArea:I

.field private pendingHalf:I

.field private pendingSlot:I

.field private final prefs:Landroid/content/SharedPreferences;

.field private pressedAt:J

.field private previousMoveHighlight:Landroid/view/View;

.field private suppressRetriggerUntil:J

.field private final top:[Ljava/lang/String;

.field private final upperGrid:Landroid/widget/GridLayout;

.field private final upperViews:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 46
    const-string v6, "stock:2"

    const-string v7, "stock:6"

    const-string v0, "stock:4"

    const-string v1, "stock:7"

    const-string v2, "stock:3"

    const-string v3, "stock:8"

    const-string v4, "stock:1"

    const-string v5, "stock:5"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->DEFAULT_TOP:[Ljava/lang/String;

    .line 48
    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s39:Ljava/lang/String;

    invoke-static/range {v5 .. v5}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s40:Ljava/lang/String;

    invoke-static/range {v6 .. v6}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s41:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s42:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s43:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s44:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->METRIC_NAMES:[Ljava/lang/String;

    .line 50
    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s45:Ljava/lang/String;

    invoke-static/range {v8 .. v8}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s46:Ljava/lang/String;

    invoke-static/range {v9 .. v9}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v1, ""

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s47:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s48:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s49:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "JMGO Temp"

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s50:Ljava/lang/String;

    invoke-static/range {v6 .. v6}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s51:Ljava/lang/String;

    invoke-static/range {v7 .. v7}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->STOCK_NAMES:[Ljava/lang/String;

    .line 52
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->active:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method constructor <init>(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/DashboardTelemetry;)V
    .locals 8

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->handler:Landroid/os/Handler;

    .line 60
    const/16 v0, 0x9

    new-array v0, v0, [Landroid/view/View;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->nativeTiles:[Landroid/view/View;

    .line 61
    const/16 v0, 0x8

    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    const/4 v1, 0x6

    new-array v2, v1, [Ljava/lang/String;

    iput-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    .line 62
    const/4 v2, -0x1

    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingArea:I

    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingSlot:I

    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingHalf:I

    .line 63
    new-instance v3, Ljava/util/IdentityHashMap;

    invoke-direct {v3}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    .line 64
    new-instance v3, Ljava/util/IdentityHashMap;

    invoke-direct {v3}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    .line 65
    new-instance v3, Ljava/util/IdentityHashMap;

    invoke-direct {v3}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerHalves:Ljava/util/IdentityHashMap;

    .line 66
    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moving:Z

    .line 67
    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveArea:I

    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveSourceSlot:I

    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveSourceHalf:I

    .line 68
    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorSlot:I

    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorHalf:I

    .line 71
    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldArea:I

    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldSlot:I

    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldHalf:I

    .line 73
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pressedAt:J

    .line 74
    iput-wide v4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->suppressRetriggerUntil:J

    .line 78
    iput-object p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v2

    iput-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->owner:Lcom/jmgo/setting/recovery/DashboardTelemetry;

    .line 79
    iget-object p2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    const-string v2, "jmgo_dashboard_native_v2"

    invoke-virtual {p2, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->prefs:Landroid/content/SharedPreferences;

    .line 80
    const-string p2, "dashboard_grid"

    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->id(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/GridLayout;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperGrid:Landroid/widget/GridLayout;

    .line 81
    const/4 p2, 0x1

    :goto_0
    if-gt p2, v0, :cond_0

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->nativeTiles:[Landroid/view/View;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "base_gridview"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->id(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p1, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    aput-object v4, v2, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 82
    :cond_0
    move p2, v3

    :goto_1
    if-ge p2, v0, :cond_1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->prefs:Landroid/content/SharedPreferences;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "a_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/jmgo/setting/recovery/DashboardCustomizer;->DEFAULT_TOP:[Ljava/lang/String;

    aget-object v6, v6, p2

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->validTop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 83
    :cond_1
    move p2, v3

    :goto_2
    const-string v2, "metric:"

    if-ge p2, v1, :cond_2

    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->prefs:Landroid/content/SharedPreferences;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "b_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v5, v6, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->validBottom(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 85
    :cond_2
    move p2, v3

    :goto_3
    const-string v4, "empty"

    if-ge p2, v0, :cond_5

    move v5, v3

    :goto_4
    if-ge v5, p2, :cond_4

    iget-object v6, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aget-object v6, v6, p2

    const-string v7, "stock:"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aget-object v6, v6, p2

    iget-object v7, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aget-object v7, v7, v5

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aput-object v4, v6, p2

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_4
    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    .line 86
    :cond_5
    move p2, v3

    :goto_5
    if-ge p2, v1, :cond_8

    move v0, v3

    :goto_6
    if-ge v0, p2, :cond_7

    iget-object v5, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v5, v5, p2

    invoke-virtual {v5, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6

    iget-object v5, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v5, v5, p2

    iget-object v6, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v6, v6, v0

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    iget-object v5, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aput-object v4, v5, p2

    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_7
    add-int/lit8 p2, p2, 0x1

    goto :goto_5

    .line 87
    :cond_8
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p2, Lcom/jmgo/setting/recovery/DashboardCustomizer;->active:Ljava/lang/ref/WeakReference;

    .line 88
    iget-object p2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-static {p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->auditNative(Landroid/content/Context;)V

    .line 92
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    if-eqz p2, :cond_9

    .line 93
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    .line 94
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance p2, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda10;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda10;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;)V

    invoke-virtual {p1, p2}, Landroid/view/ViewTreeObserver;->addOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V

    .line 102
    :cond_9
    return-void
.end method

.method private addIcon(Landroid/widget/LinearLayout;Ljava/lang/String;I)V
    .locals 6

    .line 341
    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->iconFor(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 342
    if-eqz v0, :cond_0

    .line 343
    new-instance p2, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-direct {p2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 344
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p3, p3

    invoke-direct {p0, p3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v1

    invoke-direct {p0, p3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result p3

    invoke-direct {v0, v1, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 345
    goto/16 :goto_2

    .line 346
    :cond_0
    const-string v0, "oem:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "\u25cf"

    const/4 v3, 0x4

    if-eqz v1, :cond_2

    .line 347
    invoke-virtual {p2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->isBooleanSwitch(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v1, v2

    goto :goto_0

    :cond_1
    const-string v1, "\u25c9"

    goto :goto_0

    .line 348
    :cond_2
    const-string v1, "empty"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "+"

    goto :goto_0

    :cond_3
    const-string v1, "BRIGHTNESS"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "\u263c"

    goto :goto_0

    .line 349
    :cond_4
    const-string v1, "APERTURE"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "\u25ce"

    goto :goto_0

    :cond_5
    const-string v1, "INPUT"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "\u21c4"

    goto :goto_0

    :cond_6
    const-string v1, "\u25c7"

    .line 350
    :goto_0
    int-to-float v4, p3

    const v5, -0x171a12

    invoke-direct {p0, v1, v4, v5}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 351
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->isBooleanSwitch(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 352
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-virtual {p2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggleState(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p2

    .line 353
    if-nez p2, :cond_7

    const-string v2, "?"

    :cond_7
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 354
    if-nez p2, :cond_8

    const p2, -0x2f5197

    goto :goto_1

    :cond_8
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_9

    const p2, -0xbc3188

    goto :goto_1

    :cond_9
    const p2, -0x70706a

    :goto_1
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 356
    const-string p2, "jmgo_bass_icon"

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 358
    :cond_a
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    add-int/2addr p3, v3

    int-to-float p3, p3

    invoke-direct {p0, p3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v0

    invoke-direct {p0, p3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result p3

    invoke-direct {p2, v0, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 360
    :goto_2
    return-void
.end method

.method private bg(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 107
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p3

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 108
    if-eqz p2, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method private blockName(Landroid/widget/RelativeLayout;Ljava/lang/String;I)V
    .locals 3

    .line 268
    const/high16 v0, 0x40e00000    # 7.0f

    const v1, -0x696862

    invoke-direct {p0, p2, v0, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p2

    .line 269
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 270
    const/16 v0, 0x13

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 271
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v1, 0x42960000    # 75.0f

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v1

    const/high16 v2, 0x41300000    # 11.0f

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 272
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    int-to-float p3, p3

    invoke-direct {p0, p3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result p3

    iput p3, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 273
    invoke-virtual {p1, p2, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    return-void
.end method

.method private changeHalf(IILjava/lang/String;)V
    .locals 4

    .line 446
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v0, v0, p1

    .line 447
    const-string v1, "pair:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 448
    :cond_0
    const/4 v2, 0x5

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\\|"

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 449
    if-ltz p2, :cond_2

    const/4 v2, 0x1

    if-le p2, v2, :cond_1

    goto :goto_0

    .line 450
    :cond_1
    aput-object p3, v0, p2

    .line 451
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const/4 v1, 0x0

    aget-object v1, v0, v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, "|"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    aget-object v0, v0, v2

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->setBottom(ILjava/lang/String;)V

    .line 452
    invoke-direct {p0, v2, p1, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->restoreFocus(III)V

    .line 453
    return-void

    .line 449
    :cond_2
    :goto_0
    return-void
.end method

.method private choose(II)V
    .locals 1

    .line 576
    const/4 v0, -0x1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->showPicker(III)V

    goto :goto_0

    .line 577
    :cond_0
    const/4 p1, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->showPicker(III)V

    .line 578
    :goto_0
    return-void
.end method

.method private choosePair(II)V
    .locals 1

    .line 579
    const/4 v0, 0x1

    invoke-direct {p0, v0, p1, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->showPicker(III)V

    return-void
.end method

.method private cursorX()I
    .locals 3

    .line 491
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveArea:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorSlot:I

    rem-int/lit8 v0, v0, 0x4

    return v0

    .line 492
    :cond_0
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorSlot:I

    rem-int/lit8 v0, v0, 0x2

    mul-int/lit8 v0, v0, 0x2

    const/4 v1, 0x0

    iget v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorHalf:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method private decode(Ljava/lang/String;II)Ljava/lang/String;
    .locals 7

    .line 698
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 699
    :cond_0
    const-string v1, "__oem."

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "quick:OPEN_PHONE_TRANSFER"

    const-string v4, "quick:OPEN_RECENTS"

    const-string v5, "quick:AIRMOUSE_TOGGLE"

    const-string v6, "__"

    if-eqz v2, :cond_b

    invoke-virtual {p1, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 700
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    add-int/lit8 p3, p3, -0x2

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 701
    const-string p2, "quick.next_input"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p1, "quick:NEXT_ACTIVE_INPUT"

    return-object p1

    .line 702
    :cond_1
    const-string p2, "quick.airmouse"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    return-object v5

    .line 703
    :cond_2
    const-string p2, "quick.recents"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    return-object v4

    .line 704
    :cond_3
    const-string p2, "quick.phone_transfer"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    return-object v3

    .line 705
    :cond_4
    const-string p2, "projection.autofocus"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    const-string p1, "stock:1"

    return-object p1

    .line 706
    :cond_5
    const-string p2, "projection.auto_keystone"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    const-string p1, "stock:2"

    return-object p1

    .line 707
    :cond_6
    const-string p2, "projection.manual_focus"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    const-string p1, "stock:5"

    return-object p1

    .line 708
    :cond_7
    const-string p2, "projection.manual_keystone"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8

    const-string p1, "stock:6"

    return-object p1

    .line 709
    :cond_8
    const-string p2, "jmgo.temp"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9

    const-string p1, "stock:4"

    return-object p1

    .line 710
    :cond_9
    invoke-static {p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->get(Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object p2

    if-eqz p2, :cond_a

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "oem:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 711
    :cond_a
    return-object v0

    .line 713
    :cond_b
    const-string v1, "__dash.metric."

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "metric:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const/16 p3, 0xe

    invoke-virtual {p1, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 714
    :cond_c
    const-string v1, "__dash.stock."

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "stock:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const/16 p3, 0xd

    invoke-virtual {p1, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 715
    :cond_d
    const-string v1, "__quick.none__"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "empty"

    if-eqz v1, :cond_e

    return-object v2

    .line 716
    :cond_e
    const-string v1, "__quick.settings_stock__"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 717
    if-nez p2, :cond_f

    sget-object p1, Lcom/jmgo/setting/recovery/DashboardCustomizer;->DEFAULT_TOP:[Ljava/lang/String;

    aget-object v2, p1, p3

    :cond_f
    return-object v2

    .line 718
    :cond_10
    const-string p2, "__quick.settings_full__"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_11

    const-string p1, "quick:OPEN_FULL"

    return-object p1

    .line 719
    :cond_11
    const-string p2, "__quick.settings_compact__"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_12

    const-string p1, "quick:OPEN_COMPACT"

    return-object p1

    .line 720
    :cond_12
    const-string p2, "__quick.airmouse__"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_13

    return-object v5

    .line 721
    :cond_13
    const-string p2, "__quick.open_recents__"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_14

    return-object v4

    .line 722
    :cond_14
    const-string p2, "__quick.phone_transfer__"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_15

    return-object v3

    .line 723
    :cond_15
    const-string p2, "__quick."

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_16

    invoke-virtual {p1, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_16

    .line 724
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "quick:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    add-int/lit8 p3, p3, -0x2

    const/16 v0, 0x8

    invoke-virtual {p1, v0, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 726
    :cond_16
    const-string p2, "."

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_17

    invoke-virtual {p1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_17

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "app:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 727
    :cond_17
    return-object v0
.end method

.method private static descendant(Landroid/view/View;Landroid/view/View;)Z
    .locals 1

    .line 810
    nop

    :goto_0
    if-eqz p0, :cond_2

    .line 811
    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 812
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 813
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/view/View;

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    .line 814
    :goto_1
    goto :goto_0

    .line 815
    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private dp(F)I
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private execute(Ljava/lang/String;)V
    .locals 5

    .line 775
    const-string v0, "empty"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 777
    :cond_0
    :try_start_0
    const-string v0, "oem:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_1

    .line 778
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v2, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->invoke(Landroid/content/Context;Landroid/app/Dialog;Ljava/lang/String;)V

    .line 779
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->refreshOemTiles()V

    .line 780
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda13;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;)V

    .line 781
    const-wide/16 v2, 0x47e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 782
    return-void

    .line 784
    :cond_1
    const-string v0, "stock:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x6

    if-eqz v0, :cond_5

    .line 785
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->nativeTiles:[Landroid/view/View;

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    aget-object v0, v0, v1

    .line 786
    if-nez v0, :cond_2

    return-void

    .line 787
    :cond_2
    nop

    .line 788
    instance-of v1, v0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_3

    .line 789
    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->performClick()Z

    move-result v2

    .line 790
    :cond_3
    if-nez v2, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    .line 791
    :cond_4
    goto/16 :goto_1

    :cond_5
    const-string v0, "quick:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 792
    const-string v0, "quick:OPEN_RECENTS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 793
    :cond_6
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 794
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->dispatch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_a

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    .line 795
    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->dispatch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 796
    const-string v1, "com.jmgo.setting.recovery.QuickActionExecutor"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "executeAction"

    const-class v3, Landroid/content/Context;

    const-class v4, Ljava/lang/String;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    .line 797
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 798
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 800
    :cond_7
    const-string v0, "app:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 801
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 802
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getLeanbackLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 803
    if-nez v2, :cond_8

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 804
    :cond_8
    if-nez v2, :cond_9

    return-void

    .line 805
    :cond_9
    const/high16 v0, 0x10000000

    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-virtual {v0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 800
    :cond_a
    :goto_0
    nop

    .line 807
    :goto_1
    goto :goto_2

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Execute failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "JMGO_DASH_V75"

    invoke-static {v1, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 808
    :goto_2
    return-void
.end method

.method private findUpper(Landroid/view/View;)I
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_0
    return p1
.end method

.method private finishMove(Z)V
    .locals 17

    .line 514
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moving:Z

    if-nez v1, :cond_0

    return-void

    .line 515
    :cond_0
    iget v1, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveArea:I

    iget v2, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveSourceSlot:I

    iget v3, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorSlot:I

    .line 516
    iget v4, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveSourceHalf:I

    iget v5, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorHalf:I

    .line 517
    const-string v6, "JMGO_DASH_V75"

    const/4 v7, -0x1

    const/4 v8, 0x0

    if-eqz p1, :cond_8

    if-ne v2, v3, :cond_1

    if-eq v4, v5, :cond_8

    .line 518
    :cond_1
    if-nez v1, :cond_2

    .line 519
    iget-object v9, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aget-object v9, v9, v2

    iget-object v10, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aget-object v10, v10, v3

    iget-object v11, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aput-object v10, v11, v2

    iget-object v10, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aput-object v9, v10, v3

    invoke-direct {v0, v8}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->save(I)V

    .line 520
    goto/16 :goto_3

    :cond_2
    const/4 v9, 0x1

    if-gez v4, :cond_3

    .line 522
    iget-object v10, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v10, v10, v2

    iget-object v11, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v11, v11, v3

    iget-object v12, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aput-object v11, v12, v2

    iget-object v11, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aput-object v10, v11, v3

    invoke-direct {v0, v9}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->save(I)V

    .line 523
    goto/16 :goto_3

    .line 526
    :cond_3
    iget-object v10, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v10, v10, v3

    const-string v11, "metric:"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 527
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s52:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->notifyUser(Ljava/lang/String;)V

    .line 528
    return-void

    .line 530
    :cond_4
    iget-object v10, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v10, v10, v2

    const/4 v11, 0x5

    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    const-string v12, "\\|"

    invoke-virtual {v10, v12, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v10

    .line 531
    iget-object v13, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v13, v13, v3

    const-string v14, "pair:"

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_5

    .line 532
    iget-object v13, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v13, v13, v3

    invoke-virtual {v13, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v12, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v11

    goto :goto_0

    :cond_5
    const/4 v11, 0x2

    new-array v11, v11, [Ljava/lang/String;

    const-string v12, "empty"

    aput-object v12, v11, v8

    aput-object v12, v11, v9

    .line 533
    :goto_0
    const-string v12, "|"

    if-ne v2, v3, :cond_6

    .line 534
    aget-object v11, v10, v4

    aget-object v13, v10, v5

    aput-object v13, v10, v4

    aput-object v11, v10, v5

    .line 535
    iget-object v11, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    aget-object v14, v10, v8

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    aget-object v10, v10, v9

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v11, v2

    .line 536
    goto :goto_2

    .line 537
    :cond_6
    if-ltz v5, :cond_7

    move v13, v5

    goto :goto_1

    :cond_7
    move v13, v8

    .line 538
    :goto_1
    aget-object v15, v10, v4

    aget-object v16, v11, v13

    aput-object v16, v10, v4

    aput-object v15, v11, v13

    .line 539
    iget-object v13, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    aget-object v7, v10, v8

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v10, v10, v9

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v13, v2

    .line 540
    iget-object v7, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    aget-object v13, v11, v8

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    aget-object v11, v11, v9

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v7, v3

    .line 542
    :goto_2
    invoke-direct {v0, v9}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->save(I)V

    .line 544
    :goto_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "MOVE_COMMIT area="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " source="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "/"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, " target="

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 547
    :cond_8
    const-string v7, "MOVE_CANCEL_OR_SAME"

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 549
    :goto_4
    iget-object v6, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->previousMoveHighlight:Landroid/view/View;

    const/4 v7, 0x0

    if-eqz v6, :cond_9

    iget-object v6, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->previousMoveHighlight:Landroid/view/View;

    invoke-virtual {v6, v7}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 550
    :cond_9
    iput-object v7, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->previousMoveHighlight:Landroid/view/View;

    .line 551
    iput-boolean v8, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moving:Z

    const/4 v6, -0x1

    iput v6, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveArea:I

    .line 553
    if-eqz p1, :cond_a

    move v2, v3

    :cond_a
    if-eqz p1, :cond_c

    if-ltz v4, :cond_b

    if-gez v5, :cond_b

    move v4, v8

    goto :goto_5

    :cond_b
    move v4, v5

    :cond_c
    :goto_5
    invoke-direct {v0, v1, v2, v4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->restoreFocus(III)V

    .line 554
    if-eqz p1, :cond_d

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s53:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    :cond_d
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s54:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_6
    invoke-direct {v0, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->notifyUser(Ljava/lang/String;)V

    .line 555
    return-void
.end method

.method private focusedSlot()[I
    .locals 5

    .line 818
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getCurrentFocus()Landroid/view/View;

    move-result-object v0

    .line 819
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 820
    :cond_0
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v2}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-static {v0, v3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->descendant(Landroid/view/View;Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, v3}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x0

    filled-new-array {v1, v0}, [I

    move-result-object v0

    return-object v0

    .line 821
    :cond_2
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v2}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-static {v0, v3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->descendant(Landroid/view/View;Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 822
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, v3}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerHalves:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, v3}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    return-object v0

    .line 823
    :cond_4
    return-object v1
.end method

.method private halfEmpty(II)Z
    .locals 3

    .line 233
    const-string v0, "empty"

    if-ltz p2, :cond_1

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v1, v1, p1

    const-string v2, "pair:"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 234
    :cond_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object p1, v1, p1

    const/4 v1, 0x5

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "\\|"

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, p2

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 233
    :cond_1
    :goto_0
    iget-object p2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object p1, p2, p1

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private handleKey(Landroid/view/KeyEvent;)Z
    .locals 13

    .line 907
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 908
    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moving:Z

    if-eqz v1, :cond_0

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->handleMoveKey(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 911
    :cond_0
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->navigateUpper(Landroid/view/KeyEvent;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    .line 912
    :cond_1
    const/16 v1, 0x17

    const/4 v3, 0x0

    if-eq v0, v1, :cond_2

    const/16 v1, 0x42

    if-eq v0, v1, :cond_2

    const/16 v1, 0xa0

    if-eq v0, v1, :cond_2

    .line 913
    return v3

    .line 914
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->suppressRetriggerUntil:J

    cmp-long v0, v0, v4

    const-string v1, "JMGO_DASH_V75"

    if-gez v0, :cond_3

    .line 915
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SUPPRESS_POST_HOLD event="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " repeat="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 916
    return v2

    .line 918
    :cond_3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const-wide/16 v4, 0x339

    const-string v6, " slot="

    const/4 v7, 0x2

    const-wide/16 v8, 0x0

    const/4 v10, -0x1

    if-nez v0, :cond_7

    .line 919
    iget-wide v11, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pressedAt:J

    cmp-long p1, v11, v8

    if-eqz p1, :cond_4

    return v2

    .line 920
    :cond_4
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->focusedSlot()[I

    move-result-object p1

    .line 921
    if-nez p1, :cond_5

    return v3

    .line 922
    :cond_5
    aget v0, p1, v3

    iput v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldArea:I

    aget v0, p1, v2

    iput v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldSlot:I

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getCurrentFocus()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldView:Landroid/view/View;

    .line 923
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "CENTER_DOWN area="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v8, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldArea:I

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v6, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldSlot:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " focus="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldView:Landroid/view/View;

    .line 924
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 923
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 925
    array-length v0, p1

    if-le v0, v7, :cond_6

    aget v10, p1, v7

    :cond_6
    iput v10, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldHalf:I

    .line 926
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pressedAt:J

    iput-boolean v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->holdTriggered:Z

    .line 927
    iget p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldArea:I

    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldSlot:I

    iget v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldHalf:I

    .line 928
    new-instance v3, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda17;

    invoke-direct {v3, p0, p1, v0, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda17;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;III)V

    iput-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->holdTask:Ljava/lang/Runnable;

    .line 939
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->holdTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 940
    return v2

    .line 942
    :cond_7
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-eq v0, v2, :cond_9

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v7, :cond_8

    goto :goto_0

    .line 971
    :cond_8
    return v3

    .line 943
    :cond_9
    :goto_0
    iget-wide v11, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pressedAt:J

    cmp-long p1, v11, v8

    if-nez p1, :cond_a

    return v3

    .line 944
    :cond_a
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->holdTask:Ljava/lang/Runnable;

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->holdTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 945
    :cond_b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CENTER_UP area="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldArea:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldSlot:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " interval="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 946
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iget-wide v11, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pressedAt:J

    sub-long/2addr v6, v11

    invoke-virtual {p1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 945
    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 947
    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->holdTriggered:Z

    .line 948
    if-nez p1, :cond_d

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v6, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pressedAt:J

    sub-long/2addr v0, v6

    cmp-long v0, v0, v4

    if-ltz v0, :cond_c

    goto :goto_1

    :cond_c
    move v0, v3

    goto :goto_2

    :cond_d
    :goto_1
    move v0, v2

    .line 949
    :goto_2
    iget v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldArea:I

    iget v4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldSlot:I

    iget v5, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldHalf:I

    .line 950
    iput-wide v8, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pressedAt:J

    iput v10, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldArea:I

    iput v10, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldSlot:I

    iput v10, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldHalf:I

    const/4 v6, 0x0

    iput-object v6, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldView:Landroid/view/View;

    iput-boolean v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->holdTriggered:Z

    .line 951
    if-nez v0, :cond_14

    .line 952
    const-string p1, "empty"

    if-nez v1, :cond_f

    .line 953
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aget-object v0, v0, v4

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    invoke-direct {p0, v3, v4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->choose(II)V

    goto :goto_4

    .line 954
    :cond_e
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aget-object p1, p1, v4

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->execute(Ljava/lang/String;)V

    goto :goto_4

    .line 956
    :cond_f
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v0, v0, v4

    .line 957
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-direct {p0, v2, v4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->choose(II)V

    goto :goto_3

    .line 958
    :cond_10
    const-string v1, "pair:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 960
    if-ltz v5, :cond_11

    move v3, v5

    .line 961
    :cond_11
    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\|"

    invoke-virtual {v0, v1, v10}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 962
    aget-object v0, v0, v3

    .line 963
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    invoke-direct {p0, v4, v3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->choosePair(II)V

    goto :goto_3

    :cond_12
    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->execute(Ljava/lang/String;)V

    .line 965
    :cond_13
    :goto_3
    goto :goto_4

    .line 966
    :cond_14
    if-nez p1, :cond_15

    .line 967
    invoke-direct {p0, v1, v4, v5}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->showMenu(III)V

    .line 969
    :cond_15
    :goto_4
    return v2
.end method

.method private handleMoveKey(Landroid/view/KeyEvent;)Z
    .locals 5

    .line 557
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    .line 558
    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v2, :cond_1

    .line 559
    if-ne v1, v4, :cond_0

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->finishMove(Z)V

    .line 560
    :cond_0
    return v4

    .line 562
    :cond_1
    const/16 v2, 0x13

    if-eq v0, v2, :cond_6

    const/16 v2, 0x14

    if-eq v0, v2, :cond_6

    const/16 v2, 0x15

    if-eq v0, v2, :cond_6

    const/16 v2, 0x16

    if-ne v0, v2, :cond_2

    goto :goto_1

    .line 568
    :cond_2
    const/16 p1, 0x17

    if-eq v0, p1, :cond_4

    const/16 p1, 0x42

    if-eq v0, p1, :cond_4

    const/16 p1, 0xa0

    if-ne v0, p1, :cond_3

    goto :goto_0

    .line 573
    :cond_3
    return v3

    .line 570
    :cond_4
    :goto_0
    if-ne v1, v4, :cond_5

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->finishMove(Z)V

    .line 571
    :cond_5
    return v4

    .line 564
    :cond_6
    :goto_1
    if-nez v1, :cond_7

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_7

    .line 565
    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->navigateMove(I)V

    .line 566
    :cond_7
    return v4
.end method

.method private iconFor(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 309
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "app:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 310
    :cond_0
    const-string v1, "stock:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 311
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->nativeTiles:[Landroid/view/View;

    const/4 v2, 0x6

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    aget-object p1, v1, p1

    .line 312
    if-nez p1, :cond_1

    move-object p1, v0

    goto :goto_0

    :cond_1
    const-string v1, "ivIcon"

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->id(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 313
    :goto_0
    instance-of v1, p1, Landroid/widget/ImageView;

    if-eqz v1, :cond_2

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 315
    :catchall_0
    move-exception p1

    :cond_2
    nop

    .line 316
    return-object v0
.end method

.method private id(Ljava/lang/String;)I
    .locals 3

    .line 103
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private labelFor(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 276
    if-eqz p1, :cond_13

    const-string v0, "empty"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 277
    :cond_0
    const-string v0, "oem:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_2

    .line 278
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->get(Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v0

    .line 279
    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->name:Ljava/lang/String;

    :goto_0
    return-object p1

    .line 281
    :cond_2
    const-string v0, "metric:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->METRIC_NAMES:[Ljava/lang/String;

    const/4 v1, 0x7

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    aget-object p1, v0, p1

    return-object p1

    .line 282
    :cond_3
    const-string v0, "stock:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x6

    if-eqz v0, :cond_4

    sget-object v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->STOCK_NAMES:[Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    aget-object p1, v0, p1

    return-object p1

    .line 283
    :cond_4
    const-string v0, "app:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 284
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 285
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 286
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 287
    :catch_0
    move-exception v0

    return-object p1

    .line 289
    :cond_5
    const-string v0, "quick:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 290
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 291
    const-string v1, "BRIGHTNESS_UP"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s55:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 292
    :cond_6
    const-string v1, "BRIGHTNESS_DOWN"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s56:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 293
    :cond_7
    const-string v1, "APERTURE_UP"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s57:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 294
    :cond_8
    const-string v1, "APERTURE_DOWN"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s58:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 295
    :cond_9
    const-string v1, "SMART_BRIGHTNESS_UP"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s3:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 296
    :cond_a
    const-string v1, "SMART_BRIGHTNESS_DOWN"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s4:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 297
    :cond_b
    const-string v1, "NEXT_ACTIVE_INPUT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s59:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 298
    :cond_c
    const-string v1, "AIRMOUSE_TOGGLE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s37:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 299
    :cond_d
    const-string v1, "OPEN_RECENTS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s7:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 300
    :cond_e
    const-string v1, "OPEN_PHONE_TRANSFER"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s60:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 301
    :cond_f
    const-string v1, "OPEN_FULL"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s61:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 302
    :cond_10
    const-string v1, "OPEN_COMPACT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s62:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 303
    :cond_11
    const-string v1, "SOUND_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 305
    :cond_12
    return-object p1

    .line 276
    :cond_13
    :goto_1
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s63:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$showMenu$15(JLandroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 882
    const/4 v0, 0x4

    const/4 v1, 0x1

    if-ne p3, v0, :cond_0

    invoke-virtual {p4}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_0

    .line 883
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return v1

    .line 885
    :cond_0
    const/16 p2, 0x17

    if-eq p3, p2, :cond_1

    const/16 p2, 0x42

    if-ne p3, p2, :cond_2

    .line 886
    :cond_1
    invoke-virtual {p4}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p2

    if-gtz p2, :cond_3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p2

    sub-long/2addr p2, p0

    const-wide/16 p0, 0x190

    cmp-long p0, p2, p0

    if-gez p0, :cond_2

    goto :goto_0

    .line 887
    :cond_2
    const/4 p0, 0x0

    return p0

    .line 886
    :cond_3
    :goto_0
    return v1
.end method

.method private makeFocusable(Landroid/view/View;)V
    .locals 2

    .line 243
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusable(Z)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setClickable(Z)V

    .line 244
    new-instance v0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda4;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 245
    new-instance v0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda5;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 259
    return-void
.end method

.method private moveHighlight()V
    .locals 4

    .line 480
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->previousMoveHighlight:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->previousMoveHighlight:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 481
    :cond_0
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveView()Landroid/view/View;

    move-result-object v0

    .line 482
    if-eqz v0, :cond_1

    .line 483
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 485
    const/16 v1, -0x2976

    const/16 v2, 0xa

    const/4 v3, 0x0

    invoke-direct {p0, v3, v1, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bg(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 487
    :cond_1
    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->previousMoveHighlight:Landroid/view/View;

    .line 488
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MOVE_CURSOR slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorSlot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " half="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorHalf:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO_DASH_V75"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    return-void
.end method

.method private moveView()Landroid/view/View;
    .locals 4

    .line 469
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveArea:I

    if-nez v0, :cond_2

    .line 470
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 471
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v2, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorSlot:I

    if-ne v2, v3, :cond_0

    return-object v1

    :cond_1
    goto :goto_1

    .line 473
    :cond_2
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 474
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v2, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorSlot:I

    if-ne v2, v3, :cond_4

    iget v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorHalf:I

    if-ltz v2, :cond_3

    iget v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorHalf:I

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerHalves:Ljava/util/IdentityHashMap;

    .line 475
    invoke-virtual {v3, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v2, v3, :cond_4

    :cond_3
    return-object v1

    .line 474
    :cond_4
    goto :goto_0

    .line 477
    :cond_5
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private navigateMove(I)V
    .locals 9

    .line 495
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveArea:I

    const/4 v1, 0x3

    const/16 v2, 0x16

    const/16 v3, 0x15

    const/16 v4, 0x14

    const/16 v5, 0x13

    const/4 v6, 0x0

    if-nez v0, :cond_4

    .line 496
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorSlot:I

    div-int/lit8 v0, v0, 0x4

    iget v7, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorSlot:I

    rem-int/lit8 v7, v7, 0x4

    .line 497
    if-ne p1, v5, :cond_0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 498
    :cond_0
    if-ne p1, v4, :cond_1

    add-int/lit8 v0, v0, 0x1

    const/4 v4, 0x1

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 499
    :cond_1
    if-ne p1, v3, :cond_2

    add-int/lit8 v7, v7, -0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 500
    :cond_2
    if-ne p1, v2, :cond_3

    add-int/lit8 v7, v7, 0x1

    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 501
    :cond_3
    mul-int/lit8 v0, v0, 0x4

    add-int/2addr v0, v7

    iput v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorSlot:I

    .line 502
    goto :goto_1

    .line 503
    :cond_4
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorSlot:I

    const/4 v7, 0x2

    div-int/2addr v0, v7

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->cursorX()I

    move-result v8

    .line 504
    if-ne p1, v5, :cond_5

    add-int/lit8 v0, v0, -0x1

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 505
    :cond_5
    if-ne p1, v4, :cond_6

    add-int/lit8 v0, v0, 0x1

    invoke-static {v7, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 506
    :cond_6
    if-ne p1, v3, :cond_7

    add-int/lit8 v8, v8, -0x1

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 507
    :cond_7
    if-ne p1, v2, :cond_8

    add-int/lit8 v8, v8, 0x1

    invoke-static {v1, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 508
    :cond_8
    mul-int/2addr v0, v7

    div-int/lit8 p1, v8, 0x2

    add-int/2addr v0, p1

    iput v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorSlot:I

    .line 509
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorSlot:I

    aget-object p1, p1, v0

    const-string v0, "pair:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_9

    rem-int/2addr v8, v7

    goto :goto_0

    :cond_9
    const/4 v8, -0x1

    :goto_0
    iput v8, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorHalf:I

    .line 511
    :goto_1
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveHighlight()V

    .line 512
    return-void
.end method

.method private navigateUpper(Landroid/view/KeyEvent;)Z
    .locals 7

    .line 190
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 191
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    .line 192
    const/16 v0, 0x14

    const/16 v2, 0x13

    const/16 v3, 0x16

    const/16 v4, 0x15

    if-eq p1, v4, :cond_1

    if-eq p1, v3, :cond_1

    if-eq p1, v2, :cond_1

    if-eq p1, v0, :cond_1

    .line 193
    return v1

    .line 194
    :cond_1
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->focusedSlot()[I

    move-result-object v5

    .line 195
    if-eqz v5, :cond_9

    aget v6, v5, v1

    if-eqz v6, :cond_2

    goto/16 :goto_1

    .line 196
    :cond_2
    const/4 v6, 0x1

    aget v5, v5, v6

    .line 197
    if-ne p1, v4, :cond_3

    rem-int/lit8 v4, v5, 0x4

    if-lez v4, :cond_3

    add-int/lit8 v4, v5, -0x1

    goto :goto_0

    .line 198
    :cond_3
    const/4 v4, -0x1

    :goto_0
    if-ne p1, v3, :cond_4

    rem-int/lit8 v3, v5, 0x4

    const/4 v6, 0x3

    if-ge v3, v6, :cond_4

    add-int/lit8 v4, v5, 0x1

    .line 199
    :cond_4
    const/4 v3, 0x4

    if-ne p1, v2, :cond_5

    if-lt v5, v3, :cond_5

    add-int/lit8 v4, v5, -0x4

    .line 200
    :cond_5
    if-ne p1, v0, :cond_6

    if-ge v5, v3, :cond_6

    add-int/lit8 v4, v5, 0x4

    .line 201
    :cond_6
    if-gez v4, :cond_7

    return v1

    .line 202
    :cond_7
    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViewAt(I)Landroid/view/View;

    move-result-object v0

    .line 203
    if-nez v0, :cond_8

    return v1

    .line 204
    :cond_8
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    move-result v1

    .line 205
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DASH_GRID_FOCUS from="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " to="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " key="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " moved="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " alpha="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 206
    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " class="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 207
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 205
    const-string v0, "JMGO_DASH_V75"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    return v1

    .line 195
    :cond_9
    :goto_1
    return v1
.end method

.method private notifyUser(Ljava/lang/String;)V
    .locals 2

    .line 465
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 466
    const-string v0, "JMGO_DASH_V75"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 467
    return-void
.end method

.method private occupied(III)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 605
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 607
    const-string v1, "__quick.settings_full__"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 608
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_2

    .line 609
    if-nez p1, :cond_0

    if-ne p2, v2, :cond_0

    goto :goto_1

    .line 610
    :cond_0
    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pickerId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 608
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 612
    :cond_2
    move v2, v1

    :goto_2
    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_9

    .line 613
    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v3, v3, v2

    .line 614
    const-string v4, "pair:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_6

    .line 615
    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\\|"

    const/4 v6, -0x1

    invoke-virtual {v3, v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 616
    move v4, v1

    :goto_3
    const/4 v6, 0x2

    if-ge v4, v6, :cond_5

    .line 617
    if-ne p1, v5, :cond_3

    if-ne p2, v2, :cond_3

    if-ne p3, v4, :cond_3

    goto :goto_4

    .line 618
    :cond_3
    aget-object v6, v3, v4

    invoke-direct {p0, v6}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pickerId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-virtual {v0, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 616
    :cond_4
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 620
    :cond_5
    goto :goto_5

    .line 621
    :cond_6
    if-ne p1, v5, :cond_7

    if-ne p2, v2, :cond_7

    goto :goto_5

    .line 622
    :cond_7
    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pickerId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_8

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 612
    :cond_8
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 625
    :cond_9
    return-object v0
.end method

.method public static onDialogKey(Landroid/app/Dialog;Landroid/view/KeyEvent;)Z
    .locals 2

    invoke-static {}, Lcom/jmgo/setting/plus/Plus;->isStockLayout()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 894
    :cond_0
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->onDialogKey(Landroid/app/Dialog;Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 895
    :cond_1
    sget-object v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;

    .line 896
    if-eqz v0, :cond_3

    iget-object v1, v0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dialog:Landroid/app/Dialog;

    if-ne v1, p0, :cond_3

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    .line 897
    :cond_2
    invoke-direct {v0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->handleKey(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    .line 896
    :cond_3
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private pickerId(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 581
    const/4 v0, 0x0

    if-eqz p1, :cond_11

    const-string v1, "empty"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    .line 582
    :cond_0
    const-string v1, "metric:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "__dash.metric."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 583
    :cond_1
    const-string v1, "stock:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x6

    if-eqz v1, :cond_7

    .line 584
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 585
    const-string v0, "1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "__oem.projection.autofocus__"

    return-object p1

    .line 586
    :cond_2
    const-string v0, "2"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p1, "__oem.projection.auto_keystone__"

    return-object p1

    .line 587
    :cond_3
    const-string v0, "4"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p1, "__oem.jmgo.temp__"

    return-object p1

    .line 588
    :cond_4
    const-string v0, "5"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p1, "__oem.projection.manual_focus__"

    return-object p1

    .line 589
    :cond_5
    const-string v0, "6"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p1, "__oem.projection.manual_keystone__"

    return-object p1

    .line 590
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "__dash.stock."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 592
    :cond_7
    const-string v1, "app:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x4

    if-eqz v1, :cond_8

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 593
    :cond_8
    const-string v1, "quick:OPEN_FULL"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string p1, "__quick.settings_full__"

    return-object p1

    .line 594
    :cond_9
    const-string v1, "quick:OPEN_COMPACT"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string p1, "__quick.settings_compact__"

    return-object p1

    .line 596
    :cond_a
    const-string v1, "quick:NEXT_ACTIVE_INPUT"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const-string p1, "__oem.quick.next_input__"

    return-object p1

    .line 597
    :cond_b
    const-string v1, "quick:AIRMOUSE_TOGGLE"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    const-string p1, "__oem.quick.airmouse__"

    return-object p1

    .line 598
    :cond_c
    const-string v1, "quick:OPEN_RECENTS"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    const-string p1, "__oem.quick.recents__"

    return-object p1

    .line 599
    :cond_d
    const-string v1, "quick:OPEN_PHONE_TRANSFER"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    const-string p1, "__oem.quick.phone_transfer__"

    return-object p1

    .line 600
    :cond_e
    const-string v1, "quick:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v4, "__"

    if-eqz v1, :cond_f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "__quick."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 601
    :cond_f
    const-string v1, "oem:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "__oem."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 602
    :cond_10
    return-object v0

    .line 581
    :cond_11
    :goto_0
    return-object v0
.end method

.method private refreshGlyphTree(Landroid/view/View;Ljava/lang/Boolean;)V
    .locals 2

    .line 766
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_3

    const-string v0, "jmgo_bass_icon"

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 767
    check-cast p1, Landroid/widget/TextView;

    if-nez p2, :cond_0

    const-string v0, "?"

    goto :goto_0

    :cond_0
    const-string v0, "\u25cf"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 768
    if-nez p2, :cond_1

    const p2, -0x2f5197

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_2

    const p2, -0xbc3188

    goto :goto_1

    :cond_2
    const p2, -0x70706a

    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_3

    .line 769
    :cond_3
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_4

    .line 770
    check-cast p1, Landroid/view/ViewGroup;

    .line 771
    const/4 v0, 0x0

    :goto_2
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_4

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->refreshGlyphTree(Landroid/view/View;Ljava/lang/Boolean;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 773
    :cond_4
    :goto_3
    return-void
.end method

.method private refreshToggle(Landroid/view/View;Ljava/lang/String;)V
    .locals 8

    .line 740
    const-string v0, "oem:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 741
    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->isBooleanSwitch(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    instance-of v1, p1, Landroid/view/ViewGroup;

    if-nez v1, :cond_0

    goto/16 :goto_7

    .line 743
    :cond_0
    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    .line 744
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggleState(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    .line 748
    const v3, -0x2f5197

    :try_start_0
    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "ivIcon"

    const-string v6, "id"

    iget-object v7, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 749
    instance-of v5, v4, Landroid/widget/ImageView;

    if-eqz v5, :cond_5

    .line 750
    check-cast v4, Landroid/widget/ImageView;

    .line 751
    if-nez v2, :cond_1

    move v5, v3

    goto :goto_0

    .line 752
    :cond_1
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_2

    const v5, -0xac2676

    goto :goto_0

    :cond_2
    const v5, -0x49443e

    .line 751
    :goto_0
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 753
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->get(Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object p2

    iget-object p2, p2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->name:Ljava/lang/String;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 754
    if-nez v2, :cond_3

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s64:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s65:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_4
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s66:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 753
    invoke-virtual {p1, p2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 756
    :catchall_0
    move-exception p1

    :cond_5
    :goto_2
    nop

    .line 757
    const/4 p1, 0x0

    :goto_3
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    if-ge p1, p2, :cond_b

    .line 758
    invoke-virtual {v1, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    .line 759
    instance-of v0, p2, Landroid/widget/TextView;

    if-eqz v0, :cond_9

    const-string v0, "jmgo_bass_icon"

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 760
    check-cast p2, Landroid/widget/TextView;

    if-nez v2, :cond_6

    const-string v0, "?"

    goto :goto_4

    :cond_6
    const-string v0, "\u25cf"

    :goto_4
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 761
    if-nez v2, :cond_7

    move v0, v3

    goto :goto_5

    :cond_7
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_8

    const v0, -0xbc3188

    goto :goto_5

    :cond_8
    const v0, -0x70706a

    :goto_5
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_6

    .line 762
    :cond_9
    instance-of v0, p2, Landroid/view/ViewGroup;

    if-eqz v0, :cond_a

    invoke-direct {p0, p2, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->refreshGlyphTree(Landroid/view/View;Ljava/lang/Boolean;)V

    .line 757
    :cond_a
    :goto_6
    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    .line 764
    :cond_b
    return-void

    .line 742
    :cond_c
    :goto_7
    return-void
.end method

.method private res(Ljava/lang/String;)I
    .locals 3

    .line 104
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private resetBlock(IIII)V
    .locals 6

    .line 628
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 629
    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 630
    sget-object v2, Lcom/jmgo/setting/recovery/DashboardCustomizer;->DEFAULT_TOP:[Ljava/lang/String;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    array-length v4, v4

    invoke-static {v2, v1, v3, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 631
    nop

    :goto_0
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "a_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 632
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->renderUpper()V

    goto :goto_3

    .line 634
    :cond_1
    move v2, v1

    :goto_1
    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_2

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "metric:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 635
    :cond_2
    nop

    :goto_2
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "b_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 636
    :cond_3
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->owner:Lcom/jmgo/setting/recovery/DashboardTelemetry;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->setupTelemetryCards()V

    .line 638
    :goto_3
    invoke-direct {p0, p2, p3, p4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->restoreFocus(III)V

    .line 639
    if-nez p1, :cond_4

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s67:Ljava/lang/String;

    invoke-static/range {p2 .. p2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_4

    :cond_4
    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s68:Ljava/lang/String;

    invoke-static/range {p2 .. p2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_4
    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->notifyUser(Ljava/lang/String;)V

    .line 640
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "RESET_DEFAULT block="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "JMGO_DASH_V75"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 641
    return-void
.end method

.method private restoreFocus(III)V
    .locals 5

    .line 385
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moving:Z

    if-eqz v0, :cond_0

    goto/16 :goto_5

    .line 386
    :cond_0
    nop

    .line 387
    const/4 v0, 0x0

    if-nez p1, :cond_3

    .line 388
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v3, v2}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, p2, :cond_1

    goto :goto_2

    :cond_2
    move-object v2, v0

    goto :goto_2

    .line 390
    :cond_3
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v2, v0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 391
    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v4, v3}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-eq v4, p2, :cond_4

    goto :goto_0

    .line 392
    :cond_4
    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerHalves:Ljava/util/IdentityHashMap;

    invoke-virtual {v4, v3}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 393
    if-eq v4, p3, :cond_7

    if-gez p3, :cond_5

    if-gez v4, :cond_5

    goto :goto_1

    .line 394
    :cond_5
    if-nez v2, :cond_6

    move-object v2, v3

    .line 395
    :cond_6
    goto :goto_0

    .line 393
    :cond_7
    :goto_1
    move-object v2, v3

    .line 397
    :cond_8
    :goto_2
    if-nez v2, :cond_9

    return-void

    .line 400
    :cond_9
    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    move-result v1

    .line 401
    if-eqz v1, :cond_a

    .line 402
    const/4 v0, -0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingArea:I

    .line 403
    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->vacant(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {v2, v0}, Landroid/view/View;->setAlpha(F)V

    goto :goto_4

    .line 407
    :cond_a
    iput p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingArea:I

    iput p2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingSlot:I

    iput p3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingHalf:I

    .line 408
    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dialog:Landroid/app/Dialog;

    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-nez v3, :cond_b

    goto :goto_3

    :cond_b
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 409
    :goto_3
    if-eqz v0, :cond_c

    new-instance v3, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda2;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 416
    :cond_c
    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FOCUS_RESTORED_SYNC area="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " slot="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " half="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " requested="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " actual="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 417
    invoke-virtual {v2}, Landroid/view/View;->hasFocus()Z

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 416
    const-string p2, "JMGO_DASH_V75"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    return-void

    .line 385
    :cond_d
    :goto_5
    return-void
.end method

.method private save(I)V
    .locals 3

    .line 420
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 421
    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 422
    nop

    :goto_0
    const/16 p1, 0x8

    if-ge v1, p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "a_"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 423
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->renderUpper()V

    goto :goto_2

    .line 425
    :cond_1
    nop

    :goto_1
    const/4 p1, 0x6

    if-ge v1, p1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "b_"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 426
    :cond_2
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->owner:Lcom/jmgo/setting/recovery/DashboardTelemetry;

    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->setupTelemetryCards()V

    .line 428
    :goto_2
    return-void
.end method

.method private setBottom(ILjava/lang/String;)V
    .locals 4

    .line 438
    const-string v0, "metric:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move v0, v1

    :goto_0
    const/4 v2, 0x6

    if-ge v0, v2, :cond_1

    .line 439
    if-eq v0, p1, :cond_0

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v3, v3, p1

    aput-object v3, v2, v0

    goto :goto_1

    .line 438
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 441
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->validBottom(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, p1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->save(I)V

    .line 442
    const/4 v2, -0x1

    invoke-direct {p0, v0, p1, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->restoreFocus(III)V

    .line 443
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BLOCK_B_SET slot="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " kind="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    aget-object p2, p2, v1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "JMGO_DASH_V75"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    return-void
.end method

.method private setTop(ILjava/lang/String;)V
    .locals 4

    .line 430
    const-string v0, "stock:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move v0, v1

    :goto_0
    const/16 v2, 0x8

    if-ge v0, v2, :cond_1

    .line 431
    if-eq v0, p1, :cond_0

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aget-object v3, v3, p1

    aput-object v3, v2, v0

    goto :goto_1

    .line 430
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 433
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aput-object p2, v0, p1

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->save(I)V

    .line 434
    const/4 v0, -0x1

    invoke-direct {p0, v1, p1, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->restoreFocus(III)V

    .line 435
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BLOCK_A_SET slot="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " kind="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    aget-object p2, p2, v1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "JMGO_DASH_V75"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    return-void
.end method

.method private shortcut(Ljava/lang/String;Z)Landroid/view/View;
    .locals 7

    .line 319
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 320
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 321
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 322
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->labelFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 323
    const/4 v1, 0x0

    const v3, 0x1bffffff

    const/high16 v4, 0x40000000    # 2.0f

    if-eqz p2, :cond_1

    .line 324
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-direct {p2, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 325
    const-string v2, "selector_gird_card_item_normal"

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->res(Ljava/lang/String;)I

    move-result v2

    .line 326
    if-lez v2, :cond_0

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    goto :goto_0

    :cond_0
    const/16 v2, 0xc

    invoke-direct {p0, v3, v1, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bg(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 327
    :goto_0
    const/16 v1, 0x1a

    invoke-direct {p0, p2, p1, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->addIcon(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 328
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42500000    # 52.0f

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 329
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42580000    # 54.0f

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v1

    const/high16 v2, 0x42000000    # 32.0f

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v1

    iput v1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 330
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->labelFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x4109999a    # 8.6f

    const v3, -0x20221c

    invoke-direct {p0, v1, v2, v3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    goto :goto_1

    .line 332
    :cond_1
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v6

    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result p2

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v4

    invoke-virtual {v0, v5, v6, p2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 333
    const/16 p2, 0x8

    invoke-direct {p0, v3, v1, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bg(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 334
    invoke-direct {p0, v0, p1, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->addIcon(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 335
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->labelFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/high16 v1, 0x41000000    # 8.0f

    const v2, -0x21221d

    invoke-direct {p0, p2, v1, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p2

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 337
    :goto_1
    new-instance p2, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0, p1, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda3;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;Ljava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 338
    return-object v0
.end method

.method private showMenu(III)V
    .locals 17

    .line 831
    move-object/from16 v7, p0

    move/from16 v8, p1

    move/from16 v9, p2

    move/from16 v10, p3

    if-nez v8, :cond_0

    iget-object v0, v7, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aget-object v0, v0, v9

    goto :goto_0

    :cond_0
    iget-object v0, v7, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v0, v0, v9

    .line 832
    :goto_0
    const/4 v11, -0x1

    if-ltz v10, :cond_1

    const-string v1, "pair:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 833
    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\|"

    invoke-virtual {v0, v1, v11}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v10

    .line 834
    :cond_1
    const-string v1, "empty"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v12, 0x1

    if-eqz v1, :cond_3

    .line 835
    if-ne v8, v12, :cond_2

    if-ltz v10, :cond_2

    invoke-direct {v7, v9, v10}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->choosePair(II)V

    goto :goto_1

    :cond_2
    invoke-direct/range {p0 .. p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->choose(II)V

    .line 836
    :goto_1
    return-void

    .line 838
    :cond_3
    invoke-direct {v7, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->labelFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 839
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LONG_OK area="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " slot="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " half="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " value="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JMGO_DASH_V75"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 841
    new-instance v13, Landroid/app/Dialog;

    iget-object v1, v7, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-direct {v13, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 842
    invoke-virtual {v13, v12}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 843
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v1, v7, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 844
    invoke-virtual {v14, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 845
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {v7, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {v7, v3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v3

    invoke-direct {v7, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v4

    invoke-direct {v7, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v1

    invoke-virtual {v14, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 846
    iget-object v1, v7, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayPanel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 847
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v8, :cond_4

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s69:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_4
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s70:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41800000    # 16.0f

    const v2, -0x11110f

    invoke-direct {v7, v0, v1, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 848
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 849
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42280000    # 42.0f

    invoke-direct {v7, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v2

    invoke-direct {v1, v11, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 850
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s71:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s72:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s73:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s74:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v15

    .line 851
    const/4 v6, 0x0

    move v5, v6

    :goto_3
    const/4 v0, 0x4

    if-ge v5, v0, :cond_6

    .line 852
    nop

    .line 853
    aget-object v0, v15, v5

    const/high16 v1, 0x41500000    # 13.0f

    const v2, -0xe0e0d

    invoke-direct {v7, v0, v1, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    .line 854
    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setClickable(Z)V

    .line 855
    iget-object v0, v7, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-static {v0, v6, v6}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 856
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42400000    # 48.0f

    invoke-direct {v7, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v1

    invoke-direct {v0, v11, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 857
    const/high16 v1, 0x40e00000    # 7.0f

    invoke-direct {v7, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 858
    invoke-virtual {v14, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 859
    new-instance v0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda6;

    invoke-direct {v0, v7, v4}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda6;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;Landroid/widget/TextView;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 861
    new-instance v3, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda7;

    move-object v0, v3

    move-object/from16 v1, p0

    move-object v2, v13

    move-object v11, v3

    move v3, v5

    move-object v12, v4

    move/from16 v4, p1

    move/from16 v16, v5

    move/from16 v5, p2

    move v8, v6

    move/from16 v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda7;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;Landroid/app/Dialog;IIII)V

    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 871
    if-nez v16, :cond_5

    invoke-static {v12}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda8;

    invoke-direct {v0, v12}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda8;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    .line 851
    :cond_5
    add-int/lit8 v5, v16, 0x1

    move v6, v8

    const/4 v11, -0x1

    const/4 v12, 0x1

    move/from16 v8, p1

    goto :goto_3

    .line 873
    :cond_6
    move v8, v6

    invoke-virtual {v13, v14}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 874
    invoke-virtual {v13}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 875
    if-eqz v0, :cond_7

    .line 876
    const/16 v1, 0x7f6

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    .line 877
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v8}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 880
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 881
    new-instance v3, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda9;

    invoke-direct {v3, v1, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda9;-><init>(J)V

    invoke-virtual {v13, v3}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 889
    invoke-virtual {v13}, Landroid/app/Dialog;->show()V

    .line 890
    if-eqz v0, :cond_8

    const/high16 v1, 0x43960000    # 300.0f

    invoke-direct {v7, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v1

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 891
    :cond_8
    return-void
.end method

.method private showMenuFor(Landroid/view/View;)V
    .locals 3

    .line 826
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-static {p1, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->descendant(Landroid/view/View;Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {p1, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->showMenu(III)V

    return-void

    .line 827
    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-static {p1, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->descendant(Landroid/view/View;Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 828
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    invoke-virtual {p1, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerHalves:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    invoke-direct {p0, v1, p1, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->showMenu(III)V

    return-void

    .line 829
    :cond_3
    return-void
.end method

.method private showPicker(III)V
    .locals 9

    .line 643
    if-nez p1, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aget-object v0, v0, p2

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v0, v0, p2

    .line 644
    :goto_0
    const-string v1, "app:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    .line 645
    nop

    .line 646
    if-ltz p3, :cond_1

    const-string v3, "pair:"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 647
    const/4 v2, 0x5

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\\|"

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 648
    aget-object v0, v0, p3

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    move v4, v2

    goto :goto_1

    .line 650
    :cond_1
    move v4, v2

    :goto_1
    const/4 v1, 0x4

    if-eqz v4, :cond_2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    goto/16 :goto_3

    .line 651
    :cond_2
    const-string v2, "metric:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "__dash.metric."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    goto/16 :goto_3

    .line 652
    :cond_3
    const-string v2, "stock:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x6

    if-eqz v2, :cond_9

    .line 653
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 654
    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v0, "__oem.projection.autofocus__"

    goto :goto_2

    .line 655
    :cond_4
    const-string v1, "2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v0, "__oem.projection.auto_keystone__"

    goto :goto_2

    .line 656
    :cond_5
    const-string v1, "4"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v0, "__oem.jmgo.temp__"

    goto :goto_2

    .line 657
    :cond_6
    const-string v1, "5"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v0, "__oem.projection.manual_focus__"

    goto :goto_2

    .line 658
    :cond_7
    const-string v1, "6"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v0, "__oem.projection.manual_keystone__"

    goto :goto_2

    .line 659
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "__dash.stock."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 660
    :goto_2
    move-object v3, v0

    goto/16 :goto_3

    .line 661
    :cond_9
    const-string v2, "oem:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const-string v5, "__"

    if-eqz v2, :cond_a

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "__oem."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    goto/16 :goto_3

    .line 662
    :cond_a
    const-string v1, "quick:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 663
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 664
    const-string v1, "OPEN_FULL"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v0, "__quick.settings_full__"

    move-object v3, v0

    goto :goto_3

    .line 665
    :cond_b
    const-string v1, "OPEN_COMPACT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    const-string v0, "__quick.settings_compact__"

    move-object v3, v0

    goto :goto_3

    .line 666
    :cond_c
    const-string v1, "AIRMOUSE_TOGGLE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    const-string v0, "__quick.airmouse__"

    move-object v3, v0

    goto :goto_3

    .line 667
    :cond_d
    const-string v1, "OPEN_RECENTS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    const-string v0, "__oem.quick.recents__"

    move-object v3, v0

    goto :goto_3

    .line 668
    :cond_e
    const-string v1, "OPEN_PHONE_TRANSFER"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const-string v0, "__oem.quick.phone_transfer__"

    move-object v3, v0

    goto :goto_3

    .line 669
    :cond_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "__quick."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    goto :goto_3

    .line 662
    :cond_10
    const-string v0, "__quick.none__"

    move-object v3, v0

    .line 671
    :goto_3
    const/4 v0, 0x1

    if-ne p1, v0, :cond_11

    if-gez p3, :cond_11

    goto :goto_4

    :cond_11
    const/4 v0, 0x0

    :goto_4
    move v5, v0

    .line 672
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    if-nez p1, :cond_12

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s69:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :cond_12
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s70:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_5
    move-object v2, v0

    .line 673
    invoke-direct {p0, p1, p2, p3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->occupied(III)Ljava/util/Set;

    move-result-object v6

    new-instance v7, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda11;

    invoke-direct {v7, p0, p1, p2, p3}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda11;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;III)V

    new-instance v8, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda12;

    invoke-direct {v8, p0, p1, p2, p3}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda12;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;III)V

    .line 672
    invoke-static/range {v1 .. v8}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showDashboard(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLjava/util/Set;Lcom/jmgo/setting/recovery/RemoteCompactPicker$ResetBlock;Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;)Z

    move-result v0

    .line 695
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PICKER area="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " slot="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " half="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " shown="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "JMGO_DASH_V75"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 696
    return-void
.end method

.method private startMove(III)V
    .locals 2

    .line 456
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moving:Z

    .line 457
    iput p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveArea:I

    iput p2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveSourceSlot:I

    iput p3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveSourceHalf:I

    .line 458
    iput p2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorSlot:I

    iput p3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveCursorHalf:I

    .line 459
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MOVE_BEGIN area="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " source="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " half="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "JMGO_DASH_V75"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s75:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->notifyUser(Ljava/lang/String;)V

    .line 462
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->moveHighlight()V

    .line 463
    return-void
.end method

.method private txt(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 2

    .line 111
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 112
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 113
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/4 p1, 0x2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 114
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    return-object v0
.end method

.method private upperViewAt(I)Landroid/view/View;
    .locals 3

    .line 181
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v2, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, p1, :cond_0

    return-object v1

    .line 182
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private vacant(Landroid/view/View;)Z
    .locals 2

    .line 237
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 238
    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aget-object p1, p1, v0

    const-string v0, "empty"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 239
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 240
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerHalves:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->halfEmpty(II)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private validBottom(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 128
    if-eqz p1, :cond_0

    const-string v0, "metric:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 129
    const/4 v0, 0x7

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-ltz v0, :cond_0

    const/4 v1, 0x6

    if-ge v0, v1, :cond_0

    return-object p1

    :catch_0
    move-exception v0

    .line 131
    :cond_0
    const-string v0, "empty"

    if-eqz p1, :cond_2

    const-string v1, "pair:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 132
    const/4 v1, 0x5

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\|"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 133
    array-length v2, v1

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    const/4 v2, 0x0

    aget-object v3, v1, v2

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->validTop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aget-object v4, v1, v2

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    aget-object v4, v1, v3

    .line 134
    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->validTop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aget-object v5, v1, v3

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 135
    aget-object v2, v1, v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    aget-object v1, v1, v3

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    .line 136
    :cond_1
    return-object p1

    .line 139
    :cond_2
    return-object v0
.end method

.method private validTop(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 117
    const-string v0, "empty"

    if-nez p1, :cond_0

    return-object v0

    .line 118
    :cond_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object p1

    .line 119
    :cond_1
    const-string v1, "stock:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x6

    if-eqz v1, :cond_2

    .line 120
    :try_start_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x1

    if-lt v1, v3, :cond_2

    const/16 v3, 0x8

    if-gt v1, v3, :cond_2

    return-object p1

    :catch_0
    move-exception v1

    .line 122
    :cond_2
    const-string v1, "quick:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "[A-Z_]+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    return-object p1

    .line 123
    :cond_3
    const-string v1, "oem:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x4

    if-eqz v1, :cond_4

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->get(Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    if-eqz v1, :cond_4

    return-object p1

    .line 124
    :cond_4
    const-string v1, "app:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "[A-Za-z_][A-Za-z0-9_.]+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    return-object p1

    .line 125
    :cond_5
    return-object v0
.end method


# virtual methods
.method public addBlockNames()V
    .locals 3

    .line 261
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dialog:Landroid/app/Dialog;

    const-string v1, "dash_content_root"

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->id(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 262
    instance-of v1, v0, Landroid/widget/RelativeLayout;

    if-nez v1, :cond_0

    return-void

    .line 263
    :cond_0
    check-cast v0, Landroid/widget/RelativeLayout;

    .line 264
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s76:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x48

    invoke-direct {p0, v0, v1, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->blockName(Landroid/widget/RelativeLayout;Ljava/lang/String;I)V

    .line 265
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s77:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x133

    invoke-direct {p0, v0, v1, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->blockName(Landroid/widget/RelativeLayout;Ljava/lang/String;I)V

    .line 266
    return-void
.end method

.method public clearLower()V
    .locals 1

    .line 231
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->clear()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerHalves:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->clear()V

    return-void
.end method

.method synthetic lambda$execute$12$com-jmgo-setting-recovery-DashboardCustomizer()V
    .locals 0

    .line 781
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->refreshOemTiles()V

    return-void
.end method

.method synthetic lambda$handleKey$16$com-jmgo-setting-recovery-DashboardCustomizer(III)V
    .locals 6

    .line 929
    iget-wide v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pressedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->holdTriggered:Z

    if-nez v0, :cond_1

    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldArea:I

    if-ne v0, p1, :cond_1

    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldSlot:I

    if-eq v0, p2, :cond_0

    goto :goto_0

    .line 930
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->holdTriggered:Z

    .line 931
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LONG_OK_TIMER area="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO_DASH_V75"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 935
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v4, 0x384

    add-long/2addr v0, v4

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->suppressRetriggerUntil:J

    .line 936
    invoke-direct {p0, p1, p2, p3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->showMenu(III)V

    .line 937
    iput-wide v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pressedAt:J

    const/4 p1, -0x1

    iput p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldArea:I

    iput p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldSlot:I

    iput p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->heldHalf:I

    .line 938
    return-void

    .line 929
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$makeFocusable$3$com-jmgo-setting-recovery-DashboardCustomizer(Landroid/view/View;)Z
    .locals 0

    .line 244
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->showMenuFor(Landroid/view/View;)V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$makeFocusable$4$com-jmgo-setting-recovery-DashboardCustomizer(Landroid/view/View;Z)V
    .locals 2

    .line 248
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->vacant(Landroid/view/View;)Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_1

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_1

    .line 249
    :cond_1
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 251
    :goto_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p1}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 252
    const/16 v0, 0xc

    if-eqz p2, :cond_2

    const p2, 0x253a4e72

    const v1, -0x3a2714

    invoke-direct {p0, p2, v1, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bg(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    goto :goto_2

    .line 253
    :cond_2
    const p2, 0xdffffff

    invoke-direct {p0, p2, v1, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bg(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    .line 252
    :goto_2
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_4

    .line 254
    :cond_3
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p1}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 255
    const/16 v0, 0x9

    if-eqz p2, :cond_4

    const p2, 0x263a4e72

    const v1, -0x261a0d

    invoke-direct {p0, p2, v1, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bg(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    goto :goto_3

    .line 256
    :cond_4
    invoke-direct {p0, v1, v1, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bg(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    .line 255
    :goto_3
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 258
    :cond_5
    :goto_4
    return-void
.end method

.method synthetic lambda$makeLowerCell$6$com-jmgo-setting-recovery-DashboardCustomizer(ILandroid/view/View;)V
    .locals 0

    .line 365
    const/4 p2, 0x1

    invoke-direct {p0, p2, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->choose(II)V

    return-void
.end method

.method synthetic lambda$makeLowerCell$7$com-jmgo-setting-recovery-DashboardCustomizer(Ljava/lang/String;IILandroid/view/View;)V
    .locals 0

    .line 373
    const-string p4, "empty"

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_0

    invoke-direct {p0, p2, p3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->choosePair(II)V

    goto :goto_0

    .line 374
    :cond_0
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->execute(Ljava/lang/String;)V

    .line 375
    :goto_0
    return-void
.end method

.method synthetic lambda$makeLowerCell$8$com-jmgo-setting-recovery-DashboardCustomizer(IILandroid/view/View;)Z
    .locals 0

    .line 376
    const/4 p3, 0x1

    invoke-direct {p0, p3, p1, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->showMenu(III)V

    return p3
.end method

.method synthetic lambda$new$0$com-jmgo-setting-recovery-DashboardCustomizer(Z)V
    .locals 3

    .line 95
    if-eqz p1, :cond_0

    iget p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingArea:I

    if-ltz p1, :cond_0

    .line 96
    iget p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingArea:I

    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingSlot:I

    iget v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingHalf:I

    .line 97
    const/4 v2, -0x1

    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingArea:I

    .line 98
    invoke-direct {p0, p1, v0, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->restoreFocus(III)V

    .line 100
    :cond_0
    return-void
.end method

.method synthetic lambda$registerLower$2$com-jmgo-setting-recovery-DashboardCustomizer(ILandroid/view/View;)V
    .locals 0

    .line 227
    const/4 p2, 0x1

    invoke-direct {p0, p2, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->choose(II)V

    return-void
.end method

.method synthetic lambda$renderUpper$1$com-jmgo-setting-recovery-DashboardCustomizer(Landroid/view/View;)Z
    .locals 0

    .line 170
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->showMenuFor(Landroid/view/View;)V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$restoreFocus$9$com-jmgo-setting-recovery-DashboardCustomizer(Landroid/view/View;)V
    .locals 3

    .line 410
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingArea:I

    if-ltz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->hasWindowFocus()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 411
    iget p1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingArea:I

    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingSlot:I

    iget v1, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingHalf:I

    .line 412
    const/4 v2, -0x1

    iput v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pendingArea:I

    invoke-direct {p0, p1, v0, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->restoreFocus(III)V

    .line 414
    :cond_0
    return-void
.end method

.method synthetic lambda$shortcut$5$com-jmgo-setting-recovery-DashboardCustomizer(Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 0

    .line 337
    const-string p3, "empty"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p1, 0x0

    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->findUpper(Landroid/view/View;)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->choose(II)V

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->execute(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$showMenu$13$com-jmgo-setting-recovery-DashboardCustomizer(Landroid/widget/TextView;Landroid/view/View;Z)V
    .locals 1

    .line 859
    iget-object p2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    .line 860
    const/4 v0, 0x0

    invoke-static {p2, p3, v0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 859
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method synthetic lambda$showMenu$14$com-jmgo-setting-recovery-DashboardCustomizer(Landroid/app/Dialog;IIIILandroid/view/View;)V
    .locals 0

    .line 862
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 863
    if-nez p2, :cond_2

    .line 864
    const-string p1, "empty"

    if-nez p3, :cond_0

    invoke-direct {p0, p4, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->setTop(ILjava/lang/String;)V

    goto :goto_0

    .line 865
    :cond_0
    if-ltz p5, :cond_1

    invoke-direct {p0, p4, p5, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->changeHalf(IILjava/lang/String;)V

    goto :goto_0

    .line 866
    :cond_1
    invoke-direct {p0, p4, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->setBottom(ILjava/lang/String;)V

    goto :goto_0

    .line 867
    :cond_2
    const/4 p1, 0x1

    if-ne p2, p1, :cond_4

    .line 868
    if-ne p3, p1, :cond_3

    if-ltz p5, :cond_3

    invoke-direct {p0, p4, p5}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->choosePair(II)V

    goto :goto_0

    :cond_3
    invoke-direct {p0, p3, p4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->choose(II)V

    goto :goto_0

    .line 869
    :cond_4
    const/4 p1, 0x2

    if-ne p2, p1, :cond_5

    invoke-direct {p0, p3, p4, p5}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->startMove(III)V

    .line 870
    :cond_5
    :goto_0
    return-void
.end method

.method synthetic lambda$showPicker$10$com-jmgo-setting-recovery-DashboardCustomizer(IIII)V
    .locals 0

    .line 674
    invoke-direct {p0, p4, p1, p2, p3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->resetBlock(IIII)V

    return-void
.end method

.method synthetic lambda$showPicker$11$com-jmgo-setting-recovery-DashboardCustomizer(IIILjava/lang/String;)Z
    .locals 5

    .line 675
    invoke-direct {p0, p4, p1, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->decode(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p4

    .line 676
    const/4 v0, 0x0

    if-nez p4, :cond_0

    return v0

    .line 677
    :cond_0
    const/4 v1, 0x1

    if-nez p1, :cond_1

    invoke-direct {p0, p2, p4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->setTop(ILjava/lang/String;)V

    return v1

    .line 678
    :cond_1
    const-string p1, "empty"

    if-ltz p3, :cond_2

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 679
    invoke-direct {p0, p2, p3, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->changeHalf(IILjava/lang/String;)V

    return v1

    .line 681
    :cond_2
    const-string v2, "metric:"

    if-ltz p3, :cond_3

    invoke-virtual {p4, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    return v0

    .line 682
    :cond_3
    invoke-virtual {p4, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_1

    .line 685
    :cond_4
    const-string p1, "pair:"

    if-ltz p3, :cond_5

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v2, v2, p2

    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 686
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v2, v2, p2

    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\\|"

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    .line 687
    aput-object p4, v2, p3

    .line 688
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    aget-object p4, v2, v0

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p4, "|"

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    aget-object p4, v2, v1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->setBottom(ILjava/lang/String;)V

    .line 689
    invoke-direct {p0, v1, p2, p3}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->restoreFocus(III)V

    .line 690
    goto :goto_0

    .line 691
    :cond_5
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "|empty"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->setBottom(ILjava/lang/String;)V

    .line 693
    :goto_0
    return v1

    .line 683
    :cond_6
    :goto_1
    invoke-direct {p0, p2, p4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->setBottom(ILjava/lang/String;)V

    return v1
.end method

.method public lowerAt(I)Ljava/lang/String;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public makeLowerCell(Ljava/lang/String;I)Landroid/view/View;
    .locals 7

    .line 362
    const-string v0, "empty"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 363
    const/high16 p1, 0x41b80000    # 23.0f

    const v0, -0x342c20

    const-string v2, "+"

    invoke-direct {p0, v2, p1, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 364
    const v0, 0x1bffffff

    const/16 v2, 0xc

    invoke-direct {p0, v0, v1, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bg(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 365
    new-instance v0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda14;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;I)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1

    .line 367
    :cond_0
    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\\|"

    const/4 v2, -0x1

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    .line 368
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x11

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 369
    move v3, v1

    :goto_0
    const/4 v4, 0x2

    if-ge v3, v4, :cond_2

    .line 370
    aget-object v4, p1, v3

    .line 371
    invoke-direct {p0, v4, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->shortcut(Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v5

    .line 372
    new-instance v6, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda15;

    invoke-direct {v6, p0, v4, p2, v3}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda15;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;Ljava/lang/String;II)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 376
    new-instance v4, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda16;

    invoke-direct {v4, p0, p2, v3}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda16;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;II)V

    invoke-virtual {v5, v4}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 377
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 378
    if-eqz v3, :cond_1

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {p0, v6}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 379
    :cond_1
    invoke-virtual {v0, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 369
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 381
    :cond_2
    return-object v0
.end method

.method refreshOemTiles()V
    .locals 6

    .line 730
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v3, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aget-object v2, v2, v3

    invoke-direct {p0, v1, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->refreshToggle(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_0

    .line 731
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 732
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v2, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerHalves:Ljava/util/IdentityHashMap;

    invoke-virtual {v3, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 733
    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v2, v4, v2

    .line 734
    if-ltz v3, :cond_1

    const-string v4, "pair:"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 735
    const/4 v4, 0x5

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "\\|"

    const/4 v5, -0x1

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v3

    .line 736
    :cond_1
    invoke-direct {p0, v1, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->refreshToggle(Landroid/view/View;Ljava/lang/String;)V

    .line 737
    goto :goto_1

    .line 738
    :cond_2
    return-void
.end method

.method public registerLower(Landroid/view/View;I)V
    .locals 5

    .line 213
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v0, v0, p2

    const-string v1, "pair:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 214
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 215
    check-cast p1, Landroid/view/ViewGroup;

    .line 216
    nop

    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 217
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 218
    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerHalves:Ljava/util/IdentityHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->makeFocusable(Landroid/view/View;)V

    .line 220
    invoke-direct {p0, p2, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->halfEmpty(II)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Landroid/view/View;->hasFocus()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    .line 216
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 222
    :cond_1
    goto :goto_1

    .line 223
    :cond_2
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerViews:Ljava/util/IdentityHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerHalves:Ljava/util/IdentityHashMap;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->makeFocusable(Landroid/view/View;)V

    .line 225
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->bottom:[Ljava/lang/String;

    aget-object v0, v0, p2

    const-string v2, "empty"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 226
    invoke-virtual {p1}, Landroid/view/View;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_3

    const/high16 v1, 0x3f800000    # 1.0f

    :cond_3
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 227
    new-instance v0, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 230
    :cond_4
    :goto_1
    return-void
.end method

.method public renderUpper()V
    .locals 14

    .line 143
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperGrid:Landroid/widget/GridLayout;

    if-nez v0, :cond_0

    return-void

    .line 144
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->clear()V

    .line 148
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperGrid:Landroid/widget/GridLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/GridLayout;->setFocusable(Z)V

    .line 149
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperGrid:Landroid/widget/GridLayout;

    invoke-virtual {v0, v1}, Landroid/widget/GridLayout;->setFocusableInTouchMode(Z)V

    .line 150
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperGrid:Landroid/widget/GridLayout;

    invoke-virtual {v0}, Landroid/widget/GridLayout;->removeAllViews()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperGrid:Landroid/widget/GridLayout;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/widget/GridLayout;->setColumnCount(I)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperGrid:Landroid/widget/GridLayout;

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Landroid/widget/GridLayout;->setRowCount(I)V

    .line 151
    move v0, v1

    :goto_0
    const/16 v3, 0x8

    const/4 v4, 0x3

    if-ge v0, v3, :cond_a

    .line 152
    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->top:[Ljava/lang/String;

    aget-object v3, v3, v0

    .line 153
    const-string v5, "stock:"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_1

    iget-object v6, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->nativeTiles:[Landroid/view/View;

    const/4 v8, 0x6

    invoke-virtual {v3, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    aget-object v6, v6, v8

    goto :goto_1

    :cond_1
    invoke-direct {p0, v3, v7}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->shortcut(Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v6

    .line 154
    :goto_1
    const-string v8, "empty"

    if-nez v6, :cond_2

    invoke-direct {p0, v8, v7}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->shortcut(Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v6

    .line 155
    :cond_2
    const/4 v9, 0x0

    if-lt v0, v2, :cond_3

    const/high16 v10, 0x41880000    # 17.0f

    invoke-direct {p0, v10}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v10

    neg-int v10, v10

    int-to-float v10, v10

    goto :goto_2

    :cond_3
    move v10, v9

    :goto_2
    invoke-virtual {v6, v10}, Landroid/view/View;->setTranslationY(F)V

    .line 156
    new-instance v10, Landroid/widget/GridLayout$LayoutParams;

    div-int/lit8 v11, v0, 0x4

    invoke-static {v11}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v11

    rem-int/lit8 v12, v0, 0x4

    invoke-static {v12}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v13

    invoke-direct {v10, v11, v13}, Landroid/widget/GridLayout$LayoutParams;-><init>(Landroid/widget/GridLayout$Spec;Landroid/widget/GridLayout$Spec;)V

    .line 157
    const/4 v11, -0x2

    iput v11, v10, Landroid/widget/GridLayout$LayoutParams;->width:I

    iput v11, v10, Landroid/widget/GridLayout$LayoutParams;->height:I

    if-eq v12, v4, :cond_4

    const/high16 v4, 0x41a80000    # 21.0f

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v4

    iput v4, v10, Landroid/widget/GridLayout$LayoutParams;->rightMargin:I

    .line 158
    :cond_4
    if-ge v0, v2, :cond_5

    const/high16 v4, 0x41980000    # 19.0f

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dp(F)I

    move-result v4

    iput v4, v10, Landroid/widget/GridLayout$LayoutParams;->bottomMargin:I

    .line 159
    :cond_5
    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperGrid:Landroid/widget/GridLayout;

    invoke-virtual {v4, v6, v10}, Landroid/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViews:Ljava/util/IdentityHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v4, v6, v10}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 164
    invoke-virtual {v6, v7}, Landroid/view/View;->setFocusable(Z)V

    .line 165
    invoke-virtual {v6, v1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 169
    :cond_6
    invoke-virtual {v6}, Landroid/view/View;->getId()I

    move-result v4

    const/4 v7, -0x1

    if-ne v4, v7, :cond_7

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v4

    invoke-virtual {v6, v4}, Landroid/view/View;->setId(I)V

    .line 170
    :cond_7
    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    new-instance v4, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/DashboardCustomizer;)V

    invoke-virtual {v6, v4}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_3

    .line 171
    :cond_8
    invoke-direct {p0, v6}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->makeFocusable(Landroid/view/View;)V

    .line 172
    :goto_3
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v6}, Landroid/view/View;->hasFocus()Z

    move-result v3

    if-nez v3, :cond_9

    invoke-virtual {v6, v9}, Landroid/view/View;->setAlpha(F)V

    .line 151
    :cond_9
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 176
    :cond_a
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->dialog:Landroid/app/Dialog;

    const-string v1, "title_setting"

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->id(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 177
    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->upperViewAt(I)Landroid/view/View;

    move-result-object v1

    .line 178
    if-eqz v0, :cond_b

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 179
    :cond_b
    return-void
.end method

.method unifiedDecode(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 903
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->decode(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method unifiedExecute(Ljava/lang/String;)V
    .locals 0

    .line 904
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->execute(Ljava/lang/String;)V

    return-void
.end method

.method unifiedLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 901
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->labelFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method unifiedNativeTile(I)Landroid/view/View;
    .locals 1

    .line 900
    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const/16 v0, 0x8

    if-gt p1, v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardCustomizer;->nativeTiles:[Landroid/view/View;

    aget-object p1, v0, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method unifiedPickerId(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 902
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->pickerId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method unifiedRefreshTile(Landroid/view/View;Ljava/lang/String;)V
    .locals 0

    .line 905
    invoke-direct {p0, p1, p2}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->refreshToggle(Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method
