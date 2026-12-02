.class public final Lcom/jmgo/setting/recovery/QuickActionOrder;
.super Ljava/lang/Object;
.source "QuickActionOrder.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$reorder$0(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 32
    invoke-static {p0}, Lcom/jmgo/setting/recovery/QuickActionOrder;->packageName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/QuickActionOrder;->rank(Ljava/lang/String;)I

    move-result p0

    invoke-static {p1}, Lcom/jmgo/setting/recovery/QuickActionOrder;->packageName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/jmgo/setting/recovery/QuickActionOrder;->rank(Ljava/lang/String;)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method private static packageName(Ljava/lang/Object;)Ljava/lang/String;
    .locals 4

    .line 26
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getPackageName"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 27
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static rank(Ljava/lang/String;)I
    .locals 2

    .line 10
    const/16 v0, 0x64

    if-nez p0, :cond_0

    return v0

    .line 11
    :cond_0
    const-string v1, "__quick.none__"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x0

    return p0

    .line 12
    :cond_1
    const-string v1, "__quick.settings_stock__"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 p0, 0x1

    return p0

    .line 13
    :cond_2
    const-string v1, "__quick.settings_compact__"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 p0, 0x2

    return p0

    .line 14
    :cond_3
    const-string v1, "__quick.settings_full__"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 p0, 0x3

    return p0

    .line 15
    :cond_4
    const-string v1, "__quick.brightness_down__"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 p0, 0x4

    return p0

    .line 16
    :cond_5
    const-string v1, "__quick.brightness_up__"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 p0, 0x5

    return p0

    .line 17
    :cond_6
    const-string v1, "__quick.aperture_down__"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 p0, 0x6

    return p0

    .line 18
    :cond_7
    const-string v1, "__quick.aperture_up__"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 p0, 0x7

    return p0

    .line 19
    :cond_8
    const-string v1, "__quick.smart_brightness_down__"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/16 p0, 0x8

    return p0

    .line 20
    :cond_9
    const-string v1, "__quick.smart_brightness_up__"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/16 p0, 0x9

    return p0

    .line 21
    :cond_a
    const-string v1, "__quick.next_active_input__"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/16 p0, 0xa

    return p0

    .line 22
    :cond_b
    const-string v1, "__quick.memc_cycle__"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0xb

    return p0

    .line 23
    :cond_c
    return v0
.end method

.method public static reorder(Ljava/util/List;)V
    .locals 1

    .line 31
    if-nez p0, :cond_0

    return-void

    .line 32
    :cond_0
    new-instance v0, Lcom/jmgo/setting/recovery/QuickActionOrder$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/QuickActionOrder$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 33
    return-void
.end method
