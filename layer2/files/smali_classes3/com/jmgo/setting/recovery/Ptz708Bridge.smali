.class public final Lcom/jmgo/setting/recovery/Ptz708Bridge;
.super Ljava/lang/Object;
.source "Ptz708Bridge.java"


# static fields
.field private static final HANDLER:Landroid/os/Handler;

.field private static final LONG_MS:J = 0x339L

.field private static final OEM_COMPONENT:Ljava/lang/String; = "com.jmgo.ptz/com.jmgo.ptz.accessibility.PTZKeyAccessibilityService"

.field private static final PREF:Ljava/lang/String; = "setting_config"

.field private static final PTZ_CODE:I = 0x2c4

.field private static final QUICK_ACTION:[Ljava/lang/String;

.field private static final QUICK_PREFIX:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "PTZ708Bridge"

.field private static longDone:Z

.field private static longRunnable:Ljava/lang/Runnable;

.field private static pickerMode:I

.field private static pressed:Z

.field private static pressedAt:J

.field private static repeatHeld:Z

.field private static repeatRunnable:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/Ptz708Bridge;->HANDLER:Landroid/os/Handler;

    .line 29
    const-string v10, "__quick.next_active_input__"

    const-string v11, "__quick.memc_cycle__"

    const-string v2, "__quick.settings_compact__"

    const-string v3, "__quick.settings_full__"

    const-string v4, "__quick.brightness_up__"

    const-string v5, "__quick.brightness_down__"

    const-string v6, "__quick.aperture_up__"

    const-string v7, "__quick.aperture_down__"

    const-string v8, "__quick.smart_brightness_up__"

    const-string v9, "__quick.smart_brightness_down__"

    filled-new-array/range {v2 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/Ptz708Bridge;->QUICK_PREFIX:[Ljava/lang/String;

    .line 31
    const-string v9, "NEXT_ACTIVE_INPUT"

    const-string v10, "MEMC_CYCLE"

    const-string v1, "OPEN_COMPACT"

    const-string v2, "OPEN_FULL"

    const-string v3, "BRIGHTNESS_UP"

    const-string v4, "BRIGHTNESS_DOWN"

    const-string v5, "APERTURE_UP"

    const-string v6, "APERTURE_DOWN"

    const-string v7, "SMART_BRIGHTNESS_UP"

    const-string v8, "SMART_BRIGHTNESS_DOWN"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/Ptz708Bridge;->QUICK_ACTION:[Ljava/lang/String;

    .line 32
    const/4 v0, 0x0

    sput v0, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pickerMode:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/Object;I)V
    .locals 0

    .line 22
    invoke-static {p0, p1, p2, p3}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->showPicker(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/Object;I)V

    return-void
.end method

.method static synthetic access$100()Z
    .locals 1

    .line 22
    sget-boolean v0, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pressed:Z

    return v0
.end method

.method static synthetic access$200()Z
    .locals 1

    .line 22
    sget-boolean v0, Lcom/jmgo/setting/recovery/Ptz708Bridge;->repeatHeld:Z

    return v0
.end method

.method static synthetic access$300(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 22
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->execute(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .locals 1

    .line 22
    sget-object v0, Lcom/jmgo/setting/recovery/Ptz708Bridge;->HANDLER:Landroid/os/Handler;

    return-object v0
.end method

.method public static attach(Ljava/lang/Object;Landroid/view/View;)V
    .locals 0

    .line 44
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->attach(Ljava/lang/Object;Landroid/view/View;)V

    .line 45
    return-void
.end method

.method private static attachOne(Ljava/lang/Object;Landroid/view/View;Landroid/content/Context;Ljava/lang/String;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 60
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 61
    const-string v0, "PTZ708Bridge"

    if-nez p1, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "PTZ row missing "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 62
    :cond_0
    const-string p3, "kotlin.jvm.functions.Function1"

    invoke-static {p3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p3

    .line 63
    invoke-virtual {p3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    filled-new-array {p3}, [Ljava/lang/Class;

    move-result-object v2

    new-instance v3, Lcom/jmgo/setting/recovery/Ptz708Bridge$1;

    invoke-direct {v3, p0, p2, p4}, Lcom/jmgo/setting/recovery/Ptz708Bridge$1;-><init>(Ljava/lang/Object;Landroid/content/Context;I)V

    invoke-static {v1, v2, v3}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    .line 77
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setOnClickAction"

    filled-new-array {p3}, [Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {v1, v2, p3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p3, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    :try_start_0
    const-string p0, "com.jmgo.setting.widget.ConfigItemKt"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 80
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const-string v1, "ptz_button"

    const-string v2, "drawable"

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    .line 81
    if-eqz p3, :cond_1

    const-string v1, "showPopPicture"

    const-class v2, Landroid/view/View;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p1, p3}, [Ljava/lang/Object;

    move-result-object p3

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 82
    :cond_1
    goto :goto_0

    :catch_0
    move-exception p0

    const-string p0, "PTZ image popup unavailable"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    :goto_0
    invoke-static {p2, p1, p4}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->updateRowLabel(Landroid/content/Context;Landroid/view/View;I)V

    .line 84
    return-void
.end method

.method public static boundPackage(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 5

    .line 183
    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->isPicking()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->boundPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 184
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->isPicking()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    if-eqz p1, :cond_4

    if-nez p0, :cond_1

    goto :goto_2

    .line 185
    :cond_1
    sget v0, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pickerMode:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    const-string v0, "ptz708_short_"

    goto :goto_0

    :cond_2
    const-string v0, "ptz708_long_"

    .line 186
    :goto_0
    const-string v3, "setting_config"

    invoke-virtual {p0, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 187
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "mode"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "LEGACY"

    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "APP"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "value"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 188
    const-string v3, ""

    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    move v1, v2

    goto :goto_1

    :cond_3
    nop

    .line 187
    :goto_1
    return v1

    .line 184
    :cond_4
    :goto_2
    return v1
.end method

.method public static boundPseudo(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 7

    .line 192
    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->isPicking()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->boundPseudo(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 193
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->isPicking()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    if-eqz p1, :cond_7

    if-nez p0, :cond_1

    goto/16 :goto_2

    .line 194
    :cond_1
    sget v0, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pickerMode:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    const-string v0, "ptz708_short_"

    goto :goto_0

    :cond_2
    const-string v0, "ptz708_long_"

    .line 195
    :goto_0
    const-string v3, "setting_config"

    invoke-virtual {p0, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "mode"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "LEGACY"

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 196
    invoke-virtual {p0, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "value"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, ""

    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 197
    const-string v0, "NONE"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "__quick.none__"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 198
    :cond_3
    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "__quick.settings_stock__"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 199
    :cond_4
    move v0, v1

    :goto_1
    sget-object v3, Lcom/jmgo/setting/recovery/Ptz708Bridge;->QUICK_PREFIX:[Ljava/lang/String;

    array-length v3, v3

    if-ge v0, v3, :cond_6

    .line 200
    const-string v3, "QUICK_ACTION"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    sget-object v3, Lcom/jmgo/setting/recovery/Ptz708Bridge;->QUICK_PREFIX:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    sget-object v3, Lcom/jmgo/setting/recovery/Ptz708Bridge;->QUICK_ACTION:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    return v2

    .line 199
    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 201
    :cond_6
    return v1

    .line 193
    :cond_7
    :goto_2
    return v1
.end method

.method public static captureSelection(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 9

    .line 129
    const-string v0, "PTZ708Bridge"

    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->isPicking()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->captureSelection(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 130
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->isPicking()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_8

    if-nez p1, :cond_1

    goto/16 :goto_5

    .line 132
    :cond_1
    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getContext"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    .line 133
    sget v3, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pickerMode:I

    .line 134
    if-ne v3, v1, :cond_2

    const-string v4, "ptz708_short_"

    goto :goto_0

    :cond_2
    const-string v4, "ptz708_long_"

    .line 135
    :goto_0
    const-string v5, "APP"

    .line 136
    const-string v6, "__quick.none__"

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, ""

    if-eqz v6, :cond_3

    :try_start_1
    const-string p1, "NONE"

    goto :goto_3

    .line 137
    :cond_3
    const-string v6, "__quick.settings_stock__"

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const-string p1, "LEGACY"

    goto :goto_3

    .line 139
    :cond_4
    move v6, v2

    :goto_1
    sget-object v7, Lcom/jmgo/setting/recovery/Ptz708Bridge;->QUICK_PREFIX:[Ljava/lang/String;

    array-length v7, v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v8, "QUICK_ACTION"

    if-ge v6, v7, :cond_6

    :try_start_2
    sget-object v7, Lcom/jmgo/setting/recovery/Ptz708Bridge;->QUICK_PREFIX:[Ljava/lang/String;

    aget-object v7, v7, v6

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 140
    sget-object v5, Lcom/jmgo/setting/recovery/Ptz708Bridge;->QUICK_ACTION:[Ljava/lang/String;

    aget-object v5, v5, v6

    move-object v7, v5

    move-object v5, v8

    goto :goto_2

    .line 139
    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_6
    move-object v7, p1

    .line 142
    :goto_2
    const-string v6, "__quick."

    invoke-virtual {p1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    .line 143
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unrecognized pseudo-package "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 146
    :cond_7
    move-object p1, v5

    :goto_3
    const-string v5, "setting_config"

    invoke-virtual {p0, v5, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    .line 147
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "mode"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "value"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 148
    sput v2, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pickerMode:I

    .line 149
    invoke-static {p0}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->syncPtzService(Landroid/content/Context;)V

    .line 150
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Saved PTZ "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " mode="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 151
    goto :goto_4

    :catch_0
    move-exception p0

    const-string p1, "PTZ selection failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 152
    :goto_4
    return v1

    .line 130
    :cond_8
    :goto_5
    return v2
.end method

.method public static clearSelectionIfPicking(Ljava/lang/Object;)Z
    .locals 1

    .line 156
    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->isPicking()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->clearIfPicking(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 157
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->isPicking()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "__quick.settings_stock__"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->captureSelection(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static decoratePicker(Ljava/lang/Object;)V
    .locals 2

    .line 161
    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->isPicking()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->decoratePicker(Ljava/lang/Object;)V

    return-void

    .line 162
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->isPicking()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 164
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 165
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 166
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 167
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 168
    check-cast p0, Landroid/widget/TextView;

    sget v0, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pickerMode:I

    if-ne v0, v1, :cond_2

    .line 169
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s534:Ljava/lang/String;

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s535:Ljava/lang/String;

    .line 168
    :goto_0
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 170
    :cond_3
    goto :goto_1

    :catch_0
    move-exception p0

    const-string v0, "PTZ708Bridge"

    const-string v1, "Unable to set PTZ picker title"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 171
    :goto_1
    return-void
.end method

.method public static ensureIfConfigured(Landroid/content/Context;)V
    .locals 3

    .line 205
    const-string v0, "setting_config"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 206
    const-string v1, "ptz708_short_mode"

    const-string v2, "LEGACY"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 207
    const-string v1, "ptz708_long_mode"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->syncPtzService(Landroid/content/Context;)V

    .line 208
    :cond_1
    return-void
.end method

.method private static execute(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 288
    const-string v0, "LEGACY"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "PTZ708Bridge"

    if-eqz v0, :cond_0

    .line 289
    const-string p0, "Mixed stock/custom PTZ gesture has no verified OEM action: suppressed safely"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    return-void

    .line 292
    :cond_0
    const-string v0, "OEM_ACTION"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 293
    invoke-static {p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->get(Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {p0, v2, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->invoke(Landroid/content/Context;Landroid/app/Dialog;Ljava/lang/String;)V

    .line 294
    :cond_1
    return-void

    .line 296
    :cond_2
    const-string v0, "QUICK_ACTION"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 297
    invoke-static {p0, p2}, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->dispatch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-static {p0, p2}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->dispatch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    .line 299
    :cond_3
    :try_start_0
    const-string p1, "com.jmgo.setting.recovery.QuickActionExecutor"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 300
    const-string v0, "executeAction"

    const-class v3, Landroid/content/Context;

    const-class v4, Ljava/lang/String;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    filled-new-array {p0, p2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 301
    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "PTZ Quick Action failure"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 302
    :goto_0
    return-void

    .line 297
    :cond_4
    :goto_1
    return-void

    .line 304
    :cond_5
    const-string v0, "APP"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_7

    .line 306
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 307
    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 308
    if-nez p1, :cond_6

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "No launch intent for PTZ app "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 309
    :cond_6
    const/high16 p2, 0x10000000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 310
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 311
    goto :goto_2

    :catch_1
    move-exception p0

    const-string p1, "PTZ launch failure"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 313
    :cond_7
    :goto_2
    return-void
.end method

.method private static getHasUwbSettings()Z
    .locals 6

    .line 121
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.jmgo.setting.module.general.GeneralPage"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 122
    const-string v2, "Companion"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 123
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getHasUwbSettings"

    new-array v5, v0, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v0, [Ljava/lang/Object;

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 124
    :catch_0
    move-exception v1

    return v0
.end method

.method public static isPicking()Z
    .locals 1

    .line 41
    sget v0, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pickerMode:I

    if-nez v0, :cond_1

    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->isPicking()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method static synthetic lambda$onKeyEvent$0(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 265
    const-class v0, Lcom/jmgo/setting/recovery/Ptz708Bridge;

    monitor-enter v0

    .line 266
    :try_start_0
    sget-boolean v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pressed:Z

    if-eqz v1, :cond_0

    sget-boolean v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longDone:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    sput-boolean v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longDone:Z

    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->execute(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    :cond_0
    monitor-exit v0

    .line 268
    return-void

    .line 267
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static declared-synchronized onKeyEvent(Landroid/content/Context;Landroid/view/KeyEvent;)Z
    .locals 13

    const-class v0, Lcom/jmgo/setting/recovery/Ptz708Bridge;

    monitor-enter v0

    .line 237
    :try_start_0
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->onKeyEvent(Landroid/content/Context;Landroid/view/KeyEvent;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    monitor-exit v0

    return v2

    .line 238
    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_f

    :try_start_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v3

    const/16 v4, 0x2c4

    if-eq v3, v4, :cond_1

    goto/16 :goto_2

    .line 239
    :cond_1
    const-string v3, "setting_config"

    invoke-virtual {p0, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 240
    const-string v4, "ptz708_short_mode"

    const-string v5, "LEGACY"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 241
    const-string v5, "ptz708_long_mode"

    const-string v6, "LEGACY"

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 242
    const-string v6, "LEGACY"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, "LEGACY"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v6, :cond_2

    monitor-exit v0

    return v1

    .line 243
    :cond_2
    :try_start_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v6

    .line 244
    const-wide/16 v7, 0x339

    if-nez v6, :cond_8

    .line 245
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_7

    sget-boolean p1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pressed:Z

    if-nez p1, :cond_7

    .line 246
    sput-boolean v2, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pressed:Z

    sput-boolean v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longDone:Z

    sput-boolean v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->repeatHeld:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    sput-wide v9, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pressedAt:J

    .line 247
    sget-object p1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_3

    sget-object p1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 248
    :cond_3
    nop

    .line 249
    const-string p1, "ptz708_short_value"

    const-string v1, ""

    invoke-interface {v3, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 250
    const-string v1, "LEGACY"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "NONE"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    :cond_4
    invoke-static {v4, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatable(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 251
    sput-boolean v2, Lcom/jmgo/setting/recovery/Ptz708Bridge;->repeatHeld:Z

    sput-boolean v2, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longDone:Z

    .line 252
    invoke-static {p0, v4, p1}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->execute(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    sget-object v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->repeatRunnable:Ljava/lang/Runnable;

    if-eqz v1, :cond_5

    sget-object v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->HANDLER:Landroid/os/Handler;

    sget-object v3, Lcom/jmgo/setting/recovery/Ptz708Bridge;->repeatRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 254
    :cond_5
    new-instance v1, Lcom/jmgo/setting/recovery/Ptz708Bridge$2;

    invoke-direct {v1, p0, p1, v4}, Lcom/jmgo/setting/recovery/Ptz708Bridge$2;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->repeatRunnable:Ljava/lang/Runnable;

    .line 261
    sget-object p0, Lcom/jmgo/setting/recovery/Ptz708Bridge;->HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->repeatRunnable:Ljava/lang/Runnable;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatInterval(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    invoke-virtual {p0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 262
    :cond_6
    const-string p1, "LEGACY"

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    const-string p1, "NONE"

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    .line 263
    const-string p1, "ptz708_long_value"

    const-string v1, ""

    invoke-interface {v3, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 264
    new-instance v1, Lcom/jmgo/setting/recovery/Ptz708Bridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v5, p1}, Lcom/jmgo/setting/recovery/Ptz708Bridge$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longRunnable:Ljava/lang/Runnable;

    .line 269
    sget-object p0, Lcom/jmgo/setting/recovery/Ptz708Bridge;->HANDLER:Landroid/os/Handler;

    sget-object p1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 272
    :cond_7
    :goto_0
    monitor-exit v0

    return v2

    .line 274
    :cond_8
    if-eq v6, v2, :cond_a

    const/4 p1, 0x2

    if-ne v6, p1, :cond_9

    goto :goto_1

    .line 284
    :cond_9
    monitor-exit v0

    return v2

    .line 275
    :cond_a
    :goto_1
    :try_start_3
    sget-object p1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_b

    sget-object p1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->HANDLER:Landroid/os/Handler;

    sget-object v6, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 276
    :cond_b
    sget-object p1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->repeatRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_c

    sget-object p1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->HANDLER:Landroid/os/Handler;

    sget-object v6, Lcom/jmgo/setting/recovery/Ptz708Bridge;->repeatRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 277
    :cond_c
    sget-boolean p1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pressed:Z

    if-eqz p1, :cond_d

    sget-boolean p1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longDone:Z

    if-nez p1, :cond_d

    const-string p1, "LEGACY"

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    const-string p1, "NONE"

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    sget-wide v11, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pressedAt:J

    sub-long/2addr v9, v11

    cmp-long p1, v9, v7

    if-ltz p1, :cond_d

    .line 278
    sput-boolean v2, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longDone:Z

    const-string p1, "ptz708_long_value"

    const-string v6, ""

    invoke-interface {v3, p1, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v5, p1}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->execute(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    :cond_d
    sget-boolean p1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pressed:Z

    if-eqz p1, :cond_e

    sget-boolean p1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longDone:Z

    if-nez p1, :cond_e

    const-string p1, "ptz708_short_value"

    const-string v5, ""

    invoke-interface {v3, p1, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v4, p1}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->execute(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 281
    :cond_e
    sput-boolean v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pressed:Z

    sput-boolean v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longDone:Z

    sput-boolean v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->repeatHeld:Z

    const/4 p0, 0x0

    sput-object p0, Lcom/jmgo/setting/recovery/Ptz708Bridge;->repeatRunnable:Ljava/lang/Runnable;

    sput-object p0, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longRunnable:Ljava/lang/Runnable;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 282
    monitor-exit v0

    return v2

    .line 238
    :cond_f
    :goto_2
    monitor-exit v0

    return v1

    .line 236
    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method public static declared-synchronized onStopped()V
    .locals 3

    const-class v0, Lcom/jmgo/setting/recovery/Ptz708Bridge;

    monitor-enter v0

    .line 211
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longRunnable:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->HANDLER:Landroid/os/Handler;

    sget-object v2, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 212
    :cond_0
    sget-object v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->repeatRunnable:Ljava/lang/Runnable;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->HANDLER:Landroid/os/Handler;

    sget-object v2, Lcom/jmgo/setting/recovery/Ptz708Bridge;->repeatRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 213
    :cond_1
    const/4 v1, 0x0

    sput-object v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->repeatRunnable:Ljava/lang/Runnable;

    const/4 v2, 0x0

    sput-boolean v2, Lcom/jmgo/setting/recovery/Ptz708Bridge;->repeatHeld:Z

    sput-object v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longRunnable:Ljava/lang/Runnable;

    sput-boolean v2, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pressed:Z

    sput-boolean v2, Lcom/jmgo/setting/recovery/Ptz708Bridge;->longDone:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 214
    monitor-exit v0

    return-void

    .line 210
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static restoreStockOnStop(Landroid/content/Context;)V
    .locals 0

    .line 174
    invoke-static {}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->onStopped()V

    .line 175
    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->restoreSlotsOnStop(Landroid/content/Context;)V

    .line 176
    :cond_0
    if-nez p0, :cond_1

    return-void

    .line 179
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->restorePtz(Landroid/content/Context;)Z

    .line 180
    return-void
.end method

.method private static showPicker(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/Object;I)V
    .locals 10

    .line 88
    const-string v0, "PTZ708Bridge"

    const/4 v1, 0x0

    :try_start_0
    sput p3, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pickerMode:I

    .line 89
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    const-string v2, "getOperator"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {p3, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {p3, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 90
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    const-string v2, "getData"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {p3, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {p3, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    .line 91
    instance-of v2, p2, Landroid/view/View;

    if-eqz v2, :cond_1

    if-eqz p3, :cond_1

    .line 92
    invoke-static {}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->getHasUwbSettings()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "setMFifthVIewItemId"

    goto :goto_0

    :cond_0
    const-string v2, "setMFourthVIewItemId"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 93
    :goto_0
    :try_start_1
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    check-cast p2, Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v2, p3, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 94
    :catch_0
    move-exception p2

    :try_start_2
    const-string p2, "Navigation focus state not set"

    invoke-static {v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    nop

    .line 96
    :cond_1
    const-string p2, "com.jmgo.setting.module.general.AppButton.CustomAppButtonData$Companion"

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    .line 97
    const-string p3, "com.jmgo.setting.module.general.AppButton.CustomAppButtonData"

    invoke-static {p3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p3

    const-string v2, "Companion"

    invoke-virtual {p3, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p3

    const/4 v2, 0x0

    invoke-virtual {p3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    .line 98
    const-string v3, "getInstance"

    const-class v4, Landroid/content/Context;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {p2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p2, p3, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 99
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    const-string v3, "setEnterBindStyle"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {p3, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p3, p2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    const-string v4, "setCurrentDlpIndex"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {p3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p3, p2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    const-string v4, "setSettingsShortPickerMode"

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {p3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p3, p2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    const-string v4, "setSettingsLongPickerMode"

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {p3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p3, p2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    const-string p3, "com.jmgo.setting.module.general.AppButton.CustomAppButtonData$ButtonMode"

    invoke-static {p3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p3

    .line 104
    const-string v4, "BLUE"

    invoke-virtual {p3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 105
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "changeCurrentAppBindButton"

    filled-new-array {p3}, [Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {v5, v6, p3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p3, p2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    const-string p2, "com.jmgo.setting.module.general.AppButton.AppButtonDetailCfg"

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    .line 107
    const-class p3, Landroid/content/Context;

    filled-new-array {p3}, [Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p3

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 108
    nop

    .line 109
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object p3

    array-length v4, p3

    move v5, v1

    :goto_2
    const/4 v6, 0x1

    if-ge v5, v4, :cond_3

    aget-object v7, p3, v5

    .line 110
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "setOperation"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    array-length v8, v8

    if-ne v8, v3, :cond_2

    .line 111
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    aget-object v8, v8, v1

    invoke-virtual {v8, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    aget-object v8, v8, v6

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v8, v9, :cond_2

    .line 112
    move-object v2, v7

    goto :goto_3

    .line 109
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 114
    :cond_3
    :goto_3
    if-eqz v2, :cond_4

    .line 115
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    goto :goto_4

    .line 114
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "setOperation contract missing"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 116
    :catch_1
    move-exception p0

    const-string p1, "PTZ picker navigation failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    sput v1, Lcom/jmgo/setting/recovery/Ptz708Bridge;->pickerMode:I

    .line 117
    :goto_4
    return-void
.end method

.method public static syncPtzService(Landroid/content/Context;)V
    .locals 4

    .line 217
    if-nez p0, :cond_0

    return-void

    .line 218
    :cond_0
    const-string v0, "setting_config"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 219
    const-string v2, "ptz708_short_mode"

    const-string v3, "LEGACY"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 220
    const-string v2, "ptz708_long_mode"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    const/4 v1, 0x1

    .line 221
    :cond_2
    if-nez v1, :cond_3

    .line 222
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->restorePtz(Landroid/content/Context;)Z

    .line 223
    return-void

    .line 227
    :cond_3
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->canManagePtz(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "PTZ708Bridge"

    if-nez v0, :cond_4

    .line 228
    const-string p0, "PTZ_TAKEOVER_BLOCKED_MISSING_USER_CONSENT"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    return-void

    .line 231
    :cond_4
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->requestPtzDisable(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_5

    .line 232
    const-string p0, "PTZ_TAKEOVER_UNCONFIRMED"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    :cond_5
    return-void
.end method

.method private static updateRowLabel(Landroid/content/Context;Landroid/view/View;I)V
    .locals 6

    .line 316
    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    const-string p2, "ptz708_short_"

    goto :goto_0

    :cond_0
    const-string p2, "ptz708_long_"

    .line 317
    :goto_0
    const-string v1, "setting_config"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 318
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "mode"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "LEGACY"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v5, "value"

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v5, ""

    invoke-interface {v1, p2, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 319
    const-string v5, "ptz708_short_mode"

    invoke-interface {v1, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v5, "ptz708_long_mode"

    invoke-interface {v1, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    move v0, v2

    .line 320
    :cond_2
    :goto_1
    if-eqz v0, :cond_3

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s536:Ljava/lang/String;

    goto :goto_2

    :cond_3
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s537:Ljava/lang/String;

    .line 321
    :goto_2
    const-string v1, "NONE"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s6:Ljava/lang/String;

    .line 322
    :cond_4
    const-string v1, "QUICK_ACTION"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    move-object v0, p2

    .line 323
    :cond_5
    const-string v1, "OEM_ACTION"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 324
    invoke-static {p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->get(Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v0

    .line 325
    if-nez v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OEM: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_6
    iget-object v0, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->name:Ljava/lang/String;

    .line 327
    :cond_7
    :goto_3
    const-string v1, "APP"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 328
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p2, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    .line 329
    :catch_0
    move-exception p0

    :goto_4
    goto :goto_5

    .line 327
    :cond_8
    move-object p2, v0

    .line 331
    :goto_5
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v0, "setValueString"

    const-class v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 332
    goto :goto_6

    :catch_1
    move-exception p0

    const-string p0, "PTZ708Bridge"

    const-string p1, "ConfigItem.setValue not available"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    :goto_6
    return-void
.end method
