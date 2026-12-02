.class public final Lcom/jmgo/setting/recovery/DashboardTelemetry;
.super Ljava/lang/Object;
.source "DashboardTelemetry.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field static final CONNECTED_GREEN:I = -0xab237e

.field private static final NAMES:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "JmgoDashboardV34"

.field private static final TEMP_PKG:Ljava/lang/String; = "com.jmgo.jmgotemp"


# instance fields
.field private acquired:Z

.field private btIcon:Landroid/widget/ImageView;

.field private closed:Z

.field private final context:Landroid/content/Context;

.field private customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;

.field private final details:[Landroid/widget/TextView;

.field private final dialog:Landroid/app/Dialog;

.field private final displayedInts:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final extras:[Landroid/widget/TextView;

.field private firstFanStallMs:J

.field private final handler:Landroid/os/Handler;

.field private lastHealthReason:Ljava/lang/String;

.field private latest:Ljava/lang/reflect/Method;

.field private final maxParts:[Landroid/widget/TextView;

.field private monitor:Ljava/lang/Object;

.field private outsideIcon:Lcom/jmgo/setting/recovery/WeatherGlyph;

.field private outsideTemp:Landroid/widget/TextView;

.field private release:Ljava/lang/reflect/Method;

.field private sessionElapsedLabel:Landroid/widget/TextView;

.field private final stockNetworkTiles:[Landroid/view/View;

.field private tickCount:I

.field private unified:Lcom/jmgo/setting/recovery/DashboardUnifiedController;

.field private final values:[Landroid/widget/TextView;

.field private wifiIcon:Landroid/widget/ImageView;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 39
    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s39:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s40:Ljava/lang/String;

    invoke-static/range {v5 .. v5}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s78:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s42:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s79:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s80:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->NAMES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/app/Dialog;)V
    .locals 2

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    const/4 v0, 0x6

    new-array v1, v0, [Landroid/widget/TextView;

    iput-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->values:[Landroid/widget/TextView;

    .line 45
    new-array v1, v0, [Landroid/widget/TextView;

    iput-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->details:[Landroid/widget/TextView;

    .line 46
    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->extras:[Landroid/widget/TextView;

    .line 47
    const/4 v0, 0x4

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->maxParts:[Landroid/widget/TextView;

    .line 49
    const/4 v0, 0x2

    new-array v0, v0, [Landroid/view/View;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->stockNetworkTiles:[Landroid/view/View;

    .line 63
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->handler:Landroid/os/Handler;

    .line 66
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->acquired:Z

    .line 67
    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->closed:Z

    .line 68
    iput v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tickCount:I

    .line 69
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->firstFanStallMs:J

    .line 70
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s81:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->lastHealthReason:Ljava/lang/String;

    .line 72
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->displayedInts:Ljava/util/HashMap;

    .line 78
    iput-object p1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    return-void
.end method

.method public static attach(Landroid/app/Dialog;)V
    .locals 2

    invoke-static {}, Lcom/jmgo/setting/plus/Plus;->isStockLayout()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 75
    :cond_0
    :try_start_0
    new-instance v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;-><init>(Landroid/app/Dialog;)V

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->install()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v0, "JmgoDashboardV34"

    const-string v1, "Panel initialization error, stock panel remains available"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 77
    :goto_0
    return-void
.end method

.method private static colorIfChanged(Landroid/widget/TextView;I)V
    .locals 1

    .line 629
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    if-eq v0, p1, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 630
    :cond_0
    return-void
.end method

.method private compactHeaderContent()V
    .locals 9

    .line 116
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    const-string v1, "title_time"

    const-string v2, "id"

    invoke-direct {p0, v1, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 117
    instance-of v1, v0, Landroid/widget/TextView;

    const-string v3, "sans-serif-medium"

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz v1, :cond_0

    .line 118
    check-cast v0, Landroid/widget/TextView;

    .line 119
    const/high16 v1, 0x41d00000    # 26.0f

    invoke-virtual {v0, v4, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 120
    invoke-static {v3, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 121
    const-string v1, "tnum"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setFontFeatureSettings(Ljava/lang/String;)V

    .line 123
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    const-string v1, "title_date"

    invoke-direct {p0, v1, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 124
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_1

    .line 125
    check-cast v0, Landroid/widget/TextView;

    .line 126
    const v1, 0x41333333    # 11.2f

    invoke-virtual {v0, v4, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 127
    invoke-static {v3, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 129
    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    const-string v1, "title_setting"

    invoke-direct {p0, v1, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 130
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_4

    .line 131
    check-cast v0, Landroid/view/ViewGroup;

    .line 132
    const/high16 v1, 0x41700000    # 15.0f

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v2

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {p0, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v7

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v8

    invoke-direct {p0, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    invoke-virtual {v0, v2, v7, v8, v6}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 133
    move v2, v5

    :goto_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-ge v2, v6, :cond_4

    .line 134
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 135
    instance-of v7, v6, Landroid/widget/TextView;

    if-eqz v7, :cond_2

    .line 136
    check-cast v6, Landroid/widget/TextView;

    .line 137
    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v6, v4, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 138
    invoke-static {v3, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_1

    .line 139
    :cond_2
    instance-of v7, v6, Landroid/widget/ImageView;

    if-eqz v7, :cond_3

    .line 140
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    .line 141
    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 139
    :cond_3
    :goto_1
    nop

    .line 133
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 145
    :cond_4
    return-void
.end method

.method private compactOemTile(Landroid/view/View;)V
    .locals 6

    .line 148
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 149
    :cond_0
    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    .line 150
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    const/high16 v3, 0x42500000    # 52.0f

    if-lez v1, :cond_1

    .line 151
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 152
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 153
    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/high16 v4, 0x42ac0000    # 86.0f

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    :cond_1
    const-string v0, "iconLayout"

    const-string v1, "id"

    invoke-direct {p0, v0, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 156
    if-eqz v0, :cond_2

    .line 157
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    .line 158
    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v3

    iput v3, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v0, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    :cond_2
    const-string v0, "ivIcon"

    invoke-direct {p0, v0, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 161
    if-eqz v0, :cond_3

    .line 162
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 163
    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    :cond_3
    const-string v0, "tvTitle"

    invoke-direct {p0, v0, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 166
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 167
    check-cast p1, Landroid/widget/TextView;

    .line 168
    invoke-virtual {p1}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    const v1, 0x3f6e147b    # 0.93f

    mul-float/2addr v0, v1

    invoke-virtual {p1, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 169
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 170
    const/high16 v1, 0x42580000    # 54.0f

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    :cond_4
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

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

.method private fmt(Ljava/lang/String;D)Ljava/lang/String;
    .locals 7

    .line 643
    invoke-static {p2, p3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {p2, p3}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 647
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->displayedInts:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 649
    if-nez v0, :cond_1

    invoke-static {p2, p3}, Ljava/lang/Math;->round(D)J

    move-result-wide p2

    goto :goto_0

    .line 650
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    long-to-double v1, v1

    const-wide/high16 v3, 0x3fe8000000000000L    # 0.75

    add-double/2addr v1, v3

    cmpl-double v1, p2, v1

    const-wide/high16 v5, 0x3fd0000000000000L    # 0.25

    if-ltz v1, :cond_2

    add-double/2addr p2, v5

    invoke-static {p2, p3}, Ljava/lang/Math;->floor(D)D

    move-result-wide p2

    double-to-long p2, p2

    goto :goto_0

    .line 651
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    long-to-double v1, v1

    sub-double/2addr v1, v3

    cmpg-double v1, p2, v1

    if-gtz v1, :cond_3

    sub-double/2addr p2, v5

    invoke-static {p2, p3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p2

    double-to-long p2, p2

    goto :goto_0

    .line 652
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    .line 653
    :goto_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->displayedInts:Ljava/util/HashMap;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 654
    invoke-static {p2, p3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 644
    :cond_4
    :goto_1
    iget-object p2, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->displayedInts:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 645
    const-string p1, "\u2014"

    return-object p1
.end method

.method private static get(Lorg/json/JSONObject;Ljava/lang/String;)D
    .locals 3

    .line 638
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0, p1, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    :cond_0
    return-wide v0
.end method

.method private indicator(Ljava/lang/String;I)Landroid/widget/ImageView;
    .locals 6

    .line 280
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 281
    const-string v1, "drawable"

    invoke-direct {p0, p1, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_0

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 282
    :cond_0
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 283
    const/high16 p1, 0x40400000    # 3.0f

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 284
    const p1, -0x11aaab

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 285
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setFocusable(Z)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 286
    new-instance p1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 287
    const v1, 0x101009c

    filled-new-array {v1}, [I

    move-result-object v1

    const v2, -0xd7bb9a

    const v3, -0x8d5501

    const/4 v4, 0x6

    invoke-direct {p0, v2, v3, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {p1, v1, v5}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 288
    const v1, 0x10100a7

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-direct {p0, v2, v3, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 289
    const/4 v1, 0x0

    new-array v2, v1, [I

    invoke-direct {p0, v1, v1, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p1, v2, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 290
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 291
    new-instance p1, Lcom/jmgo/setting/recovery/DashboardTelemetry$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p2}, Lcom/jmgo/setting/recovery/DashboardTelemetry$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/DashboardTelemetry;I)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 292
    return-object v0
.end method

.method private install()V
    .locals 3

    .line 94
    const-string v0, "JmgoDashboardV34"

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->replaceCastWithMemc()V

    .line 95
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->reorderUpperButtons()V

    .line 96
    new-instance v1, Lcom/jmgo/setting/recovery/DashboardCustomizer;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    invoke-direct {v1, v2, p0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;-><init>(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/DashboardTelemetry;)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    .line 97
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->setupIndicators()V

    .line 98
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->compactHeaderContent()V

    .line 101
    :try_start_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    invoke-static {v1, p0, v2}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->install(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/DashboardTelemetry;Lcom/jmgo/setting/recovery/DashboardCustomizer;)Lcom/jmgo/setting/recovery/DashboardUnifiedController;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->unified:Lcom/jmgo/setting/recovery/DashboardUnifiedController;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    goto :goto_0

    :catchall_0
    move-exception v1

    const-string v2, "UNIFIED_GRID_FAILED_USING_LEGACY"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->unified:Lcom/jmgo/setting/recovery/DashboardUnifiedController;

    .line 103
    :goto_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->unified:Lcom/jmgo/setting/recovery/DashboardUnifiedController;

    if-nez v1, :cond_0

    .line 104
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    invoke-virtual {v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->renderUpper()V

    .line 105
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->setupTelemetryCards()V

    .line 106
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->setupSessionMaxStrip()V

    .line 107
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    invoke-virtual {v1}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->addBlockNames()V

    .line 109
    :cond_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->ensure(Landroid/content/Context;)V

    .line 110
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->startReadOnlyMonitor()V

    .line 111
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->handler:Landroid/os/Handler;

    invoke-virtual {v1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 112
    const-string v1, "V21 read-only panel, native Wi-Fi and Bluetooth focus and actions, session max strip"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    return-void
.end method

.method static synthetic lambda$replaceCastWithMemc$2(Landroid/view/View$OnClickListener;Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 337
    const-string v0, "invoke"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-object p2

    .line 338
    :cond_0
    const-string p0, "toString"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "JMGO V95.5 MEMC action"

    return-object p0

    .line 339
    :cond_1
    const-string p0, "hashCode"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {p3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 340
    :cond_2
    const-string p0, "equals"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const/4 p0, 0x0

    aget-object p1, p5, p0

    if-ne p3, p1, :cond_3

    const/4 p0, 0x1

    :cond_3
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 341
    :cond_4
    return-object p2
.end method

.method private launchTemp()V
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->openFromQuick(Landroid/app/Dialog;)V

    .line 175
    return-void
.end method

.method private openStockNetwork(I)V
    .locals 5

    .line 298
    const-string v0, "JmgoDashboardV34"

    if-nez p1, :cond_0

    const-string v1, "network.wifi"

    goto :goto_0

    :cond_0
    const-string v1, "network.bluetooth"

    .line 300
    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    invoke-static {v2, v3, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->invoke(Landroid/content/Context;Landroid/app/Dialog;Ljava/lang/String;)V

    .line 301
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "V96_2_NETWORK_CLONE_NATIVE_ROUTE "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 307
    goto :goto_2

    .line 302
    :catchall_0
    move-exception v2

    .line 303
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "V96_2_NETWORK_ROUTE_FAILED "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 304
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    .line 305
    if-nez p1, :cond_1

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s82:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s83:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 304
    :goto_1
    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 306
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 308
    :goto_2
    return-void
.end method

.method private put(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 632
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->values:[Landroid/widget/TextView;

    aget-object v0, v0, p1

    if-nez v0, :cond_0

    return-void

    .line 633
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->values:[Landroid/widget/TextView;

    aget-object v0, v0, p1

    invoke-static {v0, p2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->textIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 634
    iget-object p2, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->values:[Landroid/widget/TextView;

    aget-object p2, p2, p1

    if-eqz p5, :cond_1

    const p5, -0xe9498

    goto :goto_0

    :cond_1
    const p5, -0xd0b09

    :goto_0
    invoke-static {p2, p5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->colorIfChanged(Landroid/widget/TextView;I)V

    .line 635
    iget-object p2, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->details:[Landroid/widget/TextView;

    aget-object p2, p2, p1

    invoke-static {p2, p3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->textIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 636
    iget-object p2, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->extras:[Landroid/widget/TextView;

    aget-object p1, p2, p1

    invoke-static {p1, p4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->textIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 637
    return-void
.end method

.method private reorderUpperButtons()V
    .locals 10

    .line 178
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    const-string v1, "dashboard_grid"

    const-string v2, "id"

    invoke-direct {p0, v1, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 179
    instance-of v1, v0, Landroid/widget/GridLayout;

    if-nez v1, :cond_0

    return-void

    .line 180
    :cond_0
    check-cast v0, Landroid/widget/GridLayout;

    .line 181
    const/16 v1, 0x8

    new-array v3, v1, [I

    fill-array-data v3, :array_0

    .line 182
    new-array v4, v1, [Landroid/view/View;

    .line 183
    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v1, :cond_2

    .line 184
    iget-object v7, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "base_gridview"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget v9, v3, v6

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v7

    aput-object v7, v4, v6

    .line 185
    aget-object v7, v4, v6

    if-nez v7, :cond_1

    return-void

    .line 183
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 187
    :cond_2
    invoke-virtual {v0}, Landroid/widget/GridLayout;->removeAllViews()V

    .line 188
    move v2, v5

    :goto_1
    if-ge v2, v1, :cond_3

    aget-object v3, v4, v2

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->compactOemTile(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 191
    :cond_3
    const/high16 v2, 0x41d80000    # 27.0f

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/GridLayout;->setTranslationY(F)V

    .line 192
    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/widget/GridLayout;->setColumnCount(I)V

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Landroid/widget/GridLayout;->setRowCount(I)V

    .line 193
    nop

    :goto_2
    if-ge v5, v1, :cond_7

    .line 194
    new-instance v3, Landroid/widget/GridLayout$LayoutParams;

    div-int/lit8 v6, v5, 0x4

    invoke-static {v6}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v6

    rem-int/lit8 v7, v5, 0x4

    invoke-static {v7}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v8

    invoke-direct {v3, v6, v8}, Landroid/widget/GridLayout$LayoutParams;-><init>(Landroid/widget/GridLayout$Spec;Landroid/widget/GridLayout$Spec;)V

    .line 195
    const/4 v6, -0x2

    iput v6, v3, Landroid/widget/GridLayout$LayoutParams;->width:I

    .line 196
    iput v6, v3, Landroid/widget/GridLayout$LayoutParams;->height:I

    .line 197
    const/4 v6, 0x3

    if-eq v7, v6, :cond_4

    const/high16 v6, 0x41a80000    # 21.0f

    invoke-direct {p0, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/GridLayout$LayoutParams;->rightMargin:I

    .line 198
    :cond_4
    if-ge v5, v2, :cond_5

    const/high16 v6, 0x41980000    # 19.0f

    invoke-direct {p0, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/GridLayout$LayoutParams;->bottomMargin:I

    .line 199
    :cond_5
    aget-object v6, v4, v5

    invoke-virtual {v0, v6, v3}, Landroid/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    if-lt v5, v2, :cond_6

    aget-object v3, v4, v5

    const/high16 v6, 0x41880000    # 17.0f

    invoke-direct {p0, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    neg-int v6, v6

    int-to-float v6, v6

    invoke-virtual {v3, v6}, Landroid/view/View;->setTranslationY(F)V

    .line 193
    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 202
    :cond_7
    const-string v0, "JmgoDashboardV34"

    const-string v1, "Primary tiles order 4,7,3,8 / 1,5,2,6"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    return-void

    nop

    :array_0
    .array-data 4
        0x4
        0x7
        0x3
        0x8
        0x1
        0x5
        0x2
        0x6
    .end array-data
.end method

.method private replaceCastWithMemc()V
    .locals 8

    .line 310
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/N5SUMHardwareProfile;->memcValidated(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "JmgoDashboardV34"

    if-nez v0, :cond_0

    .line 311
    const-string v0, "N5SUM_MEMC_TILE_DISABLED_UNVERIFIED_HARDWARE"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    return-void

    .line 314
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    const-string v2, "base_gridview4"

    const-string v3, "id"

    invoke-direct {p0, v2, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 315
    if-nez v0, :cond_1

    const-string v0, "OEM_CAST_TILE_MISSING"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 316
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "setTitleString"

    const-class v4, Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-string v3, "MEMC"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 317
    nop

    .line 319
    :try_start_1
    const-string v2, "dash_pic_mode_bg"

    const-string v3, "drawable"

    invoke-direct {p0, v2, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 320
    if-lez v2, :cond_2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "setIcon"

    const-class v5, Ljava/lang/Integer;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 321
    :cond_2
    goto :goto_0

    :catchall_0
    move-exception v2

    const-string v3, "MEMC_TILE_ICON_UNCHANGED"

    invoke-static {v1, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 322
    :goto_0
    new-instance v2, Lcom/jmgo/setting/recovery/DashboardTelemetry$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/recovery/DashboardTelemetry$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/DashboardTelemetry;)V

    .line 333
    :try_start_2
    const-string v3, "kotlin.jvm.functions.Function1"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 334
    const-string v4, "kotlin.Unit"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "INSTANCE"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 335
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v6

    new-instance v7, Lcom/jmgo/setting/recovery/DashboardTelemetry$$ExternalSyntheticLambda2;

    invoke-direct {v7, v2, v0, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry$$ExternalSyntheticLambda2;-><init>(Landroid/view/View$OnClickListener;Landroid/view/View;Ljava/lang/Object;)V

    invoke-static {v5, v6, v7}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v4

    .line 343
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "setOnClickAction"

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v5, v6, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 344
    const-string v3, "V95_5_MEMC_NATIVE_CLICK_ACTION_INSTALLED"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 347
    goto :goto_1

    .line 345
    :catchall_1
    move-exception v3

    .line 346
    const-string v4, "V95_5_MEMC_NATIVE_CLICK_ACTION_FAILED"

    invoke-static {v1, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 350
    :goto_1
    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 351
    return-void

    .line 317
    :catchall_2
    move-exception v0

    const-string v2, "MEMC_TILE_TITLE_FAILED"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private rid(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 80
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private rounded(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 205
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p3

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 206
    if-eqz p2, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 207
    :cond_0
    return-object v0
.end method

.method private setupIndicators()V
    .locals 13

    .line 210
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    const-string v1, "title_time"

    const-string v2, "id"

    invoke-direct {p0, v1, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 211
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    const-string v3, "dash_title_bar"

    invoke-direct {p0, v3, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 212
    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    const-string v4, "title_setting"

    invoke-direct {p0, v4, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 213
    instance-of v4, v1, Landroid/widget/RelativeLayout;

    if-eqz v4, :cond_4

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 214
    :cond_0
    check-cast v1, Landroid/widget/RelativeLayout;

    .line 216
    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    invoke-virtual {v1, v4}, Landroid/widget/RelativeLayout;->setTranslationY(F)V

    .line 217
    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->stockNetworkTiles:[Landroid/view/View;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    const-string v6, "custom_gridview5"

    invoke-direct {p0, v6, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    .line 218
    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->stockNetworkTiles:[Landroid/view/View;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    const-string v7, "custom_gridview6"

    invoke-direct {p0, v7, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    const/4 v7, 0x1

    aput-object v5, v4, v7

    .line 221
    const/high16 v4, 0x41880000    # 17.0f

    const v5, -0xd1911

    const-string v8, "\u2014\u00b0"

    invoke-direct {p0, v8, v4, v5, v7}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->outsideTemp:Landroid/widget/TextView;

    .line 222
    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->outsideTemp:Landroid/widget/TextView;

    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 223
    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->outsideTemp:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 224
    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->outsideTemp:Landroid/widget/TextView;

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setId(I)V

    .line 225
    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v5, 0x42200000    # 40.0f

    invoke-direct {p0, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v5

    const/high16 v8, 0x41f80000    # 31.0f

    invoke-direct {p0, v8}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v8

    invoke-direct {v4, v5, v8}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 226
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v5

    invoke-virtual {v4, v7, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 227
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v5

    const/4 v8, 0x6

    invoke-virtual {v4, v8, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-direct {p0, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 228
    iget-object v5, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->outsideTemp:Landroid/widget/TextView;

    invoke-virtual {v1, v5, v4}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    new-instance v4, Lcom/jmgo/setting/recovery/WeatherGlyph;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Lcom/jmgo/setting/recovery/WeatherGlyph;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->outsideIcon:Lcom/jmgo/setting/recovery/WeatherGlyph;

    .line 230
    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-direct {p0, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v5

    const/high16 v9, 0x41b80000    # 23.0f

    invoke-direct {p0, v9}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v9

    invoke-direct {v4, v5, v9}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 231
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {v4, v7, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 232
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->outsideTemp:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getId()I

    move-result v0

    const/4 v5, 0x3

    invoke-virtual {v4, v5, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 233
    const/high16 v0, 0x41100000    # 9.0f

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v0

    iput v0, v4, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iput v6, v4, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 234
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->outsideIcon:Lcom/jmgo/setting/recovery/WeatherGlyph;

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v5

    invoke-virtual {v0, v5}, Lcom/jmgo/setting/recovery/WeatherGlyph;->setId(I)V

    .line 235
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->outsideIcon:Lcom/jmgo/setting/recovery/WeatherGlyph;

    invoke-virtual {v1, v0, v4}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->outsideTemp:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->outsideIcon:Lcom/jmgo/setting/recovery/WeatherGlyph;

    invoke-static {v0, v4}, Lcom/jmgo/setting/recovery/OutdoorWeather;->bindClock(Landroid/widget/TextView;Lcom/jmgo/setting/recovery/WeatherGlyph;)V

    .line 242
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 243
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 244
    const/16 v4, 0x11

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 245
    const-string v4, "dash_wifi_bg"

    invoke-direct {p0, v4, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->indicator(Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v4

    iput-object v4, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->wifiIcon:Landroid/widget/ImageView;

    .line 246
    const-string v4, "dash_bt_bg"

    invoke-direct {p0, v4, v7}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->indicator(Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v4

    iput-object v4, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->btIcon:Landroid/widget/ImageView;

    .line 247
    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->wifiIcon:Landroid/widget/ImageView;

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setId(I)V

    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->btIcon:Landroid/widget/ImageView;

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setId(I)V

    .line 248
    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->wifiIcon:Landroid/widget/ImageView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x41a00000    # 20.0f

    invoke-direct {p0, v9}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v10

    const/high16 v11, 0x41980000    # 19.0f

    invoke-direct {p0, v11}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v12

    invoke-direct {v5, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v9}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v5

    invoke-direct {p0, v11}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v10

    invoke-direct {v4, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 250
    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 251
    iget-object v5, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->btIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 252
    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {p0, v9}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v5

    const/high16 v9, 0x42380000    # 46.0f

    invoke-direct {p0, v9}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v9

    invoke-direct {v4, v5, v9}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 258
    const/4 v5, -0x1

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v9

    if-eq v9, v5, :cond_1

    .line 259
    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v7

    invoke-virtual {v4, v6, v7}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 260
    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {p0, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    goto :goto_0

    .line 262
    :cond_1
    iget-object v6, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->outsideIcon:Lcom/jmgo/setting/recovery/WeatherGlyph;

    invoke-virtual {v6}, Lcom/jmgo/setting/recovery/WeatherGlyph;->getId()I

    move-result v6

    invoke-virtual {v4, v7, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 263
    const/high16 v6, 0x41700000    # 15.0f

    invoke-direct {p0, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 265
    :goto_0
    iget-object v6, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->outsideTemp:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getId()I

    move-result v6

    invoke-virtual {v4, v8, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 266
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {p0, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 267
    invoke-virtual {v1, v0, v4}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->wifiIcon:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->btIcon:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setNextFocusDownId(I)V

    .line 269
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->btIcon:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->wifiIcon:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setNextFocusUpId(I)V

    .line 270
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v0

    if-eq v0, v5, :cond_2

    .line 271
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->wifiIcon:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getId()I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/view/View;->setNextFocusLeftId(I)V

    .line 272
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->wifiIcon:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setNextFocusRightId(I)V

    .line 273
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->btIcon:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setNextFocusRightId(I)V

    .line 275
    :cond_2
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    const-string v1, "base_gridview4"

    invoke-direct {p0, v1, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 276
    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->btIcon:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusUpId(I)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->btIcon:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setNextFocusDownId(I)V

    .line 277
    :cond_3
    const-string v0, "JmgoDashboardV34"

    const-string v1, "V67 vertical Wi-Fi/BT midway between weather and Settings"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    return-void

    .line 213
    :cond_4
    :goto_1
    return-void
.end method

.method private setupSessionMaxStrip()V
    .locals 16

    .line 506
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    const-string v2, "dash_content_root"

    const-string v3, "id"

    invoke-direct {v0, v2, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 507
    instance-of v2, v1, Landroid/widget/RelativeLayout;

    if-nez v2, :cond_0

    return-void

    .line 508
    :cond_0
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 509
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 510
    const/16 v4, 0x11

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 511
    const/high16 v5, 0x40a00000    # 5.0f

    invoke-direct {v0, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v0, v7}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v8

    invoke-direct {v0, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v5

    invoke-direct {v0, v7}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v7

    invoke-virtual {v2, v6, v8, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 512
    const v5, 0xdffffff

    const v6, 0x55594b54

    const/16 v7, 0x8

    invoke-direct {v0, v5, v6, v7}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 514
    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s84:Ljava/lang/String;

    invoke-static/range {v5 .. v5}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x41100000    # 9.0f

    const v8, -0xd0b09

    invoke-direct {v0, v5, v6, v8, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 515
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 516
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-direct {v0, v10}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v11

    const/4 v12, -0x1

    invoke-direct {v9, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 517
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-direct {v5, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 518
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 519
    const/4 v9, 0x0

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 520
    const-string v11, "CPU"

    sget-object v13, Lcom/jmgo/setting/plus/Tr;->s85:Ljava/lang/String;

    invoke-static/range {v13 .. v13}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "DMD"

    sget-object v15, Lcom/jmgo/setting/plus/Tr;->s86:Ljava/lang/String;

    invoke-static/range {v15 .. v15}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    filled-new-array {v14, v15, v11, v13}, [Ljava/lang/String;

    move-result-object v11

    .line 521
    const/4 v13, 0x4

    new-array v13, v13, [F

    fill-array-data v13, :array_0

    .line 522
    move v14, v9

    :goto_0
    iget-object v15, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->maxParts:[Landroid/widget/TextView;

    array-length v15, v15

    if-ge v14, v15, :cond_4

    .line 523
    new-instance v15, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-direct {v15, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 524
    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 525
    invoke-virtual {v15, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 526
    aget-object v10, v11, v14

    const v6, -0x514d47

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v0, v10, v7, v6, v9}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 527
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 528
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v7

    invoke-direct {v10, v12, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 529
    const/4 v6, 0x3

    if-ne v14, v6, :cond_1

    const/high16 v7, 0x41400000    # 12.0f

    goto :goto_1

    :cond_1
    const/high16 v7, 0x41600000    # 14.0f

    :goto_1
    const-string v10, "\u2014"

    invoke-direct {v0, v10, v7, v8, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 530
    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 531
    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 532
    if-ne v14, v6, :cond_2

    const/16 v10, 0x8

    goto :goto_2

    :cond_2
    const/16 v10, 0xb

    :goto_2
    if-ne v14, v6, :cond_3

    const/16 v6, 0xd

    goto :goto_3

    :cond_3
    const/16 v6, 0xf

    :goto_3
    invoke-virtual {v7, v10, v6, v3, v3}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 533
    iget-object v6, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->maxParts:[Landroid/widget/TextView;

    aput-object v7, v6, v14

    .line 534
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x41700000    # 15.0f

    invoke-direct {v0, v10}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v10

    invoke-direct {v6, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 535
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x41b80000    # 23.0f

    invoke-direct {v0, v7}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v7

    aget v10, v13, v14

    invoke-direct {v6, v9, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v15, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 522
    add-int/lit8 v14, v14, 0x1

    const/high16 v6, 0x41100000    # 9.0f

    const/16 v7, 0x8

    const/high16 v10, 0x41200000    # 10.0f

    goto :goto_0

    .line 537
    :cond_4
    const/high16 v7, 0x41b80000    # 23.0f

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v7

    invoke-direct {v6, v12, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 538
    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s87:Ljava/lang/String;

    invoke-static/range {v5 .. v5}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const v6, -0x221f1b

    const/high16 v7, 0x41100000    # 9.0f

    invoke-direct {v0, v5, v7, v6, v9}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->sessionElapsedLabel:Landroid/widget/TextView;

    .line 539
    iget-object v5, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->sessionElapsedLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 540
    iget-object v4, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->sessionElapsedLabel:Landroid/widget/TextView;

    const/4 v5, 0x7

    const/16 v6, 0x9

    invoke-virtual {v4, v5, v6, v3, v3}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 541
    iget-object v3, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->sessionElapsedLabel:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {v0, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v5

    invoke-direct {v4, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 542
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v4, 0x437d0000    # 253.0f

    invoke-direct {v0, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v4

    const/high16 v5, 0x42300000    # 44.0f

    invoke-direct {v0, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 543
    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 544
    const v4, 0x43818000    # 259.0f

    invoke-direct {v0, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {v0, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 545
    check-cast v1, Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v2, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 546
    const-string v1, "JmgoDashboardV34"

    const-string v2, "V33 uniformly-spaced summary: title, four metrics and duration, 47dp, no scroll"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 547
    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f866666    # 1.05f
        0x3f800000    # 1.0f
        0x3fa66666    # 1.3f
    .end array-data
.end method

.method private showLaserTemperatures(Lorg/json/JSONArray;)V
    .locals 6

    .line 661
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->extras:[Landroid/widget/TextView;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    .line 662
    if-nez v0, :cond_0

    return-void

    .line 663
    :cond_0
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 664
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 665
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 666
    if-lez v2, :cond_2

    const-string v3, " / "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 667
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "laser_sensor_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p1, v2, v4, v5}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v4

    invoke-direct {p0, v3, v4, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\u00b0"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 665
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 669
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->textIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 670
    const p1, -0xd0b09

    invoke-static {v0, p1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->colorIfChanged(Landroid/widget/TextView;I)V

    .line 671
    return-void

    .line 663
    :cond_4
    :goto_1
    const-string p1, "\u2014"

    invoke-static {v0, p1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->textIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method private startReadOnlyMonitor()V
    .locals 6

    .line 550
    const-string v0, "JmgoDashboardV34"

    :try_start_0
    const-string v1, "io.github.jmgotemp.Monitor"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 551
    const-string v2, "get"

    const-class v3, Landroid/content/Context;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->monitor:Ljava/lang/Object;

    .line 552
    const-string v2, "acquire"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iget-object v4, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->monitor:Ljava/lang/Object;

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 553
    const-string v2, "latest"

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->latest:Ljava/lang/reflect/Method;

    const-string v2, "release"

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->release:Ljava/lang/reflect/Method;

    .line 554
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->acquired:Z

    .line 555
    const-string v1, "JMGO Temp read-only native collector started"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 556
    goto :goto_0

    :catchall_0
    move-exception v1

    const-string v2, "Collector unavailable (showing no data)"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 557
    :goto_0
    return-void
.end method

.method private stop()V
    .locals 4

    .line 586
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->closed:Z

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 587
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->acquired:Z

    const-string v1, "JmgoDashboardV34"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->monitor:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->release:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    .line 588
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->release:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->monitor:Ljava/lang/Object;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v2, "Collector release failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 590
    :cond_0
    :goto_0
    const-string v0, "Dashboard dismissed; telemetry polling stopped"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 591
    return-void
.end method

.method private tempPair(DD)Ljava/lang/String;
    .locals 2

    .line 657
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cpu_temp"

    invoke-direct {p0, v1, p1, p2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u00b0C"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 658
    invoke-static {p3, p4}, Ljava/lang/Double;->isNaN(D)Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, ""

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "  |  "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "cpu_usage"

    invoke-direct {p0, v0, p3, p4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "%"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 657
    return-object p1
.end method

.method private static textIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    .line 626
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 627
    :cond_0
    return-void
.end method

.method private tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .line 83
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 84
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 87
    nop

    .line 88
    if-eqz p4, :cond_0

    const-string p2, "sans-serif-medium"

    goto :goto_0

    :cond_0
    const-string p2, "sans-serif"

    .line 87
    :goto_0
    invoke-static {p2, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 89
    const-string p1, "tnum"

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFontFeatureSettings(Ljava/lang/String;)V

    .line 90
    return-object v0
.end method

.method private updateNetwork()V
    .locals 13

    .line 594
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s88:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s89:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmgoDashboardV34"

    .line 595
    const v3, -0xab237e

    const v4, -0x11aaab

    const/4 v5, 0x1

    const/4 v6, 0x0

    :try_start_0
    iget-object v7, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    const-string v8, "wifi"

    invoke-virtual {v7, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/wifi/WifiManager;

    .line 596
    if-eqz v7, :cond_1

    invoke-virtual {v7}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 597
    invoke-virtual {v7}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v7

    .line 598
    if-eqz v7, :cond_0

    invoke-virtual {v7}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v7

    if-ltz v7, :cond_0

    move v7, v5

    goto :goto_0

    :cond_0
    move v7, v6

    goto :goto_0

    .line 600
    :cond_1
    move v7, v6

    :goto_0
    iget-object v8, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->wifiIcon:Landroid/widget/ImageView;

    if-eqz v8, :cond_4

    iget-object v8, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->wifiIcon:Landroid/widget/ImageView;

    if-eqz v7, :cond_2

    move v9, v3

    goto :goto_1

    :cond_2
    move v9, v4

    :goto_1
    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setColorFilter(I)V

    iget-object v8, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->wifiIcon:Landroid/widget/ImageView;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Wi-Fi "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    if-eqz v7, :cond_3

    move-object v7, v0

    goto :goto_2

    :cond_3
    move-object v7, v1

    :goto_2
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 601
    :cond_4
    goto :goto_3

    :catchall_0
    move-exception v7

    const-string v8, "Wi-Fi state unavailable"

    invoke-static {v2, v8, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 603
    :goto_3
    nop

    .line 604
    :try_start_1
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v7

    .line 605
    if-eqz v7, :cond_9

    invoke-virtual {v7}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v8

    if-eqz v8, :cond_9

    .line 607
    const/4 v8, 0x2

    const/4 v9, 0x4

    filled-new-array {v9, v8, v5}, [I

    move-result-object v9

    .line 608
    move v10, v6

    :goto_4
    const/4 v11, 0x3

    if-ge v10, v11, :cond_6

    aget v11, v9, v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 609
    :try_start_2
    invoke-virtual {v7, v11}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-ne v11, v8, :cond_5

    move v9, v5

    goto :goto_5

    .line 610
    :catchall_1
    move-exception v11

    :cond_5
    nop

    .line 608
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    :cond_6
    move v9, v6

    .line 612
    :goto_5
    if-nez v9, :cond_8

    .line 614
    :try_start_3
    const-class v10, Landroid/bluetooth/BluetoothAdapter;

    const-string v11, "getConnectionState"

    new-array v12, v6, [Ljava/lang/Class;

    invoke-virtual {v10, v11, v12}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    .line 615
    invoke-virtual {v10, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 616
    new-array v11, v6, [Ljava/lang/Object;

    invoke-virtual {v10, v7, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 617
    instance-of v10, v7, Ljava/lang/Integer;

    if-eqz v10, :cond_7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-ne v7, v8, :cond_7

    goto :goto_6

    :cond_7
    move v5, v6

    .line 618
    :goto_6
    move v6, v5

    goto :goto_7

    :catchall_2
    move-exception v5

    .line 621
    :cond_8
    move v6, v9

    :cond_9
    :goto_7
    :try_start_4
    iget-object v5, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->btIcon:Landroid/widget/ImageView;

    if-eqz v5, :cond_c

    iget-object v5, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->btIcon:Landroid/widget/ImageView;

    if-eqz v6, :cond_a

    goto :goto_8

    :cond_a
    move v3, v4

    :goto_8
    invoke-virtual {v5, v3}, Landroid/widget/ImageView;->setColorFilter(I)V

    iget-object v3, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->btIcon:Landroid/widget/ImageView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Bluetooth "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v6, :cond_b

    goto :goto_9

    :cond_b
    move-object v0, v1

    :goto_9
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 622
    :cond_c
    goto :goto_a

    :catchall_3
    move-exception v0

    const-string v1, "Bluetooth state unavailable"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 623
    :goto_a
    return-void
.end method

.method private updateTelemetry()V
    .locals 49

    .line 673
    move-object/from16 v7, p0

    const-string v0, "fan2"

    const-string v8, "fan1"

    const-string v9, "lens"

    const-string v10, "trip_passive0"

    const-string v11, " / "

    const-string v12, " \u00b0C"

    const-string v13, "\u00b0"

    iget-object v1, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->monitor:Ljava/lang/Object;

    if-eqz v1, :cond_2f

    iget-object v1, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->latest:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    goto/16 :goto_1f

    .line 676
    :cond_0
    :try_start_0
    iget-object v1, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->latest:Ljava/lang/reflect/Method;

    iget-object v2, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->monitor:Ljava/lang/Object;

    const/4 v14, 0x0

    new-array v3, v14, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v15, v1

    check-cast v15, Lorg/json/JSONObject;

    .line 677
    if-eqz v15, :cond_2d

    const-string v1, "error"

    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_1c

    .line 678
    :cond_1
    iget-object v1, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->sessionElapsedLabel:Landroid/widget/TextView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v6, "ts"

    if-eqz v1, :cond_2

    .line 679
    :try_start_1
    const-string v1, "session_start"

    const-wide/16 v2, -0x1

    invoke-virtual {v15, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 680
    invoke-virtual {v15, v6, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 681
    invoke-static {v4, v5, v1, v2}, Lcom/jmgo/setting/recovery/SessionElapsedFormatter;->format(JJ)Ljava/lang/String;

    move-result-object v1

    .line 682
    iget-object v2, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->sessionElapsedLabel:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s90:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->textIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 684
    :cond_2
    const-string v1, "thermal"

    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v1, "limits"

    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 685
    const/4 v3, 0x1

    if-eqz v5, :cond_3

    const-string v1, "fresh"

    invoke-virtual {v5, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_3

    move/from16 v29, v3

    goto :goto_0

    :cond_3
    move/from16 v29, v14

    .line 686
    :goto_0
    const-string v2, "dmd"

    move-object/from16 v32, v15

    if-eqz v29, :cond_4

    :try_start_2
    invoke-static {v5, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v16
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-wide/from16 v14, v16

    goto :goto_1

    :cond_4
    const-wide/high16 v14, 0x7ff8000000000000L    # Double.NaN

    :goto_1
    const-string v1, "laser_max"

    if-eqz v29, :cond_5

    :try_start_3
    invoke-static {v5, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v18

    move-wide/from16 v33, v18

    goto :goto_2

    :cond_5
    const-wide/high16 v33, 0x7ff8000000000000L    # Double.NaN

    .line 687
    :goto_2
    const-string v3, "dmd_shutdown"

    invoke-static {v4, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v19

    const-string v3, "laser_derate"

    invoke-static {v4, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v22

    .line 688
    const-string v3, "temp"

    move-object/from16 v21, v2

    move-wide/from16 v24, v14

    move-object/from16 v2, v32

    move-object/from16 v32, v13

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v13

    const-string v3, "cpu_usage"

    move-object v15, v4

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v3

    .line 689
    move-object/from16 v26, v1

    const-string v1, "throttled"

    move-object/from16 v27, v5

    const/4 v5, 0x0

    invoke-virtual {v2, v1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v28

    .line 690
    invoke-direct {v7, v13, v14, v3, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tempPair(DD)Ljava/lang/String;

    move-result-object v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v5, "freq"

    const-string v4, "cpu_freq"

    if-eqz v28, :cond_6

    :try_start_4
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s91:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v30, v6

    move-object/from16 v31, v8

    move-object/from16 v35, v9

    :goto_3
    move-object v6, v1

    goto :goto_4

    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v30, v6

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s92:Ljava/lang/String;

    invoke-static/range {v6 .. v6}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v31, v8

    move-object/from16 v35, v9

    invoke-static {v2, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v8

    invoke-direct {v7, v4, v8, v9}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s93:Ljava/lang/String;

    invoke-static/range {v6 .. v6}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s94:Ljava/lang/String;

    invoke-static/range {v8 .. v8}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, "cpu_limit"

    .line 691
    move-object/from16 v36, v4

    move-object v9, v5

    invoke-static {v2, v10}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v4

    invoke-direct {v7, v8, v4, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-wide/high16 v37, 0x4059000000000000L    # 100.0

    if-nez v28, :cond_8

    cmpl-double v1, v13, v37

    if-ltz v1, :cond_7

    goto :goto_5

    :cond_7
    const/4 v8, 0x0

    goto :goto_6

    :cond_8
    :goto_5
    const/4 v8, 0x1

    .line 690
    :goto_6
    const/4 v4, 0x0

    move-object/from16 v39, v9

    move-object/from16 v9, v26

    move-object/from16 v1, p0

    move-wide/from16 v40, v13

    move-object/from16 v26, v15

    move-object/from16 v13, v21

    move-object v15, v2

    move v2, v4

    const/4 v14, 0x1

    move-object/from16 v14, v26

    move-object/from16 v42, v36

    move-object v4, v6

    move-object/from16 v6, v27

    move-object/from16 v43, v39

    move-object/from16 v18, v10

    move-object/from16 v44, v30

    move-object v10, v6

    move v6, v8

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->put(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 692
    move-object/from16 v1, v35

    invoke-static {v10, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v2

    .line 693
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-wide/from16 v5, v24

    invoke-direct {v7, v13, v5, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "\u00b0 / "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-direct {v7, v1, v2, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v8, v32

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s95:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s96:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "dmd_margin"

    move-object/from16 v32, v13

    move-object/from16 v26, v14

    sub-double v13, v19, v5

    .line 694
    invoke-direct {v7, v2, v13, v14}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    .line 695
    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_9

    invoke-static/range {v19 .. v20}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_9

    const-wide/high16 v1, 0x4008000000000000L    # 3.0

    cmpg-double v1, v13, v1

    if-gtz v1, :cond_9

    const/4 v13, 0x1

    goto :goto_7

    :cond_9
    const/4 v13, 0x0

    .line 693
    :goto_7
    const/4 v2, 0x1

    move-object/from16 v1, p0

    move-wide/from16 v24, v5

    move-object/from16 v5, v21

    move v6, v13

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->put(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 696
    if-nez v10, :cond_a

    const/4 v14, 0x0

    goto :goto_8

    :cond_a
    const-string v1, "lasers"

    invoke-virtual {v10, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    move-object v14, v1

    .line 697
    :goto_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-wide/from16 v5, v33

    invoke-direct {v7, v9, v5, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s97:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "laser_margin"

    move-object/from16 v21, v14

    sub-double v13, v22, v5

    invoke-direct {v7, v2, v13, v14}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v27, Lcom/jmgo/setting/plus/Tr;->s98:Ljava/lang/String;

    invoke-static/range {v27 .. v27}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    .line 699
    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_b

    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_b

    const-wide/high16 v1, 0x3ff8000000000000L    # 1.5

    cmpg-double v1, v13, v1

    if-gtz v1, :cond_b

    const/4 v13, 0x1

    goto :goto_9

    :cond_b
    const/4 v13, 0x0

    .line 697
    :goto_9
    const/4 v2, 0x2

    move-object/from16 v1, p0

    move-wide/from16 v33, v5

    move-object/from16 v5, v27

    move v6, v13

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->put(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 700
    move-object/from16 v1, v21

    invoke-direct {v7, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->showLaserTemperatures(Lorg/json/JSONArray;)V

    .line 701
    move-object/from16 v1, v31

    invoke-static {v15, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v13

    invoke-static {v15, v0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v5

    .line 702
    if-nez v10, :cond_c

    const/4 v2, 0x0

    goto :goto_a

    :cond_c
    const-string v2, "fan_duty"

    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 703
    :goto_a
    nop

    .line 704
    if-eqz v2, :cond_10

    const-wide/high16 v3, 0x7ff8000000000000L    # Double.NaN

    const/4 v9, 0x0

    :goto_b
    move-object/from16 v35, v8

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v9, v8, :cond_f

    .line 705
    move-wide/from16 v30, v5

    const-wide/high16 v5, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v2, v9, v5, v6}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v45

    .line 706
    invoke-static/range {v45 .. v46}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_e

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_d

    cmpl-double v5, v45, v3

    if-lez v5, :cond_e

    :cond_d
    move-wide/from16 v3, v45

    .line 704
    :cond_e
    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v5, v30

    move-object/from16 v8, v35

    goto :goto_b

    :cond_f
    move-wide/from16 v30, v5

    move-wide v8, v3

    goto :goto_c

    :cond_10
    move-wide/from16 v30, v5

    move-object/from16 v35, v8

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    .line 708
    :goto_c
    const-string v2, "fan_ctl"

    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 709
    const-string v3, "now"

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v2

    const-wide/16 v45, 0x0

    cmpg-double v4, v2, v45

    if-gtz v4, :cond_11

    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    .line 710
    :cond_11
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-eqz v4, :cond_13

    if-eqz v26, :cond_13

    .line 711
    const-string v4, "pid_targets"

    move-object/from16 v5, v26

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 712
    if-eqz v4, :cond_13

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_13

    .line 713
    if-nez v10, :cond_12

    const/4 v2, 0x0

    goto :goto_d

    :cond_12
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    const-string v3, "overlap_level"

    const/4 v5, 0x0

    invoke-virtual {v10, v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 714
    :goto_d
    const-wide/high16 v5, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v4, v2, v5, v6}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v2

    cmpg-double v4, v2, v45

    if-gtz v4, :cond_13

    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    .line 717
    :cond_13
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {v7, v1, v13, v14}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v5, v30

    invoke-direct {v7, v0, v5, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s99:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v10, Lcom/jmgo/setting/plus/Tr;->s100:Ljava/lang/String;

    invoke-static/range {v10 .. v10}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v10, "fan_duty"

    .line 718
    invoke-direct {v7, v10, v8, v9}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v10, Lcom/jmgo/setting/plus/Tr;->s101:Ljava/lang/String;

    invoke-static/range {v10 .. v10}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v10, "fan_target"

    invoke-direct {v7, v10, v2, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 719
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_15

    const-wide/high16 v1, 0x403e000000000000L    # 30.0

    cmpl-double v1, v8, v1

    if-lez v1, :cond_15

    cmpl-double v1, v13, v45

    if-eqz v1, :cond_14

    cmpl-double v1, v5, v45

    if-nez v1, :cond_15

    :cond_14
    const/4 v12, 0x1

    goto :goto_e

    :cond_15
    const/4 v12, 0x0

    .line 717
    :goto_e
    const/4 v2, 0x3

    move-object/from16 v1, p0

    move-object v3, v0

    move-wide/from16 v26, v5

    move-object v5, v10

    move v6, v12

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->put(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 720
    const-string v0, "brightness_menu"

    invoke-static {v15, v0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v0

    const-string v2, "aperture"

    invoke-static {v15, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v2

    .line 721
    const-string v4, "brightness_mode"

    const-string v5, ""

    invoke-virtual {v15, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 722
    const-string v5, "15"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_17

    const-string v5, "16"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_17

    const-string v5, "22"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_17

    const-string v5, "23"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v4, :cond_16

    goto :goto_f

    :cond_16
    const/4 v4, 0x0

    goto :goto_10

    :cond_17
    :goto_f
    const/4 v4, 0x1

    .line 723
    :goto_10
    const-string v10, "\u2014"

    if-eqz v4, :cond_18

    :try_start_5
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s102:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    :cond_18
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-eqz v4, :cond_19

    move-object v0, v10

    goto :goto_11

    :cond_19
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "brightness"

    invoke-direct {v7, v5, v0, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " / 10"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 724
    :goto_11
    const-string v1, "brightness_actual"

    invoke-static {v15, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v4

    .line 725
    const-string v1, "laser_current_pct"

    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 726
    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s103:Ljava/lang/String;

    invoke-static/range {v6 .. v6}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 727
    if-eqz v1, :cond_1a

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v12

    move-object/from16 v21, v6

    const/4 v6, 0x3

    if-lt v12, v6, :cond_1b

    .line 728
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "R "

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v12, "laser_current_r"

    move-wide/from16 v47, v8

    move-object/from16 v39, v10

    move-wide/from16 v30, v13

    const/4 v10, 0x0

    const-wide/high16 v13, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v1, v10, v13, v14}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v8

    invoke-direct {v7, v12, v8, v9}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "%  G "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "laser_current_g"

    const-wide/high16 v9, 0x7ff8000000000000L    # Double.NaN

    const/4 v12, 0x1

    invoke-virtual {v1, v12, v9, v10}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v13

    invoke-direct {v7, v8, v13, v14}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "%  B "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "laser_current_b"

    move-object v14, v11

    const/4 v9, 0x2

    const-wide/high16 v12, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v1, v9, v12, v13}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v10

    invoke-direct {v7, v8, v10, v11}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "%"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v21, v1

    goto :goto_12

    .line 727
    :cond_1a
    move-object/from16 v21, v6

    :cond_1b
    move-wide/from16 v47, v8

    move-object/from16 v39, v10

    move-wide/from16 v30, v13

    const-wide/high16 v12, 0x7ff8000000000000L    # Double.NaN

    move-object v14, v11

    .line 730
    :goto_12
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s104:Ljava/lang/String;

    invoke-static/range {v6 .. v6}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-eqz v6, :cond_1c

    move-object/from16 v2, v39

    goto :goto_13

    :cond_1c
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "F/"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "aperture"

    invoke-direct {v7, v8, v2, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_13
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 731
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_1d

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 AL\u2248"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "al_scene"

    invoke-direct {v7, v2, v4, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/10"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_1d
    move-object v4, v1

    .line 732
    const/4 v2, 0x4

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object v3, v0

    move-object/from16 v5, v21

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->put(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 733
    move-object/from16 v0, v43

    invoke-static {v15, v0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v0

    .line 734
    const-string v2, "mem_total"

    invoke-static {v15, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v2

    const-string v4, "mem_avail"

    invoke-static {v15, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v4

    .line 735
    cmpl-double v6, v2, v45

    if-lez v6, :cond_1e

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_1e

    sub-double v8, v2, v4

    mul-double v8, v8, v37

    div-double/2addr v8, v2

    goto :goto_14

    :cond_1e
    move-wide v8, v12

    .line 736
    :goto_14
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v10, v42

    invoke-direct {v7, v10, v0, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "memory_used_pct"

    invoke-direct {v7, v1, v8, v9}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s105:Ljava/lang/String;

    invoke-static/range {v6 .. v6}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s106:Ljava/lang/String;

    invoke-static/range {v8 .. v8}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 737
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-nez v8, :cond_20

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-eqz v8, :cond_1f

    goto :goto_15

    :cond_1f
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "memory_used_mib"

    sub-double v4, v2, v4

    const-wide/high16 v10, 0x4090000000000000L    # 1024.0

    div-double/2addr v4, v10

    invoke-direct {v7, v9, v4, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "memory_total_mib"

    const-wide/high16 v8, 0x4090000000000000L    # 1024.0

    div-double/2addr v2, v8

    invoke-direct {v7, v5, v2, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_16

    :cond_20
    :goto_15
    move-object/from16 v10, v39

    :goto_16
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s107:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 736
    const/4 v2, 0x5

    move-object/from16 v1, p0

    move-object v3, v0

    move-object v4, v6

    move/from16 v6, v28

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->put(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 741
    const-wide/16 v0, 0x0

    move-object/from16 v2, v44

    invoke-virtual {v15, v2, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v3, v3, v0

    if-lez v3, :cond_21

    .line 742
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    invoke-virtual {v15, v2, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    sub-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    const-wide/16 v4, 0xf

    cmp-long v2, v2, v4

    if-gtz v2, :cond_21

    const/4 v2, 0x1

    goto :goto_17

    :cond_21
    const/4 v2, 0x0

    .line 743
    :goto_17
    if-eqz v2, :cond_24

    if-eqz v29, :cond_24

    .line 744
    invoke-static/range {v47 .. v48}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_24

    const-wide/high16 v3, 0x403e000000000000L    # 30.0

    cmpl-double v3, v47, v3

    if-ltz v3, :cond_24

    cmpl-double v3, v30, v45

    if-nez v3, :cond_22

    cmpl-double v4, v26, v45

    if-gtz v4, :cond_23

    :cond_22
    cmpl-double v4, v26, v45

    if-nez v4, :cond_24

    if-lez v3, :cond_24

    :cond_23
    const/4 v3, 0x1

    goto :goto_18

    :cond_24
    const/4 v3, 0x0

    .line 748
    :goto_18
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 749
    if-eqz v3, :cond_25

    .line 750
    iget-wide v8, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->firstFanStallMs:J

    cmp-long v3, v8, v0

    if-nez v3, :cond_26

    iput-wide v4, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->firstFanStallMs:J

    goto :goto_19

    .line 751
    :cond_25
    iput-wide v0, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->firstFanStallMs:J

    .line 752
    :cond_26
    :goto_19
    iget-wide v8, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->firstFanStallMs:J

    cmp-long v0, v8, v0

    if-lez v0, :cond_27

    iget-wide v0, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->firstFanStallMs:J

    sub-long/2addr v4, v0

    const-wide/16 v0, 0x3a98

    cmp-long v0, v4, v0

    if-ltz v0, :cond_27

    const/16 v31, 0x1

    goto :goto_1a

    :cond_27
    const/16 v31, 0x0

    .line 753
    :goto_1a
    nop

    .line 754
    move-object/from16 v0, v18

    invoke-static {v15, v0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v26

    .line 753
    move-wide/from16 v16, v24

    move-wide/from16 v18, v19

    move-wide/from16 v20, v33

    move-wide/from16 v24, v40

    move/from16 v30, v2

    invoke-static/range {v16 .. v31}, Lcom/jmgo/setting/recovery/ProjectorHealthState;->evaluate(DDDDDDZZZZ)Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;

    move-result-object v0

    .line 756
    iget-object v1, v0, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;->reason:Ljava/lang/String;

    iput-object v1, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->lastHealthReason:Ljava/lang/String;

    .line 757
    const-string v1, "session_max"

    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 758
    iget-object v2, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->maxParts:[Landroid/widget/TextView;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    if-eqz v2, :cond_2e

    .line 759
    move-object/from16 v2, v32

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v2

    const-string v4, "laser"

    invoke-static {v1, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v4

    const-string v6, "cpu"

    invoke-static {v1, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->get(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v8

    .line 760
    iget-object v1, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->maxParts:[Landroid/widget/TextView;

    const/4 v6, 0x0

    aget-object v1, v1, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "max_dmd"

    invoke-direct {v7, v10, v2, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v3, v35

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->textIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 761
    iget-object v1, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->maxParts:[Landroid/widget/TextView;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "max_laser"

    invoke-direct {v7, v6, v4, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->textIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 762
    iget-object v1, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->maxParts:[Landroid/widget/TextView;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "max_cpu"

    invoke-direct {v7, v4, v8, v9}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->fmt(Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->textIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 763
    iget-object v1, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->maxParts:[Landroid/widget/TextView;

    const/4 v2, 0x3

    aget-object v1, v1, v2

    .line 764
    iget v2, v0, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;->level:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_29

    .line 765
    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s108:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_28

    .line 766
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s108:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 767
    const/high16 v0, 0x41100000    # 9.0f

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 769
    :cond_28
    const v0, -0x9a96

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->colorIfChanged(Landroid/widget/TextView;I)V

    goto :goto_1b

    .line 770
    :cond_29
    iget v0, v0, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;->level:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2b

    .line 771
    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s109:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 772
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s109:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 773
    const/high16 v0, 0x41400000    # 12.0f

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 775
    :cond_2a
    const v0, -0xab237e

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->colorIfChanged(Landroid/widget/TextView;I)V

    goto :goto_1b

    .line 777
    :cond_2b
    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s110:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2c

    .line 778
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s110:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 779
    const/high16 v0, 0x41000000    # 8.0f

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 781
    :cond_2c
    const v0, -0x3c3c37

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->colorIfChanged(Landroid/widget/TextView;I)V

    .line 783
    :goto_1b
    invoke-virtual {v1}, Landroid/widget/TextView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    iget-object v2, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->lastHealthReason:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v0, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->lastHealthReason:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1d

    .line 677
    :cond_2d
    :goto_1c
    return-void

    .line 785
    :catchall_0
    move-exception v0

    iget v1, v7, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tickCount:I

    rem-int/lit8 v1, v1, 0xa

    if-nez v1, :cond_2e

    const-string v1, "JmgoDashboardV34"

    const-string v2, "Telemetry unavailable"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1e

    :cond_2e
    :goto_1d
    nop

    .line 786
    :goto_1e
    return-void

    .line 673
    :cond_2f
    :goto_1f
    return-void
.end method


# virtual methods
.method focusBluetooth()Z
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->btIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->btIcon:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->btIcon:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->requestFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$indicator$0$com-jmgo-setting-recovery-DashboardTelemetry(ILandroid/view/View;)V
    .locals 0

    .line 291
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->openStockNetwork(I)V

    return-void
.end method

.method synthetic lambda$replaceCastWithMemc$1$com-jmgo-setting-recovery-DashboardTelemetry(Landroid/view/View;)V
    .locals 3

    .line 323
    const-string p1, "V95_5_MEMC_USER_CLICK"

    const-string v0, "JmgoDashboardV34"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    :try_start_0
    iget-object p1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    const-string v2, "picture.memc.native"

    invoke-static {p1, v1, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->invoke(Landroid/content/Context;Landroid/app/Dialog;Ljava/lang/String;)V

    .line 326
    const-string p1, "V96_MEMC_NATIVE_SELECTOR_REQUESTED"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 327
    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v1, "V95_5_MEMC_TOGGLE_FAILED"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 328
    :goto_0
    return-void
.end method

.method makeUnifiedHistory()Landroid/view/View;
    .locals 16

    .line 448
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 449
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 450
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 451
    const/high16 v4, 0x40e00000    # 7.0f

    invoke-direct {v0, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v5

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {v0, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v7

    invoke-direct {v0, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v4

    invoke-direct {v0, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    invoke-virtual {v1, v5, v7, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 452
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 455
    const v4, -0x413731

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s111:Ljava/lang/String;

    invoke-static/range {v5 .. v5}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const v6, 0x41066666    # 8.4f

    invoke-direct {v0, v5, v6, v4, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 456
    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 457
    const v7, 0x3d8f5c29    # 0.07f

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 458
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {v0, v8}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v9

    const/4 v10, -0x1

    invoke-direct {v7, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 460
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-direct {v4, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 461
    const/4 v7, 0x0

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 462
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 463
    const-string v3, "CPU"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s112:Ljava/lang/String;

    invoke-static/range {v9 .. v9}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v11, "DMD"

    sget-object v12, Lcom/jmgo/setting/plus/Tr;->s86:Ljava/lang/String;

    invoke-static/range {v12 .. v12}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    filled-new-array {v11, v12, v3, v9}, [Ljava/lang/String;

    move-result-object v3

    .line 464
    const/4 v9, 0x4

    new-array v9, v9, [F

    fill-array-data v9, :array_0

    .line 465
    move v11, v7

    :goto_0
    iget-object v12, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->maxParts:[Landroid/widget/TextView;

    array-length v12, v12

    const/high16 v13, 0x41d80000    # 27.0f

    if-ge v11, v12, :cond_3

    .line 466
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v14, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-direct {v12, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 467
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 468
    invoke-virtual {v12, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 469
    aget-object v14, v3, v11

    const/high16 v15, 0x40f00000    # 7.5f

    const v8, -0x3a312d

    invoke-direct {v0, v14, v15, v8, v7}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 470
    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 471
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x41200000    # 10.0f

    invoke-direct {v0, v15}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v15

    invoke-direct {v14, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 472
    const/4 v8, 0x3

    if-ne v11, v8, :cond_0

    const/high16 v14, 0x41400000    # 12.0f

    goto :goto_1

    :cond_0
    const/high16 v14, 0x41600000    # 14.0f

    :goto_1
    const v15, -0x90809

    const-string v6, "\u2014"

    invoke-direct {v0, v6, v14, v15, v2}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 473
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 474
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 475
    nop

    .line 476
    if-ne v11, v8, :cond_1

    const/16 v14, 0x8

    goto :goto_2

    :cond_1
    const/16 v14, 0xb

    :goto_2
    if-ne v11, v8, :cond_2

    const/16 v8, 0xd

    goto :goto_3

    :cond_2
    const/16 v8, 0xf

    .line 475
    :goto_3
    invoke-virtual {v6, v14, v8, v2, v2}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 478
    iget-object v8, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->maxParts:[Landroid/widget/TextView;

    aput-object v6, v8, v11

    .line 479
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x41880000    # 17.0f

    invoke-direct {v0, v14}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v14

    invoke-direct {v8, v10, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 480
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 481
    invoke-direct {v0, v13}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v8

    aget v13, v9, v11

    invoke-direct {v6, v7, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 482
    invoke-virtual {v4, v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 465
    add-int/lit8 v11, v11, 0x1

    const v6, 0x41066666    # 8.4f

    const/high16 v8, 0x41400000    # 12.0f

    goto/16 :goto_0

    .line 484
    :cond_3
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    invoke-direct {v3, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 486
    new-instance v3, Landroid/view/View;

    iget-object v4, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 487
    const v4, 0x1fffffff

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 488
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v8

    invoke-direct {v4, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 489
    invoke-direct {v0, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 490
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 492
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s113:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v4, -0x322825

    const v6, 0x41066666    # 8.4f

    invoke-direct {v0, v3, v6, v4, v7}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->sessionElapsedLabel:Landroid/widget/TextView;

    .line 493
    iget-object v3, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->sessionElapsedLabel:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 494
    iget-object v3, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->sessionElapsedLabel:Landroid/widget/TextView;

    const/4 v4, 0x7

    const/16 v5, 0x9

    invoke-virtual {v3, v4, v5, v2, v2}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 496
    iget-object v2, v0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->sessionElapsedLabel:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {v0, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v4

    invoke-direct {v3, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 497
    const-string v2, "JmgoDashboardV34"

    const-string v3, "HISTORY_4X1_CARD_MODERN title=12 metrics=27 divider=1 footer=12"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    return-object v1

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f866666    # 1.05f
        0x3f800000    # 1.0f
        0x3fa00000    # 1.25f
    .end array-data
.end method

.method makeUnifiedMetric(I)Landroid/view/View;
    .locals 10

    .line 416
    if-ltz p1, :cond_4

    const/4 v0, 0x6

    if-ge p1, v0, :cond_4

    .line 417
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 418
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 419
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 420
    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {p0, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v5

    invoke-virtual {v0, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 421
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 423
    const-string v3, "selector_gird_card_item_normal"

    const-string v4, "drawable"

    invoke-direct {p0, v3, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 424
    const/4 v4, 0x0

    if-lez v3, :cond_0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    goto :goto_0

    .line 425
    :cond_0
    const v3, 0xdffffff

    const/16 v5, 0xc

    invoke-direct {p0, v3, v4, v5}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 426
    :goto_0
    sget-object v3, Lcom/jmgo/setting/recovery/DashboardTelemetry;->NAMES:[Ljava/lang/String;

    aget-object v3, v3, p1

    const v5, 0x4109999a    # 8.6f

    const v6, -0x231b12

    invoke-direct {p0, v3, v5, v6, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 427
    const/high16 v5, 0x41700000    # 15.0f

    const v6, -0xd0b09

    const-string v7, "\u2014"

    invoke-direct {p0, v7, v5, v6, v1}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 428
    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s114:Ljava/lang/String;

    invoke-static/range {v6 .. v6}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41000000    # 8.0f

    const v8, -0x33271b

    invoke-direct {p0, v6, v7, v8, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 429
    const-string v9, ""

    invoke-direct {p0, v9, v7, v8, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 430
    if-eq p1, v1, :cond_1

    const/4 v1, 0x5

    if-ne p1, v1, :cond_2

    :cond_1
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 431
    :cond_2
    const/4 v1, 0x2

    if-ne p1, v1, :cond_3

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 433
    :cond_3
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 434
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 435
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 436
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 437
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v7, -0x2

    invoke-direct {v1, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 438
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 439
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 440
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 441
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->values:[Landroid/widget/TextView;

    aput-object v5, v1, p1

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->details:[Landroid/widget/TextView;

    aput-object v6, v1, p1

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->extras:[Landroid/widget/TextView;

    aput-object v4, v1, p1

    .line 442
    return-object v0

    .line 416
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "metric "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method networkHeaderIndex(Landroid/view/View;)I
    .locals 2

    .line 53
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 54
    :cond_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->wifiIcon:Landroid/widget/ImageView;

    if-ne p1, v1, :cond_1

    const/4 p1, 0x1

    return p1

    .line 55
    :cond_1
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->btIcon:Landroid/widget/ImageView;

    if-ne p1, v1, :cond_2

    const/4 p1, 0x2

    return p1

    .line 56
    :cond_2
    return v0
.end method

.method resetUnifiedTelemetryRefs()V
    .locals 4

    .line 501
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x6

    const/4 v3, 0x0

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->values:[Landroid/widget/TextView;

    aput-object v3, v2, v1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->details:[Landroid/widget/TextView;

    aput-object v3, v2, v1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->extras:[Landroid/widget/TextView;

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 502
    :cond_0
    nop

    :goto_1
    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->maxParts:[Landroid/widget/TextView;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->maxParts:[Landroid/widget/TextView;

    aput-object v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 503
    :cond_1
    iput-object v3, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->sessionElapsedLabel:Landroid/widget/TextView;

    .line 504
    return-void
.end method

.method public run()V
    .locals 14

    .line 559
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 560
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 561
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tickCount:I

    if-lez v0, :cond_1

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->stop()V

    return-void

    .line 563
    :cond_1
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tickCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tickCount:I

    .line 564
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 568
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tickCount:I

    rem-int/lit8 v0, v0, 0x5

    if-ne v0, v1, :cond_2

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->updateNetwork()V

    .line 569
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 570
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tickCount:I

    rem-int/lit8 v0, v0, 0x3c

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->repaint(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->refresh(Landroid/content/Context;)V

    .line 571
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 572
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->updateTelemetry()V

    .line 573
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 574
    iget v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tickCount:I

    rem-int/lit8 v0, v0, 0x5

    if-ne v0, v1, :cond_5

    .line 575
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->unified:Lcom/jmgo/setting/recovery/DashboardUnifiedController;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->unified:Lcom/jmgo/setting/recovery/DashboardUnifiedController;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/DashboardUnifiedController;->refreshOemTiles()V

    goto :goto_0

    .line 576
    :cond_4
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->refreshOemTiles()V

    .line 578
    :cond_5
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 579
    iget v10, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tickCount:I

    const/16 v11, 0x8

    if-le v10, v11, :cond_6

    sub-long v10, v0, v2

    const-wide/16 v12, 0x50

    cmp-long v10, v10, v12

    if-lez v10, :cond_7

    .line 580
    :cond_6
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "PANEL_TICK_TIMING total="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    sub-long v11, v0, v2

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " network="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    sub-long v2, v4, v2

    invoke-virtual {v10, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " weather="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-long v3, v6, v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " telemetry="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-long v3, v8, v6

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " oem="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-long/2addr v0, v8

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JmgoDashboardV34"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 583
    :cond_7
    iget-object v0, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 584
    return-void
.end method

.method setupTelemetryCards()V
    .locals 16

    .line 353
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dialog:Landroid/app/Dialog;

    const-string v2, "dashboard_long_grid"

    const-string v3, "id"

    invoke-direct {v1, v2, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 354
    instance-of v2, v0, Landroid/widget/GridLayout;

    if-nez v2, :cond_0

    return-void

    .line 355
    :cond_0
    move-object v2, v0

    check-cast v2, Landroid/widget/GridLayout;

    .line 356
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/GridLayout;->suppressLayout(Z)V

    .line 358
    const/4 v4, 0x0

    :try_start_0
    invoke-virtual {v2}, Landroid/widget/GridLayout;->removeAllViews()V

    const/4 v0, 0x3

    invoke-virtual {v2, v0}, Landroid/widget/GridLayout;->setRowCount(I)V

    const/4 v5, 0x2

    invoke-virtual {v2, v5}, Landroid/widget/GridLayout;->setColumnCount(I)V

    invoke-virtual {v2, v4}, Landroid/widget/GridLayout;->setFocusable(Z)V

    .line 359
    iget-object v0, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    if-eqz v0, :cond_1

    iget-object v0, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->clearLower()V

    .line 360
    :cond_1
    const/high16 v0, 0x41100000    # 9.0f

    invoke-direct {v1, v0}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v2, v0}, Landroid/widget/GridLayout;->setTranslationY(F)V

    .line 362
    move v0, v4

    :goto_0
    const/4 v6, 0x6

    if-ge v0, v6, :cond_2

    iget-object v6, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->values:[Landroid/widget/TextView;

    const/4 v7, 0x0

    aput-object v7, v6, v0

    iget-object v6, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->details:[Landroid/widget/TextView;

    aput-object v7, v6, v0

    iget-object v6, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->extras:[Landroid/widget/TextView;

    aput-object v7, v6, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 363
    :cond_2
    move v7, v4

    :goto_1
    if-ge v7, v6, :cond_10

    .line 364
    iget-object v0, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v8, "metric:"

    if-nez v0, :cond_3

    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_3
    iget-object v0, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    invoke-virtual {v0, v7}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->lowerAt(I)Ljava/lang/String;

    move-result-object v0

    :goto_2
    move-object v9, v0

    .line 365
    nop

    .line 366
    invoke-virtual {v9, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v8, -0x1

    if-eqz v0, :cond_4

    .line 367
    const/4 v0, 0x7

    :try_start_2
    invoke-virtual {v9, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 369
    :cond_4
    move v0, v8

    :goto_3
    if-ltz v0, :cond_c

    if-lt v0, v6, :cond_5

    goto/16 :goto_5

    .line 380
    :cond_5
    :try_start_3
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v15, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->context:Landroid/content/Context;

    invoke-direct {v9, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 381
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 382
    const/16 v15, 0x11

    invoke-virtual {v9, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 383
    const/high16 v6, 0x40a00000    # 5.0f

    invoke-direct {v1, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v10

    const/high16 v12, 0x40800000    # 4.0f

    invoke-direct {v1, v12}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v11

    invoke-direct {v1, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    invoke-direct {v1, v12}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v12

    invoke-virtual {v9, v10, v11, v6, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 384
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 386
    const-string v6, "selector_gird_card_item_normal"

    const-string v10, "drawable"

    invoke-direct {v1, v6, v10}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rid(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 387
    if-lez v6, :cond_6

    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    goto :goto_4

    .line 388
    :cond_6
    const v6, 0xdffffff

    const/16 v10, 0xc

    invoke-direct {v1, v6, v4, v10}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 389
    :goto_4
    sget-object v6, Lcom/jmgo/setting/recovery/DashboardTelemetry;->NAMES:[Ljava/lang/String;

    aget-object v6, v6, v0

    const v10, 0x4109999a    # 8.6f

    const v11, -0x5c554a

    invoke-direct {v1, v6, v10, v11, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 390
    const-string v10, "\u2014"

    const/high16 v11, 0x41700000    # 15.0f

    const v12, -0xd0b09

    invoke-direct {v1, v10, v11, v12, v3}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    .line 391
    sget-object v11, Lcom/jmgo/setting/plus/Tr;->s114:Ljava/lang/String;

    invoke-static/range {v11 .. v11}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const v12, -0x2d332e

    const/high16 v13, 0x41000000    # 8.0f

    invoke-direct {v1, v11, v13, v12, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    .line 392
    const-string v14, ""

    invoke-direct {v1, v14, v13, v12, v4}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    .line 393
    if-eq v0, v3, :cond_7

    const/4 v14, 0x5

    if-ne v0, v14, :cond_8

    :cond_7
    const/high16 v14, 0x41800000    # 16.0f

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 394
    :cond_8
    if-ne v0, v5, :cond_9

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 396
    :cond_9
    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 397
    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 398
    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 399
    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 400
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v13, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 401
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 402
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 403
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 404
    iget-object v6, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->values:[Landroid/widget/TextView;

    aput-object v10, v6, v0

    iget-object v6, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->details:[Landroid/widget/TextView;

    aput-object v11, v6, v0

    iget-object v6, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->extras:[Landroid/widget/TextView;

    aput-object v12, v6, v0

    .line 405
    new-instance v0, Landroid/widget/GridLayout$LayoutParams;

    div-int/lit8 v6, v7, 0x2

    invoke-static {v6}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v6

    rem-int/lit8 v8, v7, 0x2

    invoke-static {v8}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v8

    invoke-direct {v0, v6, v8}, Landroid/widget/GridLayout$LayoutParams;-><init>(Landroid/widget/GridLayout$Spec;Landroid/widget/GridLayout$Spec;)V

    .line 406
    const/high16 v6, 0x42ee0000    # 119.0f

    invoke-direct {v1, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    iput v6, v0, Landroid/widget/GridLayout$LayoutParams;->width:I

    const/high16 v6, 0x42580000    # 54.0f

    invoke-direct {v1, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    iput v6, v0, Landroid/widget/GridLayout$LayoutParams;->height:I

    .line 407
    rem-int/lit8 v6, v7, 0x2

    if-nez v6, :cond_a

    const/high16 v6, 0x42080000    # 34.0f

    invoke-direct {v1, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    iput v6, v0, Landroid/widget/GridLayout$LayoutParams;->rightMargin:I

    .line 408
    :cond_a
    const/4 v6, 0x4

    if-ge v7, v6, :cond_b

    const/high16 v6, 0x41300000    # 11.0f

    invoke-direct {v1, v6}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v6

    iput v6, v0, Landroid/widget/GridLayout$LayoutParams;->bottomMargin:I

    .line 409
    :cond_b
    invoke-virtual {v2, v9, v0}, Landroid/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 410
    iget-object v0, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    if-eqz v0, :cond_f

    iget-object v0, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    invoke-virtual {v0, v9, v7}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->registerLower(Landroid/view/View;I)V

    goto :goto_6

    .line 370
    :cond_c
    :goto_5
    iget-object v0, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    invoke-virtual {v0, v9, v7}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->makeLowerCell(Ljava/lang/String;I)Landroid/view/View;

    move-result-object v0

    .line 371
    new-instance v6, Landroid/widget/GridLayout$LayoutParams;

    div-int/lit8 v8, v7, 0x2

    .line 372
    invoke-static {v8}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v8

    rem-int/lit8 v9, v7, 0x2

    invoke-static {v9}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v9

    invoke-direct {v6, v8, v9}, Landroid/widget/GridLayout$LayoutParams;-><init>(Landroid/widget/GridLayout$Spec;Landroid/widget/GridLayout$Spec;)V

    .line 373
    const/high16 v8, 0x42ee0000    # 119.0f

    invoke-direct {v1, v8}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v8

    iput v8, v6, Landroid/widget/GridLayout$LayoutParams;->width:I

    const/high16 v8, 0x42580000    # 54.0f

    invoke-direct {v1, v8}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v8

    iput v8, v6, Landroid/widget/GridLayout$LayoutParams;->height:I

    .line 374
    rem-int/lit8 v8, v7, 0x2

    if-nez v8, :cond_d

    const/high16 v8, 0x42080000    # 34.0f

    invoke-direct {v1, v8}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v8

    iput v8, v6, Landroid/widget/GridLayout$LayoutParams;->rightMargin:I

    .line 375
    :cond_d
    const/4 v8, 0x4

    if-ge v7, v8, :cond_e

    const/high16 v8, 0x41300000    # 11.0f

    invoke-direct {v1, v8}, Lcom/jmgo/setting/recovery/DashboardTelemetry;->dp(F)I

    move-result v8

    iput v8, v6, Landroid/widget/GridLayout$LayoutParams;->bottomMargin:I

    .line 376
    :cond_e
    invoke-virtual {v2, v0, v6}, Landroid/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 377
    iget-object v6, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    if-eqz v6, :cond_f

    iget-object v6, v1, Lcom/jmgo/setting/recovery/DashboardTelemetry;->customizer:Lcom/jmgo/setting/recovery/DashboardCustomizer;

    invoke-virtual {v6, v0, v7}, Lcom/jmgo/setting/recovery/DashboardCustomizer;->registerLower(Landroid/view/View;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 363
    :cond_f
    :goto_6
    add-int/lit8 v7, v7, 0x1

    const/4 v6, 0x6

    goto/16 :goto_1

    .line 412
    :cond_10
    invoke-virtual {v2, v4}, Landroid/widget/GridLayout;->suppressLayout(Z)V

    .line 413
    return-void

    .line 412
    :catchall_0
    move-exception v0

    invoke-virtual {v2, v4}, Landroid/widget/GridLayout;->suppressLayout(Z)V

    throw v0
.end method
