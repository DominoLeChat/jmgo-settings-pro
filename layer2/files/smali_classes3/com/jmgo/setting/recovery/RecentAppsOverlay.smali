.class public final Lcom/jmgo/setting/recovery/RecentAppsOverlay;
.super Ljava/lang/Object;
.source "RecentAppsOverlay.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "JMGO_N5_RecentsOverlay"

.field private static columns:I

.field private static overlay:Landroid/view/View;

.field private static owner:Landroid/accessibilityservice/AccessibilityService;

.field private static packages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static selected:I

.field private static final tiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/LinearLayout;",
            ">;"
        }
    .end annotation
.end field

.field private static windowManager:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 33
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->MAIN:Landroid/os/Handler;

    .line 37
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->tiles:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static background(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 91
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 92
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 93
    invoke-static {p2}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 94
    if-eqz p1, :cond_0

    const/4 p0, 0x2

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result p0

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 95
    :cond_0
    return-object v0
.end method

.method private static close()V
    .locals 3

    .line 273
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->overlay:Landroid/view/View;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->windowManager:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    .line 274
    :try_start_0
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->windowManager:Landroid/view/WindowManager;

    sget-object v1, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->overlay:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 275
    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "JMGO_N5_RecentsOverlay"

    const-string v2, "OVERLAY_REMOVE_FAILED"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 277
    :cond_0
    :goto_0
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->overlay:Landroid/view/View;

    .line 278
    sput-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->windowManager:Landroid/view/WindowManager;

    .line 279
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->tiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 280
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    .line 281
    const/4 v0, 0x0

    sput v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->selected:I

    .line 282
    return-void
.end method

.method public static connected(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 2

    .line 48
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 49
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/RecentAppsOverlay$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay$$ExternalSyntheticLambda3;-><init>(Landroid/accessibilityservice/AccessibilityService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 50
    return-void

    .line 52
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->owner:Landroid/accessibilityservice/AccessibilityService;

    if-eq v0, p0, :cond_1

    invoke-static {}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->close()V

    .line 53
    :cond_1
    sput-object p0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->owner:Landroid/accessibilityservice/AccessibilityService;

    .line 54
    const-string p0, "JMGO_N5_RecentsOverlay"

    const-string v0, "OVERLAY_SERVICE_CONNECTED"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    return-void
.end method

.method public static disconnected(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 2

    .line 58
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 59
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/RecentAppsOverlay$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay$$ExternalSyntheticLambda1;-><init>(Landroid/accessibilityservice/AccessibilityService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 60
    return-void

    .line 62
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->owner:Landroid/accessibilityservice/AccessibilityService;

    if-ne v0, p0, :cond_1

    .line 63
    invoke-static {}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->close()V

    .line 64
    const/4 p0, 0x0

    sput-object p0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->owner:Landroid/accessibilityservice/AccessibilityService;

    .line 65
    const-string p0, "JMGO_N5_RecentsOverlay"

    const-string v0, "OVERLAY_SERVICE_DISCONNECTED"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    :cond_1
    return-void
.end method

.method private static dp(I)I
    .locals 1

    .line 87
    int-to-float p0, p0

    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->owner:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v0}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method public static isConnected()Z
    .locals 1

    .line 44
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->owner:Landroid/accessibilityservice/AccessibilityService;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$connected$0(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 0

    .line 49
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->connected(Landroid/accessibilityservice/AccessibilityService;)V

    return-void
.end method

.method static synthetic lambda$disconnected$1(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 0

    .line 59
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->disconnected(Landroid/accessibilityservice/AccessibilityService;)V

    return-void
.end method

.method static synthetic lambda$show$3(ILandroid/view/View;)V
    .locals 0

    .line 160
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->launch(I)V

    return-void
.end method

.method static synthetic lambda$toggle$2(Landroid/content/Context;)V
    .locals 0

    .line 71
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->toggle(Landroid/content/Context;)V

    return-void
.end method

.method private static launch(I)V
    .locals 5

    .line 256
    const-string v0, "JMGO_N5_RecentsOverlay"

    if-ltz p0, :cond_2

    sget-object v1, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt p0, v1, :cond_0

    goto :goto_1

    .line 257
    :cond_0
    sget-object v1, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->owner:Landroid/accessibilityservice/AccessibilityService;

    .line 258
    sget-object v2, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    invoke-interface {v2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 259
    invoke-static {}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->close()V

    .line 261
    :try_start_0
    invoke-virtual {v1}, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 262
    if-eqz v2, :cond_1

    .line 263
    const/high16 v3, 0x10020000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 264
    invoke-virtual {v1, v2}, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V

    .line 265
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OVERLAY_OPENED_APP "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    goto :goto_0

    .line 262
    :cond_1
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "No launcher intent"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 266
    :catchall_0
    move-exception v2

    .line 267
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OVERLAY_LAUNCH_FAILED "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 268
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s543:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {v1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 270
    :goto_0
    return-void

    .line 256
    :cond_2
    :goto_1
    return-void
.end method

.method private static markSelection()V
    .locals 6

    .line 205
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v2, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->tiles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 206
    sget-object v2, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->tiles:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    sget v3, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->selected:I

    const/16 v4, 0x10

    if-ne v1, v3, :cond_0

    .line 207
    const v3, -0xaea57d

    const v5, -0x635001

    invoke-static {v3, v5, v4}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->background(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    goto :goto_1

    .line 208
    :cond_0
    const v3, 0x66353d56

    invoke-static {v3, v0, v4}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->background(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    .line 206
    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 205
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 210
    :cond_1
    return-void
.end method

.method public static onRemoteKey(Landroid/view/KeyEvent;)Z
    .locals 4

    .line 214
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->overlay:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    if-nez p0, :cond_0

    goto/16 :goto_4

    .line 215
    :cond_0
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 216
    const/16 v2, 0x15

    const/4 v3, 0x1

    if-eq v0, v2, :cond_2

    const/16 v2, 0x16

    if-eq v0, v2, :cond_2

    const/16 v2, 0x13

    if-eq v0, v2, :cond_2

    const/16 v2, 0x14

    if-eq v0, v2, :cond_2

    const/16 v2, 0x17

    if-eq v0, v2, :cond_2

    const/16 v2, 0x42

    if-eq v0, v2, :cond_2

    const/16 v2, 0xa0

    if-eq v0, v2, :cond_2

    const/4 v2, 0x4

    if-eq v0, v2, :cond_2

    const/16 v2, 0x6f

    if-ne v0, v2, :cond_1

    goto :goto_0

    :cond_1
    move v2, v1

    goto :goto_1

    :cond_2
    :goto_0
    move v2, v3

    .line 225
    :goto_1
    if-nez v2, :cond_3

    return v1

    .line 226
    :cond_3
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_6

    invoke-virtual {p0}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p0

    if-lez p0, :cond_4

    goto :goto_3

    .line 227
    :cond_4
    sparse-switch v0, :sswitch_data_0

    .line 249
    sget-object p0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_5

    sget p0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->selected:I

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->launch(I)V

    goto :goto_2

    .line 237
    :sswitch_0
    sget-object p0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    sub-int/2addr p0, v3

    sget v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->selected:I

    add-int/2addr v0, v3

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    sput p0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->selected:I

    .line 238
    invoke-static {}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->markSelection()V

    .line 239
    goto :goto_2

    .line 233
    :sswitch_1
    sget p0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->selected:I

    sub-int/2addr p0, v3

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    sput p0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->selected:I

    .line 234
    invoke-static {}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->markSelection()V

    .line 235
    goto :goto_2

    .line 245
    :sswitch_2
    sget-object p0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    sub-int/2addr p0, v3

    sget v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->selected:I

    sget v1, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->columns:I

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/2addr v0, v1

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    sput p0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->selected:I

    .line 246
    invoke-static {}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->markSelection()V

    .line 247
    goto :goto_2

    .line 241
    :sswitch_3
    sget p0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->selected:I

    sget v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->columns:I

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sub-int/2addr p0, v0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    sput p0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->selected:I

    .line 242
    invoke-static {}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->markSelection()V

    .line 243
    goto :goto_2

    .line 230
    :sswitch_4
    invoke-static {}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->close()V

    .line 231
    goto :goto_2

    .line 250
    :cond_5
    invoke-static {}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->close()V

    .line 252
    :goto_2
    return v3

    .line 226
    :cond_6
    :goto_3
    return v3

    .line 214
    :cond_7
    :goto_4
    return v1

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_4
        0x13 -> :sswitch_3
        0x14 -> :sswitch_2
        0x15 -> :sswitch_1
        0x16 -> :sswitch_0
        0x6f -> :sswitch_4
    .end sparse-switch
.end method

.method private static show()V
    .locals 17

    .line 99
    const-string v1, "JMGO_N5_RecentsOverlay"

    sget-object v2, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->owner:Landroid/accessibilityservice/AccessibilityService;

    .line 100
    invoke-static {v2}, Lcom/jmgo/setting/recovery/RecentAppHistory;->snapshot(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    .line 101
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-le v0, v4, :cond_0

    move v0, v4

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    sput v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->selected:I

    .line 102
    invoke-virtual {v2}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 103
    iget v5, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v5, v5

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v5, v0

    float-to-int v0, v5

    .line 104
    add-int/lit8 v0, v0, -0x50

    div-int/lit16 v0, v0, 0xa0

    const/4 v5, 0x6

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v6, 0x3

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->columns:I

    .line 105
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sget v7, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->columns:I

    if-ge v0, v7, :cond_1

    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->columns:I

    .line 107
    :cond_1
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 108
    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 109
    const/16 v0, 0x18

    invoke-static {v0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v8

    const/16 v9, 0x10

    invoke-static {v9}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v10

    invoke-static {v0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v11

    const/16 v12, 0x14

    invoke-static {v12}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v12

    invoke-virtual {v7, v8, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 110
    const v8, -0x19dcd8c9

    const v10, 0x664a537e

    invoke-static {v8, v10, v0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->background(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 112
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 113
    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s7:Ljava/lang/String;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    const/4 v8, -0x1

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 115
    const/high16 v10, 0x41a00000    # 20.0f

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 116
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 117
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x27

    invoke-static {v11}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v11

    invoke-direct {v10, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->tiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 120
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/16 v13, 0x11

    if-eqz v0, :cond_2

    .line 121
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 122
    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s544:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    const v4, -0x1f1c12

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 124
    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 125
    const/16 v4, 0xa

    invoke-static {v4}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v4

    invoke-static {v9}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v5

    invoke-virtual {v0, v3, v4, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 126
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 127
    goto/16 :goto_5

    .line 128
    :cond_2
    move v9, v3

    :goto_1
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v9, v0, :cond_4

    .line 129
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 130
    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 131
    move v15, v3

    :goto_2
    sget v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->columns:I

    if-ge v15, v0, :cond_3

    add-int v10, v9, v15

    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v10, v0, :cond_3

    .line 132
    nop

    .line 133
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 134
    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 135
    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 136
    invoke-static {v5}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v0

    const/16 v16, 0x8

    invoke-static/range {v16 .. v16}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v12

    invoke-static {v5}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v4

    invoke-static/range {v16 .. v16}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v5

    invoke-virtual {v11, v0, v12, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 137
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v0, 0x66

    invoke-static {v0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v3, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 138
    invoke-static {v6}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v0

    invoke-static {v6}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v5

    invoke-static {v6}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v12

    invoke-static {v6}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v13

    invoke-virtual {v4, v0, v5, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 140
    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 142
    :try_start_0
    invoke-virtual {v2}, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    sget-object v12, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v0, v12}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 143
    :catch_0
    move-exception v0

    :goto_3
    nop

    .line 144
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x2c

    invoke-static {v12}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v13

    invoke-static {v12}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v12

    invoke-direct {v0, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 146
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ljava/lang/String;

    .line 148
    :try_start_1
    invoke-virtual {v2}, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 149
    invoke-virtual {v2}, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v13

    invoke-virtual {v13, v12, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v13

    .line 148
    invoke-virtual {v0, v13}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 149
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v12
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_4

    .line 150
    :catch_1
    move-exception v0

    :goto_4
    nop

    .line 151
    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 153
    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 154
    const/16 v12, 0x11

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 155
    const/4 v12, 0x1

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 156
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 157
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x1f

    invoke-static {v13}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v6

    invoke-direct {v0, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 158
    const/4 v6, 0x5

    invoke-static {v6}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v13

    iput v13, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 159
    invoke-virtual {v11, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    new-instance v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay$$ExternalSyntheticLambda2;

    invoke-direct {v0, v10}, Lcom/jmgo/setting/recovery/RecentAppsOverlay$$ExternalSyntheticLambda2;-><init>(I)V

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    invoke-virtual {v14, v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->tiles:Ljava/util/List;

    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 131
    add-int/lit8 v15, v15, 0x1

    move v4, v12

    const/4 v5, 0x6

    const/4 v6, 0x3

    const/16 v13, 0x11

    goto/16 :goto_2

    :cond_3
    move v12, v4

    .line 164
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v0, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    sget v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->columns:I

    add-int/2addr v9, v0

    move v4, v12

    const/4 v5, 0x6

    const/4 v6, 0x3

    const/16 v13, 0x11

    goto/16 :goto_1

    .line 167
    :cond_4
    :goto_5
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 168
    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s545:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 169
    const v4, -0x413a25

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 170
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 171
    const/16 v4, 0x11

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 172
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x1f

    invoke-static {v5}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v5

    invoke-direct {v4, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 173
    const/4 v5, 0x5

    invoke-static {v5}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 174
    invoke-virtual {v7, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 177
    const/16 v4, 0x11

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 178
    const/16 v4, 0x16

    invoke-static {v4}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v5

    invoke-static {v4}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v4

    invoke-virtual {v0, v5, v3, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 179
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    new-instance v4, Landroid/view/WindowManager$LayoutParams;

    const/16 v13, 0x128

    const/4 v14, -0x3

    const/4 v10, -0x1

    const/4 v11, -0x2

    const/16 v12, 0x7f0

    move-object v9, v4

    invoke-direct/range {v9 .. v14}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 187
    const/16 v5, 0x51

    iput v5, v4, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 188
    const/16 v5, 0x2a

    invoke-static {v5}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 189
    const-string v5, "Jarvis N5S Recent Apps Overlay"

    invoke-virtual {v4, v5}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 191
    :try_start_2
    const-string v5, "window"

    invoke-virtual {v2, v5}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/WindowManager;

    sput-object v5, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->windowManager:Landroid/view/WindowManager;

    .line 192
    sget-object v5, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v5, v0, v4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    sput-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->overlay:Landroid/view/View;

    .line 194
    invoke-static {}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->markSelection()V

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OVERLAY_SHOWN count="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v4, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->packages:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " columns="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v4, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->columns:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 201
    goto :goto_6

    .line 196
    :catchall_0
    move-exception v0

    .line 197
    const-string v4, "OVERLAY_ADD_FAILED"

    invoke-static {v1, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 198
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->overlay:Landroid/view/View;

    .line 199
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->tiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 200
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s546:Ljava/lang/String;

    invoke-static {v2, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 202
    :goto_6
    return-void
.end method

.method public static toggle(Landroid/content/Context;)V
    .locals 2

    .line 70
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 71
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/RecentAppsOverlay$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 72
    return-void

    .line 74
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->overlay:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 75
    invoke-static {}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->close()V

    .line 76
    return-void

    .line 78
    :cond_1
    sget-object v0, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->owner:Landroid/accessibilityservice/AccessibilityService;

    if-nez v0, :cond_2

    .line 79
    const-string v0, "JMGO_N5_RecentsOverlay"

    const-string v1, "OVERLAY_SERVICE_NOT_CONNECTED"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s547:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 81
    return-void

    .line 83
    :cond_2
    invoke-static {}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->show()V

    .line 84
    return-void
.end method
