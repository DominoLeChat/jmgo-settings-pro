.class public final Lcom/jmgo/setting/recovery/AirMouseSettings;
.super Ljava/lang/Object;
.source "AirMouseSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/AirMouseSettings$Page;
    }
.end annotation


# static fields
.field private static final PAGES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Lcom/jmgo/setting/recovery/AirMouseSettings$Page;",
            ">;"
        }
    .end annotation
.end field

.field private static final PREF:Ljava/lang/String; = "jmgo_airmouse_integrated_v1"

.field private static final TAG:Ljava/lang/String; = "JMGO_V70_MOUSE_SETTINGS"

.field private static opening:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/AirMouseSettings;->PAGES:Ljava/util/WeakHashMap;

    .line 20
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/AirMouseSettings;->opening:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    invoke-static {p0, p1, p2, p3}, Lcom/jmgo/setting/recovery/AirMouseSettings;->row(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->append(Landroid/widget/LinearLayout;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 16
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings;->percent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Landroid/view/View;Ljava/lang/String;)V
    .locals 0

    .line 16
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->value(Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Context;D)V
    .locals 0

    .line 16
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/AirMouseSettings;->setGain(Landroid/content/Context;D)V

    return-void
.end method

.method private static append(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 66
    const-string v0, "com.jmgo.setting.widget.ConfigItem"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 67
    const-string v1, "com.jmgo.setting.utils.ViewExtKt"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Landroid/widget/LinearLayout;

    filled-new-array {v2, v0}, [Ljava/lang/Class;

    move-result-object v0

    .line 68
    const-string v2, "addConfigItem"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    return-void
.end method

.method public static attachGeneral(Ljava/lang/Object;Landroid/view/View;)V
    .locals 8

    .line 76
    instance-of v0, p1, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_4

    if-nez p0, :cond_0

    goto :goto_3

    .line 77
    :cond_0
    check-cast p1, Landroid/widget/LinearLayout;

    .line 78
    nop

    .line 79
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_2

    .line 80
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s35:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/jmgo/setting/recovery/AirMouseSettings;->containsLabel(Landroid/view/View;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/2addr v1, v3

    goto :goto_1

    .line 79
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, -0x1

    .line 82
    :goto_1
    const-string v2, "JMGO_V70_MOUSE_SETTINGS"

    if-gez v1, :cond_3

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s36:Ljava/lang/String;

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 84
    :cond_3
    :try_start_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 85
    new-array v3, v3, [Landroid/view/View;

    const/4 v5, 0x0

    aput-object v5, v3, v0

    .line 86
    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s37:Ljava/lang/String;

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s38:Ljava/lang/String;

    new-instance v7, Lcom/jmgo/setting/recovery/AirMouseSettings$$ExternalSyntheticLambda1;

    invoke-direct {v7, p0, v3}, Lcom/jmgo/setting/recovery/AirMouseSettings$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Object;[Landroid/view/View;)V

    invoke-static {v4, v5, v6, v7}, Lcom/jmgo/setting/recovery/AirMouseSettings;->row(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object p0

    .line 88
    aput-object p0, v3, v0

    .line 89
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setId(I)V

    .line 90
    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/AirMouseSettings;->append(Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 91
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 92
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 93
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {p1, p0, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 94
    const-string p0, "MAIN_ROW_AFTER_REMOTE_BUTTONS native ConfigItem"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 95
    goto :goto_2

    :catchall_0
    move-exception p0

    const-string p1, "Native root item failed"

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 96
    :goto_2
    return-void

    .line 76
    :cond_4
    :goto_3
    return-void
.end method

.method private static click(Ljava/lang/Runnable;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    const-string v0, "kotlin.jvm.functions.Function1"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 46
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    new-instance v2, Lcom/jmgo/setting/recovery/AirMouseSettings$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-static {v1, v0, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static containsLabel(Landroid/view/View;Ljava/lang/String;)Z
    .locals 4

    .line 34
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 35
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 36
    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 38
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 39
    check-cast p0, Landroid/view/ViewGroup;

    .line 40
    move v0, v2

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->containsLabel(Landroid/view/View;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 42
    :cond_2
    return v2
.end method

.method public static getGain(Landroid/content/Context;)D
    .locals 4

    .line 26
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings;->pref(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "sensitivity"

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p0

    float-to-double v0, p0

    const-wide v2, 0x3ffccccccccccccdL    # 1.8

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic lambda$attachGeneral$1(Ljava/lang/Object;[Landroid/view/View;)V
    .locals 1

    .line 87
    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->openNativePage(Ljava/lang/Object;Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$click$0(Ljava/lang/Runnable;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 47
    const-string v0, "invoke"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 48
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 49
    const-string p0, "kotlin.Unit"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string p1, "INSTANCE"

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 51
    :cond_0
    const-string p0, "hashCode"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 52
    :cond_1
    const-string p0, "equals"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const/4 p0, 0x0

    if-nez p3, :cond_2

    goto :goto_0

    :cond_2
    aget-object v1, p3, p0

    :goto_0
    if-ne p1, v1, :cond_3

    const/4 p0, 0x1

    :cond_3
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 53
    :cond_4
    const-string p0, "toString"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    const-string p0, "AirMouseOEMClick"

    return-object p0

    .line 54
    :cond_5
    return-object v1
.end method

.method public static leavePage(Ljava/lang/Object;)V
    .locals 1

    .line 137
    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseSettings;->PAGES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;

    .line 138
    if-eqz p0, :cond_0

    iget-boolean p0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->calibrating:Z

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->cancelCalibration()V

    .line 139
    :cond_0
    return-void
.end method

.method public static onRemoteKey(Landroid/view/KeyEvent;)Z
    .locals 0

    .line 140
    const/4 p0, 0x0

    return p0
.end method

.method private static openNativePage(Ljava/lang/Object;Landroid/view/View;)V
    .locals 8

    .line 98
    const-string v0, "JMGO_V70_MOUSE_SETTINGS"

    if-eqz p1, :cond_1

    sget-boolean v1, Lcom/jmgo/setting/recovery/AirMouseSettings;->opening:Z

    if-eqz v1, :cond_0

    goto :goto_1

    .line 100
    :cond_0
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    sput-boolean v1, Lcom/jmgo/setting/recovery/AirMouseSettings;->opening:Z

    .line 101
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 102
    const-string v3, "com.jmgo.setting.module.ModuleView"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 103
    const-string v4, "com.jmgo.setting.widget.ConfigItem"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 104
    const-string v5, "com.jmgo.setting.recovery.AirMouseSettingsCfg"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 105
    const-class v6, Landroid/content/Context;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 106
    const-string v5, "com.jmgo.setting.recovery.CustomMenuNavigation"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 108
    const-string v6, "openThirdLevel"

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4, v3, v7}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v5, v6, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 109
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {p0, p1, v1, v4}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v3, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    const-string p0, "OPEN_NATIVE_SUBMENU OEM_NAV_THIRD"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 111
    :catchall_0
    move-exception p0

    :try_start_1
    const-string p1, "Native navigation failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 112
    :goto_0
    sput-boolean v2, Lcom/jmgo/setting/recovery/AirMouseSettings;->opening:Z

    .line 113
    return-void

    .line 112
    :catchall_1
    move-exception p0

    sput-boolean v2, Lcom/jmgo/setting/recovery/AirMouseSettings;->opening:Z

    throw p0

    .line 98
    :cond_1
    :goto_1
    return-void
.end method

.method private static percent(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings;->getGain(Landroid/content/Context;)D

    move-result-wide v1

    const-wide/high16 v3, 0x4059000000000000L    # 100.0

    mul-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "%"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static populatePage(Ljava/lang/Object;Landroid/view/View;)V
    .locals 6

    .line 115
    const-string v0, "JMGO_V70_MOUSE_SETTINGS"

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_2

    .line 116
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 118
    :try_start_0
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "page_title"

    const-string v4, "id"

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 119
    if-eqz v2, :cond_1

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    goto :goto_0

    :cond_1
    const v2, 0x7f0a045b

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 120
    :goto_0
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_2

    check-cast v2, Landroid/widget/TextView;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s37:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    :cond_2
    const v2, 0x7f0a038f

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 122
    instance-of v2, p1, Landroid/widget/LinearLayout;

    if-nez v2, :cond_3

    .line 123
    const-string p0, "OEM language_group not found"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    return-void

    .line 126
    :cond_3
    new-instance v2, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;

    check-cast p1, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1, p1}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    .line 127
    sget-object p1, Lcom/jmgo/setting/recovery/AirMouseSettings;->PAGES:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    invoke-virtual {v2}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->build()V

    .line 129
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "NATIVE_SUBMENU_READY rows="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, v2, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->group:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    goto :goto_1

    :catchall_0
    move-exception p0

    const-string p1, "Native submenu cannot render"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 131
    :goto_1
    return-void

    .line 115
    :cond_4
    :goto_2
    return-void
.end method

.method private static pref(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 23
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_airmouse_integrated_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static refreshPage(Ljava/lang/Object;)V
    .locals 1

    .line 133
    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseSettings;->PAGES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;

    .line 134
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->refresh()V

    .line 135
    :cond_0
    return-void
.end method

.method private static row(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 58
    const-string v0, "com.jmgo.setting.widget.ConfigItem"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 59
    const-class v1, Landroid/content/Context;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 60
    const-class v1, Ljava/lang/String;

    const-class v2, Ljava/lang/String;

    const-class v3, Ljava/lang/String;

    .line 61
    const-string v4, "kotlin.jvm.functions.Function1"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Class;

    move-result-object v1

    .line 60
    const-string v2, "buildButton"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 61
    invoke-static {p3}, Lcom/jmgo/setting/recovery/AirMouseSettings;->click(Ljava/lang/Runnable;)Ljava/lang/Object;

    move-result-object p3

    const-string v2, "button"

    const-string v3, " "

    filled-new-array {v2, p1, v3, p3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    if-eqz p2, :cond_0

    const-class p1, Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Class;

    move-result-object p1

    const-string p3, "setValueString"

    invoke-virtual {v0, p3, p1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    :cond_0
    return-object p0
.end method

.method private static setGain(Landroid/content/Context;D)V
    .locals 3

    .line 29
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings;->pref(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v1, 0x3ffccccccccccccdL    # 1.8

    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->min(DD)D

    move-result-wide p1

    const-wide/high16 v1, 0x3fe0000000000000L    # 0.5

    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    double-to-float p1, p1

    const-string p2, "sensitivity"

    invoke-interface {v0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 30
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->speedChanged(Landroid/content/Context;)V

    .line 31
    return-void
.end method

.method private static value(Landroid/view/View;Ljava/lang/String;)V
    .locals 3

    .line 71
    if-nez p0, :cond_0

    return-void

    .line 72
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setValueString"

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "JMGO_V70_MOUSE_SETTINGS"

    const-string v0, "OEM row value update failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 74
    :goto_0
    return-void
.end method
