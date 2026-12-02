.class public final Lcom/jmgo/setting/recovery/VideoDimmerBridge;
.super Ljava/lang/Object;
.source "VideoDimmerBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/VideoDimmerBridge$PopScroller;
    }
.end annotation


# static fields
.field private static final LEVEL:Ljava/lang/String; = "percent"

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX:I = 0x46

.field private static final PREF:Ljava/lang/String; = "jmgo_soft_dim_3793"

.field private static final TAG:Ljava/lang/String; = "JMGO_SOFT_DIM_3793"

.field private static layout:Landroid/view/WindowManager$LayoutParams;

.field private static serviceActive:Z

.field private static shade:Landroid/view/View;

.field private static wm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 42
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static action(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 3

    .line 184
    const/16 v0, 0xe

    const v1, -0x171013

    invoke-static {p0, p2, v0, v1}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    .line 185
    const/16 v0, 0x11

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 186
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 187
    const/4 v0, 0x0

    invoke-static {p0, v0, v0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 188
    new-instance v1, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2, p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 190
    new-instance v1, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p3}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x2d

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p3, v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 192
    const/4 v0, 0x7

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v1

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 193
    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    return-object p2
.end method

.method public static attachVideoPage(Ljava/lang/Object;Landroid/view/View;)V
    .locals 11

    .line 281
    const-string v0, "JMGO_SOFT_DIM_3793"

    instance-of v1, p1, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_4

    const-string v1, "KD11CN"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 282
    :cond_0
    check-cast p1, Landroid/widget/LinearLayout;

    .line 283
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const-string v3, "settings_plus_soft_dim"

    if-ge v1, v2, :cond_2

    .line 284
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 285
    return-void

    .line 283
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 286
    :cond_2
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 288
    :try_start_0
    const-string v2, "com.jmgo.setting.widget.ConfigItem"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 289
    const-string v4, "kotlin.jvm.functions.Function1"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 290
    const-string v5, "kotlin.Unit"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "INSTANCE"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 291
    const-class v7, Landroid/content/Context;

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v7

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    .line 292
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v8

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v9

    new-instance v10, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda6;

    invoke-direct {v10, v1, p1, v7, v5}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda6;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;Ljava/lang/Object;)V

    invoke-static {v8, v9, v10}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v1

    .line 303
    const-string v5, "buildButton"

    const-class v8, Ljava/lang/String;

    const-class v9, Ljava/lang/String;

    const-class v10, Ljava/lang/String;

    filled-new-array {v8, v9, v10, v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v5, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const-string v5, "button"

    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s822:Ljava/lang/String;

    filled-new-array {v5, v8, v6, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 304
    invoke-virtual {v4, v7, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 305
    const-string v1, "com.jmgo.setting.utils.ViewExtKt"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v4, "addConfigItem"

    const-class v5, Landroid/widget/LinearLayout;

    filled-new-array {v5, v2}, [Ljava/lang/Class;

    move-result-object v2

    .line 306
    invoke-virtual {v1, v4, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p1, v7}, [Ljava/lang/Object;

    move-result-object v2

    .line 307
    invoke-virtual {v1, v6, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    invoke-virtual {v7, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 310
    :try_start_1
    const-string v1, "com.jmgo.setting.widget.ConfigItemKt"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "showPopString"

    const-class v3, Landroid/view/View;

    const-class v4, Ljava/lang/String;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    .line 311
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s823:Ljava/lang/String;

    filled-new-array {v7, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 312
    invoke-virtual {v1, v6, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 313
    :catchall_0
    move-exception v1

    :try_start_2
    const-string v2, "TOOLTIP_UNAVAILABLE"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :goto_1
    nop

    .line 316
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "light"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 317
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 318
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 319
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_3

    move-object v1, p0

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne v1, p1, :cond_3

    .line 320
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 321
    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 322
    check-cast p0, Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result p0

    add-int/2addr p0, v2

    invoke-virtual {p1, v7, p0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    .line 324
    :catchall_1
    move-exception p0

    :try_start_4
    const-string v1, "ROW_REORDER_FALLBACK_END"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3
    :goto_2
    nop

    .line 325
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SOFT_DIM_NATIVE_ROW_ATTACHED position="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 326
    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 325
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 329
    goto :goto_3

    .line 327
    :catchall_2
    move-exception p0

    .line 328
    const-string p1, "SOFT_DIM_ROW_FAILED"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 330
    :goto_3
    return-void

    .line 281
    :cond_4
    :goto_4
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 45
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static draw(Landroid/content/Context;I)Z
    .locals 11

    .line 112
    const-string v0, "JMGO_SOFT_DIM_3793"

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    const/4 v3, 0x0

    if-eq v1, v2, :cond_0

    return v3

    .line 113
    :cond_0
    const/4 v1, 0x1

    if-nez p1, :cond_1

    invoke-static {}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->drop()V

    return v1

    .line 114
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->supported(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_2

    return v3

    .line 115
    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 117
    :try_start_0
    sget-object v2, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->wm:Landroid/view/WindowManager;

    if-nez v2, :cond_3

    const-string v2, "window"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    sput-object v2, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->wm:Landroid/view/WindowManager;

    .line 118
    :cond_3
    sget-object v2, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->wm:Landroid/view/WindowManager;

    if-nez v2, :cond_4

    return v3

    .line 119
    :cond_4
    sget-object v2, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->shade:Landroid/view/View;

    const/high16 v4, 0x42c80000    # 100.0f

    if-nez v2, :cond_5

    .line 120
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 121
    const/high16 p0, -0x1000000

    invoke-virtual {v2, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 122
    invoke-virtual {v2, v3}, Landroid/view/View;->setFocusable(Z)V

    .line 123
    invoke-virtual {v2, v3}, Landroid/view/View;->setClickable(Z)V

    .line 124
    const/4 p0, 0x2

    invoke-virtual {v2, p0}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 125
    nop

    .line 128
    new-instance p0, Landroid/view/WindowManager$LayoutParams;

    const/16 v8, 0x7f6

    const/4 v10, -0x3

    const/16 v9, 0x118

    const/4 v6, -0x1

    const/4 v7, -0x1

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 133
    const/16 v5, 0x33

    iput v5, p0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 134
    int-to-float v5, p1

    div-float/2addr v5, v4

    iput v5, p0, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 135
    const-string v5, "JMGO Settings+ Soft Video Dimming"

    invoke-virtual {p0, v5}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 136
    sget-object v5, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->wm:Landroid/view/WindowManager;

    invoke-interface {v5, v2, p0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    sput-object v2, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->shade:Landroid/view/View;

    sput-object p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->layout:Landroid/view/WindowManager$LayoutParams;

    .line 138
    goto :goto_0

    .line 139
    :cond_5
    sget-object p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->layout:Landroid/view/WindowManager$LayoutParams;

    int-to-float v2, p1

    div-float/2addr v2, v4

    iput v2, p0, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 140
    sget-object p0, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->wm:Landroid/view/WindowManager;

    sget-object v2, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->shade:Landroid/view/View;

    sget-object v5, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->layout:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p0, v2, v5}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OVERLAY_APPLIED black_alpha="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    int-to-float v2, p1

    div-float/2addr v2, v4

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " percent="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " touchable=false serviceActive="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean p1, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->serviceActive:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 145
    return v1

    .line 146
    :catchall_0
    move-exception p0

    .line 147
    const-string p1, "OVERLAY_FAILED"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 148
    invoke-static {}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->drop()V

    .line 149
    return v3
.end method

.method private static drop()V
    .locals 3

    .line 153
    sget-object v0, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->shade:Landroid/view/View;

    const-string v1, "JMGO_SOFT_DIM_3793"

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    .line 154
    :try_start_0
    sget-object v0, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->wm:Landroid/view/WindowManager;

    sget-object v2, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->shade:Landroid/view/View;

    invoke-interface {v0, v2}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 155
    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v2, "REMOVE_VIEW_FAILED"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 157
    :cond_0
    :goto_0
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->shade:Landroid/view/View;

    .line 158
    sput-object v0, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->layout:Landroid/view/WindowManager$LayoutParams;

    .line 159
    const-string v0, "OVERLAY_REMOVED"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    return-void
.end method

.method static synthetic lambda$action$2(Landroid/widget/TextView;Landroid/content/Context;Landroid/view/View;Z)V
    .locals 0

    .line 189
    const/4 p2, 0x0

    invoke-static {p1, p3, p2}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method static synthetic lambda$action$3(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 190
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$attachVideoPage$9(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 294
    const-string v0, "invoke"

    invoke-virtual {p5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 295
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->popup(Landroid/content/Context;Landroid/view/View;Landroid/view/View;)V

    .line 296
    return-object p3

    .line 298
    :cond_0
    const-string p0, "hashCode"

    invoke-virtual {p5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {p4}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 299
    :cond_1
    const-string p0, "equals"

    invoke-virtual {p5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 300
    const/4 p0, 0x0

    if-eqz p6, :cond_2

    array-length p1, p6

    if-lez p1, :cond_2

    aget-object p1, p6, p0

    if-ne p4, p1, :cond_2

    const/4 p0, 0x1

    :cond_2
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 301
    :cond_3
    const-string p0, "Settings+ video dimmer"

    return-object p0
.end method

.method static synthetic lambda$popup$4(Landroid/content/Context;Landroid/widget/SeekBar;Landroid/widget/TextView;)V
    .locals 1

    .line 250
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->select(Landroid/content/Context;I)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s824:Ljava/lang/String;

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 251
    :cond_0
    return-void
.end method

.method static synthetic lambda$popup$5([Landroid/widget/PopupWindow;)V
    .locals 2

    .line 252
    const/4 v0, 0x0

    aget-object v1, p0, v0

    if-eqz v1, :cond_0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$popup$6(Landroid/view/View;)V
    .locals 0

    .line 271
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    return-void
.end method

.method static synthetic lambda$popup$7(Landroid/view/View;)V
    .locals 3

    .line 270
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 271
    new-instance v0, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda8;-><init>(Landroid/view/View;)V

    const-wide/16 v1, 0x55

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 272
    :cond_0
    return-void
.end method

.method static synthetic lambda$popup$8(Landroid/widget/SeekBar;)V
    .locals 0

    .line 275
    invoke-virtual {p0}, Landroid/widget/SeekBar;->requestFocus()Z

    return-void
.end method

.method static synthetic lambda$restoreRequested$0(Landroid/content/Context;)V
    .locals 1

    .line 60
    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->saved(Landroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 61
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->startService(Landroid/content/Context;)V

    .line 62
    return-void
.end method

.method static synthetic lambda$serviceStopped$1()V
    .locals 0

    .line 109
    invoke-static {}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->drop()V

    return-void
.end method

.method private static popup(Landroid/content/Context;Landroid/view/View;Landroid/view/View;)V
    .locals 16

    .line 197
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 198
    :cond_0
    const/4 v2, 0x2

    new-array v2, v2, [I

    invoke-virtual {v1, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 199
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 200
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 201
    const/4 v5, 0x0

    aget v6, v2, v5

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v7

    add-int/2addr v6, v7

    const/16 v7, 0xc

    invoke-static {v0, v7}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v8

    add-int/2addr v6, v8

    .line 202
    const/16 v8, 0xf5

    invoke-static {v0, v8}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v9

    sub-int v9, v3, v9

    if-le v6, v9, :cond_1

    aget v6, v2, v5

    invoke-static {v0, v7}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v9

    add-int/2addr v6, v9

    .line 203
    :cond_1
    const/16 v9, 0xf

    invoke-static {v0, v9}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v9

    const/4 v10, 0x1

    aget v2, v2, v10

    invoke-static {v0, v7}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v11

    add-int/2addr v2, v11

    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 204
    const/16 v9, 0x1bd

    invoke-static {v0, v9}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {v0, v8}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v8

    sub-int/2addr v3, v6

    .line 205
    const/16 v11, 0x16

    invoke-static {v0, v11}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v11

    sub-int/2addr v3, v11

    .line 204
    invoke-static {v8, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v9, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 206
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 207
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 208
    const/16 v9, 0x13

    invoke-static {v0, v9}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v11

    const/16 v12, 0x10

    invoke-static {v0, v12}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v0, v9}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v9

    const/16 v13, 0x12

    invoke-static {v0, v13}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-virtual {v8, v11, v12, v9, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 209
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 210
    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s822:Ljava/lang/String;

    const/4 v11, -0x1

    invoke-static {v0, v9, v13, v11}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    .line 211
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x21

    invoke-static {v0, v14}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-direct {v12, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s825:Ljava/lang/String;

    const v12, -0x453639

    invoke-static {v0, v9, v7, v12}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    .line 217
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v9, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 218
    const/16 v14, 0x9

    invoke-static {v0, v14}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v15

    iput v15, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v8, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s821:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->saved(Landroid/content/Context;)I

    move-result v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "%"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/16 v9, 0xe

    const v15, -0x10070e

    invoke-static {v0, v7, v9, v15}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    .line 221
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x20

    invoke-static {v0, v15}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-direct {v9, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    new-instance v9, Landroid/widget/SeekBar;

    invoke-direct {v9, v0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 223
    const/16 v15, 0x46

    invoke-virtual {v9, v15}, Landroid/widget/SeekBar;->setMax(I)V

    const/4 v15, 0x5

    invoke-virtual {v9, v15}, Landroid/widget/SeekBar;->setKeyProgressIncrement(I)V

    .line 224
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->saved(Landroid/content/Context;)I

    move-result v15

    invoke-virtual {v9, v15}, Landroid/widget/SeekBar;->setProgress(I)V

    invoke-virtual {v9, v10}, Landroid/widget/SeekBar;->setFocusable(Z)V

    .line 225
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x34

    invoke-static {v0, v13}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-direct {v15, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 226
    invoke-static {v0, v14}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v13

    iput v13, v15, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v8, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 227
    sget-object v13, Lcom/jmgo/setting/plus/Tr;->s826:Ljava/lang/String;

    const v14, -0x594a4d

    const/16 v15, 0xb

    invoke-static {v0, v13, v15, v14}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v13

    .line 229
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x1b

    invoke-static {v0, v15}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-direct {v14, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    new-instance v13, Lcom/jmgo/setting/recovery/VideoDimmerBridge$1;

    invoke-direct {v13, v0, v7}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$1;-><init>(Landroid/content/Context;Landroid/widget/TextView;)V

    invoke-virtual {v9, v13}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 245
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 246
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 247
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    new-array v14, v10, [Landroid/widget/PopupWindow;

    const/4 v15, 0x0

    aput-object v15, v14, v5

    .line 249
    new-instance v15, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda2;

    invoke-direct {v15, v0, v9, v7}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;Landroid/widget/SeekBar;Landroid/widget/TextView;)V

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s827:Ljava/lang/String;

    invoke-static {v0, v13, v7, v15}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->action(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 252
    new-instance v7, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda3;

    invoke-direct {v7, v14}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda3;-><init>([Landroid/widget/PopupWindow;)V

    sget-object v15, Lcom/jmgo/setting/plus/Tr;->s773:Ljava/lang/String;

    invoke-static {v0, v13, v15, v7}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->action(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 253
    new-instance v7, Lcom/jmgo/setting/recovery/VideoDimmerBridge$PopScroller;

    invoke-direct {v7, v0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$PopScroller;-><init>(Landroid/content/Context;)V

    .line 254
    invoke-virtual {v7, v10}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$PopScroller;->setFillViewport(Z)V

    .line 255
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayPanel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v7, v13}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$PopScroller;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 256
    invoke-virtual {v7, v10}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$PopScroller;->setClipToOutline(Z)V

    .line 257
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v13, v11, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v13}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$PopScroller;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    const/high16 v8, 0x40000000    # 2.0f

    invoke-static {v3, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    .line 260
    invoke-static {v5, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v11

    .line 258
    invoke-virtual {v7, v8, v11}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$PopScroller;->measure(II)V

    .line 262
    const/16 v8, 0xdc

    invoke-static {v0, v8}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v8

    sub-int/2addr v4, v2

    const/16 v11, 0x12

    invoke-static {v0, v11}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v11

    sub-int/2addr v4, v11

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 263
    invoke-virtual {v7}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$PopScroller;->getMeasuredHeight()I

    move-result v8

    invoke-static {v4, v8}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 264
    new-instance v8, Landroid/widget/PopupWindow;

    invoke-direct {v8, v7, v3, v4, v10}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 265
    aput-object v8, v14, v5

    iput-object v8, v7, Lcom/jmgo/setting/recovery/VideoDimmerBridge$PopScroller;->owner:Landroid/widget/PopupWindow;

    .line 266
    invoke-virtual {v8, v10}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 267
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v8, v3}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 268
    const/16 v3, 0xb

    invoke-static {v0, v3}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v8, v3}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 269
    new-instance v3, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda4;

    move-object/from16 v4, p2

    invoke-direct {v3, v4}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda4;-><init>(Landroid/view/View;)V

    invoke-virtual {v8, v3}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 273
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/NativeSoundHint;->hide(Landroid/content/Context;)V

    .line 274
    invoke-virtual {v8, v1, v5, v6, v2}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 275
    new-instance v1, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda5;

    invoke-direct {v1, v9}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda5;-><init>(Landroid/widget/SeekBar;)V

    const-wide/16 v3, 0x6e

    invoke-virtual {v7, v1, v3, v4}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$PopScroller;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 276
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SOFT_DIM_EDITOR_OPEN x="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " y="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " level="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 277
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->saved(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 276
    const-string v1, "JMGO_SOFT_DIM_3793"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    return-void
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 47
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_soft_dim_3793"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static restoreRequested(Landroid/content/Context;)V
    .locals 4

    .line 57
    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->saved(Landroid/content/Context;)I

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "KD11CN"

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 59
    sget-object v0, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda9;-><init>(Landroid/content/Context;)V

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 63
    return-void

    .line 57
    :cond_1
    :goto_0
    return-void
.end method

.method public static saved(Landroid/content/Context;)I
    .locals 2

    .line 50
    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "percent"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 51
    const/16 v0, 0x46

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static select(Landroid/content/Context;I)Z
    .locals 5

    .line 74
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_6

    .line 76
    const/4 v0, 0x0

    if-ltz p1, :cond_5

    const/16 v1, 0x46

    if-gt p1, v1, :cond_5

    rem-int/lit8 v1, p1, 0x5

    if-eqz v1, :cond_0

    goto :goto_2

    .line 77
    :cond_0
    const-string v1, "JMGO_SOFT_DIM_3793"

    if-lez p1, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->supported(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 78
    const-string p0, "OVERLAY_PERMISSION_OR_MODEL_UNSUPPORTED"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 80
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->saved(Landroid/content/Context;)I

    move-result v2

    .line 81
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->draw(Landroid/content/Context;I)Z

    move-result v3

    if-nez v3, :cond_2

    return v0

    .line 82
    :cond_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "percent"

    invoke-interface {v3, v4, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v3

    if-nez v3, :cond_3

    .line 83
    const-string p1, "PERSIST_FAILED"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->draw(Landroid/content/Context;I)Z

    .line 85
    return v0

    .line 87
    :cond_3
    if-lez p1, :cond_4

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->startService(Landroid/content/Context;)V

    goto :goto_1

    .line 89
    :cond_4
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v3, Lcom/jmgo/setting/recovery/VideoDimmerService;

    invoke-direct {v0, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 90
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 92
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "USER_LEVEL selected="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " old="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    const/4 p0, 0x1

    return p0

    .line 76
    :cond_5
    :goto_2
    return v0

    .line 75
    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "overlay must change on main thread"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static serviceStopped()V
    .locals 2

    .line 107
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->serviceActive:Z

    .line 108
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->drop()V

    goto :goto_0

    .line 109
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lcom/jmgo/setting/recovery/VideoDimmerBridge$$ExternalSyntheticLambda7;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 110
    :goto_0
    return-void
.end method

.method static startFromService(Landroid/content/Context;)Z
    .locals 2

    .line 99
    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->serviceActive:Z

    .line 100
    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->saved(Landroid/content/Context;)I

    move-result v1

    .line 101
    if-nez v1, :cond_0

    return v0

    .line 102
    :cond_0
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->draw(Landroid/content/Context;I)Z

    move-result p0

    .line 103
    if-nez p0, :cond_1

    const-string v0, "JMGO_SOFT_DIM_3793"

    const-string v1, "RESTORE_FAILED_KEEP_PREFERENCE"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    :cond_1
    return p0
.end method

.method private static startService(Landroid/content/Context;)V
    .locals 2

    .line 66
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/jmgo/setting/recovery/VideoDimmerService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 67
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 70
    goto :goto_0

    .line 68
    :catchall_0
    move-exception p0

    .line 69
    const-string v0, "JMGO_SOFT_DIM_3793"

    const-string v1, "SERVICE_START_DENIED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 71
    :goto_0
    return-void
.end method

.method public static supported(Landroid/content/Context;)Z
    .locals 2

    .line 54
    const-string v0, "KD11CN"

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 178
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 179
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 180
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 181
    return-object v0
.end method
