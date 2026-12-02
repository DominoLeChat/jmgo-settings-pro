.class public final Lcom/jmgo/setting/recovery/OutdoorWeather;
.super Ljava/lang/Object;
.source "OutdoorWeather.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;
    }
.end annotation


# static fields
.field private static final ATTEMPT:Ljava/lang/String; = "attempt"

.field private static final CACHE_KEY:Ljava/lang/String; = "key"

.field private static final CITY:Ljava/lang/String; = "city"

.field private static final HOUR:J = 0x36ee80L

.field private static final IO:Ljava/util/concurrent/ExecutorService;

.field private static final LAT:Ljava/lang/String; = "lat"

.field private static final LON:Ljava/lang/String; = "lon"

.field private static final MAIN:Landroid/os/Handler;

.field private static final MET:Ljava/lang/String; = "MET Norway"

.field private static final METEO:Ljava/lang/String; = "Open-Meteo"

.field private static final PREF:Ljava/lang/String; = "jmgo_weather_v1"

.field private static final PROVIDER:Ljava/lang/String; = "provider"

.field private static final RETRY:J = 0xdbba0L

.field private static final SUCCESS:Ljava/lang/String; = "success"

.field private static final SYMBOL:Ljava/lang/String; = "weather_symbol"

.field private static final TAG:Ljava/lang/String; = "JMGO_OutsideTemp"

.field private static final VALUE:Ljava/lang/String; = "temperature"

.field private static labelRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile pending:Z

.field private static symbolRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/jmgo/setting/recovery/WeatherGlyph;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 41
    new-instance v0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda6;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/OutdoorWeather;->IO:Ljava/util/concurrent/ExecutorService;

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/OutdoorWeather;->MAIN:Landroid/os/Handler;

    .line 45
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/jmgo/setting/recovery/OutdoorWeather;->labelRef:Ljava/lang/ref/WeakReference;

    .line 46
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/jmgo/setting/recovery/OutdoorWeather;->symbolRef:Ljava/lang/ref/WeakReference;

    .line 47
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/OutdoorWeather;->pending:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachGeneral(Landroid/view/View;)V
    .locals 11

    .line 90
    const-string v0, "JMGO_OutsideTemp"

    instance-of v1, p0, Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    return-void

    .line 92
    :cond_0
    :try_start_0
    check-cast p0, Landroid/widget/LinearLayout;

    .line 93
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 94
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 95
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 96
    const/16 v3, 0xd

    invoke-static {v1, v3}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0xc

    invoke-static {v1, v5}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v2, v4, v7, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 97
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-static {v1}, Lcom/jmgo/setting/recovery/OutdoorWeather;->rowBg(Landroid/content/Context;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 98
    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s472:Ljava/lang/String;

    invoke-static {v1, v6, v3, v7}, Lcom/jmgo/setting/recovery/OutdoorWeather;->tv(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v3

    .line 99
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 100
    invoke-static {v1}, Lcom/jmgo/setting/recovery/OutdoorWeather;->city(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6, v5, v7}, Lcom/jmgo/setting/recovery/OutdoorWeather;->tv(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v6

    .line 101
    const v8, -0x3a4335

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 102
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 103
    const/16 v4, 0x15

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 104
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x2a

    invoke-static {v1, v8}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v9

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v4, v7, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x68

    invoke-static {v1, v4}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v1, v8}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-direct {v3, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    new-instance v3, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda7;

    invoke-direct {v3, v1, v6}, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda7;-><init>(Landroid/content/Context;Landroid/widget/TextView;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x10e

    invoke-static {v1, v4}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v6, 0x2c

    invoke-static {v1, v6}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 108
    invoke-static {v1, v5}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/4 v4, 0x6

    invoke-static {v1, v4}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 109
    const/4 v4, 0x3

    invoke-static {v1, v4}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 110
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {p0, v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 111
    const-string p0, "General added native-looking outdoor weather row"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 112
    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v1, "Failed to inject weather General row"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 113
    :goto_0
    return-void
.end method

.method private static bg(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 67
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 68
    const/4 p1, 0x7

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method public static bindClock(Landroid/widget/TextView;Lcom/jmgo/setting/recovery/WeatherGlyph;)V
    .locals 1

    .line 116
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/jmgo/setting/recovery/OutdoorWeather;->labelRef:Ljava/lang/ref/WeakReference;

    .line 117
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/jmgo/setting/recovery/OutdoorWeather;->symbolRef:Ljava/lang/ref/WeakReference;

    .line 118
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/jmgo/setting/recovery/OutdoorWeather;->repaint(Landroid/content/Context;)V

    .line 119
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->refresh(Landroid/content/Context;)V

    .line 120
    return-void
.end method

.method private static city(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 52
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "city"

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s473:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static conditionMet(Ljava/lang/String;)I
    .locals 1

    .line 226
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 227
    :goto_0
    const-string v0, "thunder"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x5

    return p0

    .line 228
    :cond_1
    const-string v0, "snow"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "sleet"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_3

    .line 229
    :cond_2
    const-string v0, "rain"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "drizzle"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_2

    .line 230
    :cond_3
    const-string v0, "fog"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p0, 0x6

    return p0

    .line 231
    :cond_4
    const-string v0, "partlycloudy"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "fair"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_1

    .line 232
    :cond_5
    const-string v0, "cloudy"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 p0, 0x2

    return p0

    .line 233
    :cond_6
    const-string v0, "clearsky"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x0

    return p0

    .line 234
    :cond_7
    const/4 p0, -0x1

    return p0

    .line 231
    :cond_8
    :goto_1
    const/4 p0, 0x1

    return p0

    .line 229
    :cond_9
    :goto_2
    const/4 p0, 0x3

    return p0

    .line 228
    :cond_a
    :goto_3
    const/4 p0, 0x4

    return p0
.end method

.method private static conditionWmo(I)I
    .locals 2

    .line 215
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 216
    :cond_0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_c

    const/4 v1, 0x2

    if-ne p0, v1, :cond_1

    goto :goto_1

    .line 217
    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    return v1

    .line 218
    :cond_2
    const/16 v1, 0x2d

    if-eq p0, v1, :cond_b

    const/16 v1, 0x30

    if-ne p0, v1, :cond_3

    goto :goto_0

    .line 219
    :cond_3
    const/16 v1, 0x5f

    if-lt p0, v1, :cond_4

    const/16 v1, 0x63

    if-gt p0, v1, :cond_4

    const/4 p0, 0x5

    return p0

    .line 220
    :cond_4
    const/16 v1, 0x47

    if-lt p0, v1, :cond_5

    const/16 v1, 0x4d

    if-le p0, v1, :cond_6

    :cond_5
    const/16 v1, 0x55

    if-lt p0, v1, :cond_7

    const/16 v1, 0x56

    if-gt p0, v1, :cond_7

    :cond_6
    const/4 p0, 0x4

    return p0

    .line 221
    :cond_7
    const/16 v1, 0x33

    if-lt p0, v1, :cond_8

    const/16 v1, 0x43

    if-le p0, v1, :cond_9

    :cond_8
    const/16 v1, 0x50

    if-lt p0, v1, :cond_a

    const/16 v1, 0x52

    if-gt p0, v1, :cond_a

    :cond_9
    return v0

    .line 222
    :cond_a
    const/4 p0, -0x1

    return p0

    .line 218
    :cond_b
    :goto_0
    const/4 p0, 0x6

    return p0

    .line 216
    :cond_c
    :goto_1
    return v0
.end method

.method private static dataSource(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 64
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "last_successful_source"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->provider(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 51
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

.method private static focusBg(Landroid/content/Context;)Landroid/graphics/drawable/StateListDrawable;
    .locals 4

    .line 71
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 72
    const v1, 0x101009c

    filled-new-array {v1}, [I

    move-result-object v1

    const v2, -0x9da899

    const v3, -0x111d11

    invoke-static {p0, v2, v3}, Lcom/jmgo/setting/recovery/OutdoorWeather;->bg(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 73
    const/4 v1, 0x0

    new-array v1, v1, [I

    const v2, -0xcccec4

    const v3, -0xaeb7ae

    invoke-static {p0, v2, v3}, Lcom/jmgo/setting/recovery/OutdoorWeather;->bg(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 74
    return-object v0
.end method

.method private static interval(Ljava/lang/String;)J
    .locals 2

    .line 61
    const-string v0, "MET Norway"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-wide/32 v0, 0xa4cb80

    goto :goto_0

    :cond_0
    const-wide/32 v0, 0x36ee80

    :goto_0
    return-wide v0
.end method

.method private static json(Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 190
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 191
    const/16 v0, 0x1964

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v0, "GET"

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 192
    const-string v0, "User-Agent"

    const-string v1, "JMGO-Projector-Weather/1.0 (home projector; weather app)"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    const-string v0, "Accept"

    const-string v1, "application/json"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    :try_start_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 196
    const/16 v1, 0xc8

    if-ne v0, v1, :cond_4

    .line 197
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 198
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 199
    const/16 v2, 0x2000

    :try_start_1
    new-array v2, v2, [B

    .line 200
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    .line 201
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    add-int/2addr v4, v3

    if-gt v4, p1, :cond_0

    .line 202
    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 201
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "API response too large"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 204
    :cond_1
    if-eqz v1, :cond_2

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 205
    :cond_2
    new-instance p1, Lorg/json/JSONObject;

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 206
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 205
    return-object p1

    .line 198
    :catchall_0
    move-exception p1

    if-eqz v1, :cond_3

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw p1

    .line 196
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Weather API HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 206
    :catchall_2
    move-exception p1

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p1
.end method

.method private static key(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    .line 55
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 56
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->provider(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "lat"

    const-string v3, "55.16110"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "lon"

    const-string v2, "61.42877"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$attachGeneral$1(Landroid/content/Context;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 106
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OutdoorWeather;->showSettings(Landroid/content/Context;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic lambda$refresh$2(Landroid/content/Context;)V
    .locals 0

    .line 186
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->repaint(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$refresh$3(Ljava/lang/String;DDLjava/lang/String;Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .locals 6

    .line 166
    const-string v0, " "

    const-string v1, "MET Norway"

    const-string v2, "JMGO_OutsideTemp"

    .line 168
    const/4 v3, 0x0

    :try_start_0
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-static {p1, p2, p3, p4}, Lcom/jmgo/setting/recovery/OutdoorWeather;->metNorway(DD)Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {p1, p2, p3, p4}, Lcom/jmgo/setting/recovery/OutdoorWeather;->openMeteo(DD)Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 175
    :goto_0
    goto :goto_1

    .line 185
    :catchall_0
    move-exception p0

    goto/16 :goto_2

    .line 169
    :catch_0
    move-exception v4

    .line 170
    :try_start_1
    const-string v5, "Open-Meteo"

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 172
    const-string p0, "Open-Meteo unavailable, trying MET Norway failover"

    invoke-static {v2, p0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 173
    invoke-static {p1, p2, p3, p4}, Lcom/jmgo/setting/recovery/OutdoorWeather;->metNorway(DD)Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;

    move-result-object p1

    .line 174
    move-object p0, v1

    .line 176
    :goto_1
    iget-wide p2, p1, Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;->temperature:D

    invoke-static {p2, p3}, Ljava/lang/Double;->isFinite(D)Z

    move-result p2

    if-eqz p2, :cond_2

    iget-wide p2, p1, Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;->temperature:D

    const-wide/high16 v4, -0x3fa7000000000000L    # -100.0

    cmpg-double p2, p2, v4

    if-ltz p2, :cond_2

    iget-wide p2, p1, Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;->temperature:D

    const-wide v4, 0x4052c00000000000L    # 75.0

    cmpl-double p2, p2, v4

    if-gtz p2, :cond_2

    .line 178
    iget-wide p2, p1, Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;->temperature:D

    invoke-static {p2, p3}, Ljava/lang/Math;->round(D)J

    move-result-wide p2

    long-to-int p2, p2

    .line 179
    invoke-static {p6}, Lcom/jmgo/setting/recovery/OutdoorWeather;->key(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p5, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 180
    invoke-interface {p7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string p4, "temperature"

    invoke-interface {p3, p4, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string p4, "weather_symbol"

    iget p1, p1, Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;->condition:I

    invoke-interface {p3, p4, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p3, "key"

    invoke-interface {p1, p3, p5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p3, "last_successful_source"

    .line 181
    invoke-interface {p1, p3, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p3, "success"

    .line 182
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p4

    invoke-interface {p1, p3, p4, p5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 183
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Updated "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p6}, Lcom/jmgo/setting/recovery/OutdoorWeather;->city(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "C"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 186
    :cond_1
    sput-boolean v3, Lcom/jmgo/setting/recovery/OutdoorWeather;->pending:Z

    sget-object p0, Lcom/jmgo/setting/recovery/OutdoorWeather;->MAIN:Landroid/os/Handler;

    new-instance p1, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda0;

    invoke-direct {p1, p6}, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    goto :goto_3

    .line 177
    :cond_2
    :try_start_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Invalid temperature"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 170
    :cond_3
    throw v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 185
    :goto_2
    :try_start_3
    const-string p1, "Weather request failed; no synthetic values"

    invoke-static {v2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 186
    sput-boolean v3, Lcom/jmgo/setting/recovery/OutdoorWeather;->pending:Z

    sget-object p0, Lcom/jmgo/setting/recovery/OutdoorWeather;->MAIN:Landroid/os/Handler;

    new-instance p1, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda0;

    invoke-direct {p1, p6}, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    :goto_3
    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 187
    return-void

    .line 186
    :catchall_1
    move-exception p0

    sput-boolean v3, Lcom/jmgo/setting/recovery/OutdoorWeather;->pending:Z

    sget-object p1, Lcom/jmgo/setting/recovery/OutdoorWeather;->MAIN:Landroid/os/Handler;

    new-instance p2, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda0;

    invoke-direct {p2, p6}, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    throw p0
.end method

.method static synthetic lambda$showSettings$10(Ljava/lang/String;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 8

    .line 322
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://geocoding-api.open-meteo.com/v1/search?name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "UTF-8"

    .line 323
    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s474:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 324
    const v0, 0x14c08

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->json(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "results"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 325
    sget-object p0, Lcom/jmgo/setting/recovery/OutdoorWeather;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda4;

    move-object v1, v0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda4;-><init>(Landroid/app/Dialog;Lorg/json/JSONArray;Landroid/widget/TextView;Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 353
    goto :goto_0

    .line 350
    :catchall_0
    move-exception p0

    .line 351
    sget-object p3, Lcom/jmgo/setting/recovery/OutdoorWeather;->MAIN:Landroid/os/Handler;

    new-instance p4, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda5;

    invoke-direct {p4, p1, p2}, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda5;-><init>(Landroid/app/Dialog;Landroid/widget/TextView;)V

    invoke-virtual {p3, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 352
    const-string p1, "JMGO_OutsideTemp"

    const-string p2, "City geocoding failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 354
    :goto_0
    return-void
.end method

.method static synthetic lambda$showSettings$11(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/app/Dialog;Landroid/content/Context;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 7

    .line 317
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 318
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    const/4 p6, 0x2

    if-lt p0, p6, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p6, 0x64

    if-le p0, p6, :cond_0

    goto :goto_0

    .line 319
    :cond_0
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s475:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 320
    sget-object p0, Lcom/jmgo/setting/recovery/OutdoorWeather;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance p6, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda10;

    move-object v0, p6

    move-object v2, p3

    move-object v3, p1

    move-object v4, p4

    move-object v5, p2

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda10;-><init>(Ljava/lang/String;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-interface {p0, p6}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 355
    return-void

    .line 318
    :cond_1
    :goto_0
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s476:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showSettings$4(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;Landroid/app/Dialog;Landroid/view/View;)V
    .locals 2

    .line 289
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p4

    invoke-interface {p4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p4

    const-string v0, "provider"

    invoke-interface {p4, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p4, "attempt"

    const-wide/16 v0, 0x0

    invoke-interface {p1, p4, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 290
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->city(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->repaint(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->refresh(Landroid/content/Context;)V

    .line 291
    invoke-virtual {p3}, Landroid/app/Dialog;->dismiss()V

    invoke-static {p0, p2}, Lcom/jmgo/setting/recovery/OutdoorWeather;->showSettings(Landroid/content/Context;Landroid/widget/TextView;)V

    .line 292
    return-void
.end method

.method static synthetic lambda$showSettings$5(Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 313
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 314
    invoke-virtual {p1}, Landroid/widget/TextView;->performClick()Z

    .line 315
    return-void
.end method

.method static synthetic lambda$showSettings$6(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 312
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p3

    invoke-interface {p3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda11;

    invoke-direct {v0, p1, p2}, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda11;-><init>(Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-static {p0, p3, v0}, Lcom/jmgo/setting/recovery/WeatherCityKeyboard;->show(Landroid/content/Context;Ljava/lang/String;Lcom/jmgo/setting/recovery/WeatherCityKeyboard$Accept;)V

    return-void
.end method

.method static synthetic lambda$showSettings$7(Landroid/content/Context;Ljava/lang/String;DDLandroid/widget/TextView;Landroid/app/Dialog;Landroid/view/View;)V
    .locals 1

    .line 341
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p8

    invoke-interface {p8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p8

    const-string v0, "city"

    invoke-interface {p8, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object p8, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 342
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "%.5f"

    invoke-static {p8, p3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string p8, "lat"

    invoke-interface {p1, p8, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 343
    invoke-static {p4, p5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p4

    filled-new-array {p4}, [Ljava/lang/Object;

    move-result-object p4

    invoke-static {p2, p3, p4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "lon"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 344
    const-string p2, "attempt"

    const-wide/16 p3, 0x0

    invoke-interface {p1, p2, p3, p4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 345
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->city(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p6, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 346
    invoke-virtual {p7}, Landroid/app/Dialog;->dismiss()V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->repaint(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->refresh(Landroid/content/Context;)V

    .line 347
    return-void
.end method

.method static synthetic lambda$showSettings$8(Landroid/app/Dialog;Lorg/json/JSONArray;Landroid/widget/TextView;Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 16

    .line 326
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v10, p3

    invoke-virtual/range {p0 .. p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 327
    :cond_0
    if-eqz v0, :cond_6

    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_2

    .line 328
    :cond_1
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s477:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 329
    const/4 v11, 0x0

    move v12, v11

    :goto_0
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v12, v1, :cond_5

    .line 330
    invoke-virtual {v0, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_2

    move-object/from16 v14, p4

    goto/16 :goto_1

    .line 331
    :cond_2
    const-string v2, "name"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v2, "admin1"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "country"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 332
    const-string v5, "latitude"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v1, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    const-string v5, "longitude"

    invoke-virtual {v1, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    .line 333
    invoke-static {v8, v9}, Ljava/lang/Double;->isFinite(D)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {v6, v7}, Ljava/lang/Double;->isFinite(D)Z

    move-result v1

    if-nez v1, :cond_3

    move-object/from16 v14, p4

    goto/16 :goto_1

    .line 334
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " \u00b7 "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xe

    invoke-static {v10, v1, v2, v11}, Lcom/jmgo/setting/recovery/OutdoorWeather;->tv(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v13

    .line 335
    const/4 v1, 0x1

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 336
    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 337
    invoke-static/range {p3 .. p3}, Lcom/jmgo/setting/recovery/OutdoorWeather;->focusBg(Landroid/content/Context;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0xc

    invoke-static {v10, v1}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v2, 0x8

    invoke-static {v10, v2}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v13, v1, v11, v2, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 338
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x2b

    invoke-static {v10, v2}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v4, -0x1

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 339
    const/4 v2, 0x5

    invoke-static {v10, v2}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    move-object/from16 v14, p4

    invoke-virtual {v14, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 340
    new-instance v15, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda9;

    move-object v1, v15

    move-object/from16 v2, p3

    move-wide v4, v8

    move-object/from16 v8, p5

    move-object/from16 v9, p0

    invoke-direct/range {v1 .. v9}, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda9;-><init>(Landroid/content/Context;Ljava/lang/String;DDLandroid/widget/TextView;Landroid/app/Dialog;)V

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 333
    :cond_4
    move-object/from16 v14, p4

    .line 329
    :goto_1
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_0

    .line 349
    :cond_5
    return-void

    .line 327
    :cond_6
    :goto_2
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s478:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showSettings$9(Landroid/app/Dialog;Landroid/widget/TextView;)V
    .locals 0

    .line 351
    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s479:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 42
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "jmgo-weather-https"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method private static metNorway(DD)Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://api.met.no/weatherapi/locationforecast/2.0/compact?lat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 245
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.4f"

    invoke-static {v1, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "&lon="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 246
    const p1, 0x124f80

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OutdoorWeather;->json(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "properties"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "timeseries"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 247
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 248
    nop

    .line 249
    const-wide v0, 0x7fffffffffffffffL

    const/4 p3, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 250
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 251
    const-string v4, "time"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/time/Instant;->parse(Ljava/lang/CharSequence;)Ljava/time/Instant;

    move-result-object v4

    invoke-virtual {v4}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v4

    .line 252
    sub-long v6, v4, p1

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    .line 253
    cmp-long v8, v6, v0

    if-gez v8, :cond_3

    .line 254
    nop

    .line 255
    const-string p3, "data"

    invoke-virtual {v3, p3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p3

    .line 256
    const-string v0, "next_1_hours"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 257
    if-nez v0, :cond_0

    const-string v0, "next_6_hours"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 258
    :cond_0
    const-string v1, ""

    if-nez v0, :cond_1

    :goto_1
    goto :goto_2

    :cond_1
    const-string v3, "summary"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_2

    goto :goto_1

    .line 259
    :cond_2
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "symbol_code"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 260
    :goto_2
    new-instance v0, Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;

    const-string v3, "instant"

    invoke-virtual {p3, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p3

    const-string v3, "details"

    invoke-virtual {p3, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p3

    .line 261
    const-string v3, "air_temperature"

    invoke-virtual {p3, v3}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v8

    invoke-static {v1}, Lcom/jmgo/setting/recovery/OutdoorWeather;->conditionMet(Ljava/lang/String;)I

    move-result p3

    invoke-direct {v0, v8, v9, p3}, Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;-><init>(DI)V

    move-object p3, v0

    move-wide v0, v6

    .line 263
    :cond_3
    const-wide/32 v6, 0xa4cb80

    add-long/2addr v6, p1

    cmp-long v3, v4, v6

    if-lez v3, :cond_4

    goto :goto_3

    .line 249
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 265
    :cond_5
    :goto_3
    const-wide/32 p0, 0x6ddd00

    cmp-long p0, v0, p0

    if-gtz p0, :cond_6

    if-eqz p3, :cond_6

    .line 266
    return-object p3

    .line 265
    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "No relevant MET forecast point"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static openMeteo(DD)Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://api.open-meteo.com/v1/forecast?latitude="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "&longitude="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "&current=temperature_2m,weather_code&temperature_unit=celsius"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 239
    const p1, 0x249f0

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OutdoorWeather;->json(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "current"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 240
    new-instance p1, Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;

    const-string p2, "temperature_2m"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide p2

    .line 241
    const-string v0, "weather_code"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->conditionWmo(I)I

    move-result p0

    invoke-direct {p1, p2, p3, p0}, Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;-><init>(DI)V

    .line 240
    return-object p1
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 50
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_weather_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static provider(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 53
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "provider"

    const-string v1, "Open-Meteo"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static refresh(Landroid/content/Context;)V
    .locals 17

    .line 141
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    .line 142
    invoke-static {v7}, Lcom/jmgo/setting/recovery/OutdoorWeather;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v8

    .line 143
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string v2, "success"

    const-wide/16 v3, 0x0

    invoke-interface {v8, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    const-string v2, "attempt"

    invoke-interface {v8, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v9

    .line 144
    invoke-static {v7}, Lcom/jmgo/setting/recovery/OutdoorWeather;->key(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    .line 145
    sget-boolean v12, Lcom/jmgo/setting/recovery/OutdoorWeather;->pending:Z

    if-eqz v12, :cond_0

    return-void

    .line 146
    :cond_0
    const-string v12, "key"

    const-string v13, ""

    invoke-interface {v8, v12, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    const-string v14, "weather_symbol"

    if-eqz v12, :cond_1

    .line 147
    invoke-interface {v8, v14}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_1

    cmp-long v12, v0, v5

    if-ltz v12, :cond_1

    sub-long v5, v0, v5

    invoke-static {v7}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dataSource(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/jmgo/setting/recovery/OutdoorWeather;->interval(Ljava/lang/String;)J

    move-result-wide v15

    cmp-long v5, v5, v15

    if-gez v5, :cond_1

    return-void

    .line 150
    :cond_1
    const-string v5, "symbol_attempt"

    invoke-interface {v8, v5, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 151
    const-string v6, "attempt_config"

    invoke-interface {v8, v6, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    .line 152
    if-eqz v12, :cond_3

    .line 153
    invoke-interface {v8, v14}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v12

    const-wide/32 v13, 0xdbba0

    if-eqz v12, :cond_2

    .line 154
    cmp-long v3, v0, v9

    if-ltz v3, :cond_3

    sub-long v3, v0, v9

    cmp-long v3, v3, v13

    if-gez v3, :cond_3

    return-void

    .line 155
    :cond_2
    cmp-long v9, v0, v3

    if-ltz v9, :cond_3

    sub-long v3, v0, v3

    cmp-long v3, v3, v13

    if-gez v3, :cond_3

    return-void

    .line 157
    :cond_3
    const/4 v3, 0x1

    sput-boolean v3, Lcom/jmgo/setting/recovery/OutdoorWeather;->pending:Z

    .line 158
    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v5, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 159
    invoke-interface {v0, v6, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 160
    invoke-static {v7}, Lcom/jmgo/setting/recovery/OutdoorWeather;->provider(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 161
    const-string v0, "lat"

    const-string v2, "55.16110"

    invoke-interface {v8, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 162
    const-string v0, "lon"

    const-string v4, "61.42877"

    invoke-interface {v8, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    .line 163
    sget-object v9, Lcom/jmgo/setting/recovery/OutdoorWeather;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v10, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda8;

    move-object v0, v10

    move-object v6, v11

    invoke-direct/range {v0 .. v8}, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda8;-><init>(Ljava/lang/String;DDLjava/lang/String;Landroid/content/Context;Landroid/content/SharedPreferences;)V

    invoke-interface {v9, v10}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 188
    return-void
.end method

.method public static repaint(Landroid/content/Context;)V
    .locals 10

    .line 122
    sget-object v0, Lcom/jmgo/setting/recovery/OutdoorWeather;->labelRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 123
    if-nez v0, :cond_0

    return-void

    .line 124
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 125
    const-string v2, "success"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 126
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->key(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v7, "key"

    const-string v8, ""

    invoke-interface {v1, v7, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v7, 0x0

    if-eqz v2, :cond_1

    cmp-long v2, v5, v3

    if-lez v2, :cond_1

    .line 127
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v2, v2, v5

    if-ltz v2, :cond_1

    .line 128
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v5

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dataSource(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/jmgo/setting/recovery/OutdoorWeather;->interval(Ljava/lang/String;)J

    move-result-wide v4

    const-wide/32 v8, 0x36ee80

    add-long/2addr v4, v8

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    move v2, v7

    .line 129
    :goto_0
    sget-object v3, Lcom/jmgo/setting/recovery/OutdoorWeather;->symbolRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/jmgo/setting/recovery/WeatherGlyph;

    .line 130
    const/4 v4, -0x1

    if-nez v2, :cond_3

    .line 131
    const-string p0, "\u2014\u00b0"

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s480:Ljava/lang/String;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 132
    if-eqz v3, :cond_2

    invoke-virtual {v3, v4}, Lcom/jmgo/setting/recovery/WeatherGlyph;->setCondition(I)V

    .line 133
    :cond_2
    return-void

    .line 135
    :cond_3
    const-string v2, "temperature"

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 136
    const-string v5, "\u00b0"

    new-instance v6, Ljava/lang/StringBuilder;

    if-lez v2, :cond_4

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "+"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    goto :goto_1

    :cond_4
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    :goto_1
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->city(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s481:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dataSource(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 138
    if-eqz v3, :cond_5

    const-string p0, "weather_symbol"

    invoke-interface {v1, p0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v3, p0}, Lcom/jmgo/setting/recovery/WeatherGlyph;->setCondition(I)V

    .line 139
    :cond_5
    return-void
.end method

.method private static rowBg(Landroid/content/Context;)Landroid/graphics/drawable/StateListDrawable;
    .locals 4

    .line 77
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 78
    const v1, 0x101009c

    filled-new-array {v1}, [I

    move-result-object v1

    const v2, -0x9da899

    const v3, -0x111d11

    invoke-static {p0, v2, v3}, Lcom/jmgo/setting/recovery/OutdoorWeather;->bg(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 79
    const/4 v1, 0x0

    new-array v2, v1, [I

    invoke-static {p0, v1, v1}, Lcom/jmgo/setting/recovery/OutdoorWeather;->bg(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 80
    return-object v0
.end method

.method private static showSettings(Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 17

    .line 270
    move-object/from16 v0, p0

    const-string v1, "Open-Meteo"

    :try_start_0
    invoke-static/range {p0 .. p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 271
    :cond_0
    new-instance v8, Landroid/app/Dialog;

    invoke-direct {v8, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v8, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 272
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 273
    const/16 v3, 0x13

    invoke-static {v0, v3}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0xd

    invoke-static {v0, v5}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v0, v3}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v7, 0xf

    invoke-static {v0, v7}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v9, v4, v6, v3, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 274
    const v3, -0xd6d9d1

    const v4, -0x889687

    invoke-static {v0, v3, v4}, Lcom/jmgo/setting/recovery/OutdoorWeather;->bg(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 275
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s472:Ljava/lang/String;

    const/16 v4, 0x14

    invoke-static {v0, v3, v4, v2}, Lcom/jmgo/setting/recovery/OutdoorWeather;->tv(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v3

    .line 276
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x28

    invoke-static {v0, v6}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v6

    const/4 v10, -0x1

    invoke-direct {v4, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s482:Ljava/lang/String;

    const/16 v4, 0xc

    const/4 v6, 0x0

    invoke-static {v0, v3, v4, v6}, Lcom/jmgo/setting/recovery/OutdoorWeather;->tv(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v3

    .line 278
    const v11, -0x404e42

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 279
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s483:Ljava/lang/String;

    invoke-static {v0, v3, v7, v2}, Lcom/jmgo/setting/recovery/OutdoorWeather;->tv(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v3

    .line 280
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x22

    invoke-static {v0, v12}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-direct {v11, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 281
    const-string v3, "MET Norway"

    filled-new-array {v1, v3}, [Ljava/lang/String;

    move-result-object v3

    move v11, v6

    :goto_0
    const/16 v13, 0x2a

    const/16 v14, 0xe

    const/4 v15, 0x2

    if-ge v11, v15, :cond_3

    aget-object v15, v3, v11

    .line 282
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_1

    sget-object v16, Lcom/jmgo/setting/plus/Tr;->s484:Ljava/lang/String;

    goto :goto_1

    :cond_1
    sget-object v16, Lcom/jmgo/setting/plus/Tr;->s485:Ljava/lang/String;

    :goto_1
    move-object/from16 v12, v16

    .line 283
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->provider(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    const-string v7, "\u25cf  "

    goto :goto_2

    :cond_2
    const-string v7, "\u25cb  "

    :goto_2
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4, v14, v6}, Lcom/jmgo/setting/recovery/OutdoorWeather;->tv(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v4

    .line 284
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setClickable(Z)V

    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->focusBg(Landroid/content/Context;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 285
    invoke-static {v0, v5}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v12, 0x8

    invoke-static {v0, v12}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v4, v7, v6, v12, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 286
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v13}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-direct {v7, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v12, 0x6

    invoke-static {v0, v12}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v12

    iput v12, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 287
    invoke-virtual {v9, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 288
    new-instance v7, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda1;

    move-object/from16 v12, p1

    invoke-direct {v7, v0, v15, v12, v8}, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;Landroid/app/Dialog;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 281
    add-int/lit8 v11, v11, 0x1

    const/16 v4, 0xc

    const/16 v7, 0xf

    const/16 v12, 0x22

    goto :goto_0

    .line 294
    :cond_3
    move-object/from16 v12, p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s486:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->city(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v14, v2}, Lcom/jmgo/setting/recovery/OutdoorWeather;->tv(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    .line 295
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v13}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-direct {v3, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->city(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0xf

    invoke-static {v0, v1, v3, v2}, Lcom/jmgo/setting/recovery/OutdoorWeather;->tv(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v4

    .line 297
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 298
    const/16 v1, 0xc

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v4, v3, v6, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 299
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setClickable(Z)V

    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->focusBg(Landroid/content/Context;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 300
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x30

    invoke-static {v0, v3}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v1, v10, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 301
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s487:Ljava/lang/String;

    const/16 v3, 0xf

    invoke-static {v0, v1, v3, v2}, Lcom/jmgo/setting/recovery/OutdoorWeather;->tv(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v11

    .line 302
    const/16 v1, 0x11

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 303
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/OutdoorWeather;->focusBg(Landroid/content/Context;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 304
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x2c

    invoke-static {v0, v3}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v1, v10, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 305
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s488:Ljava/lang/String;

    const/16 v3, 0xc

    invoke-static {v0, v1, v3, v6}, Lcom/jmgo/setting/recovery/OutdoorWeather;->tv(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v3

    .line 306
    const v1, -0x3c4736

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 307
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s489:Ljava/lang/String;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 308
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x22

    invoke-static {v0, v5}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-direct {v1, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 309
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 310
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v6}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-virtual {v1, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 311
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v2, v10, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    new-instance v1, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0, v4, v11}, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 316
    new-instance v10, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda3;

    move-object v1, v10

    move-object v2, v4

    move-object v4, v5

    move-object v5, v8

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-direct/range {v1 .. v7}, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda3;-><init>(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/app/Dialog;Landroid/content/Context;Landroid/widget/TextView;)V

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 356
    invoke-virtual {v8}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-nez v1, :cond_4

    return-void

    .line 357
    :cond_4
    const/16 v2, 0x7f6

    invoke-virtual {v1, v2}, Landroid/view/Window;->setType(I)V

    .line 358
    invoke-virtual {v1, v15}, Landroid/view/Window;->addFlags(I)V

    .line 359
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    const v3, 0x3f1eb852    # 0.62f

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 360
    invoke-virtual {v8, v9}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 361
    invoke-virtual {v8}, Landroid/app/Dialog;->show()V

    .line 362
    const/16 v2, 0x230

    invoke-static {v0, v2}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0x1f4

    invoke-static {v0, v3}, Lcom/jmgo/setting/recovery/OutdoorWeather;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v1, v2, v0}, Landroid/view/Window;->setLayout(II)V

    .line 363
    const/4 v0, 0x3

    invoke-virtual {v1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 364
    invoke-virtual {v11}, Landroid/widget/TextView;->requestFocus()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 365
    goto :goto_3

    :catchall_0
    move-exception v0

    const-string v1, "JMGO_OutsideTemp"

    const-string v2, "Weather settings could not open"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 366
    :goto_3
    return-void
.end method

.method private static tv(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 1

    .line 83
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p0, -0xe1610

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 84
    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 85
    if-eqz p3, :cond_0

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 86
    :cond_0
    return-object v0
.end method
