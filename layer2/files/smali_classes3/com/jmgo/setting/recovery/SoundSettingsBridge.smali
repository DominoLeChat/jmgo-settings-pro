.class public final Lcom/jmgo/setting/recovery/SoundSettingsBridge;
.super Ljava/lang/Object;
.source "SoundSettingsBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/SoundSettingsBridge$SoundDetailScroller;
    }
.end annotation


# static fields
.field private static final DETAILS:[Ljava/lang/String;

.field private static final HZ:[Ljava/lang/String;

.field private static final MAIN:Landroid/os/Handler;

.field private static final OEM:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "JMGO_EQ_UI"

.field private static final TITLE:[Ljava/lang/String;

.field private static final W:I = 0x18a

.field private static volatile activeAudio:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/LinearLayout;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile effectsNavigationPending:Z

.field private static volatile lastSoundInvokedRow:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 35
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s691:Ljava/lang/String;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s692:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s693:Ljava/lang/String;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s694:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s695:Ljava/lang/String;

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->TITLE:[Ljava/lang/String;

    .line 38
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s696:Ljava/lang/String;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s697:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s698:Ljava/lang/String;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s699:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s700:Ljava/lang/String;

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->HZ:[Ljava/lang/String;

    .line 41
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s701:Ljava/lang/String;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s702:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s703:Ljava/lang/String;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s704:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s705:Ljava/lang/String;

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->DETAILS:[Ljava/lang/String;

    .line 48
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s706:Ljava/lang/String;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s707:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s708:Ljava/lang/String;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s709:Ljava/lang/String;

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->OEM:[Ljava/lang/String;

    .line 50
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->MAIN:Landroid/os/Handler;

    .line 51
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->effectsNavigationPending:Z

    .line 53
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->activeAudio:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/os/Handler;
    .locals 1

    .line 33
    sget-object v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$100(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;II)Z
    .locals 0

    .line 33
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->applyOrdinaryAi(Landroid/content/Context;II)Z

    move-result p0

    return p0
.end method

.method private static addAiNightToggle(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/view/View;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 824
    const-string v0, "com.jmgo.setting.widget.ConfigItem"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 825
    const-string v1, "kotlin.jvm.functions.Function2"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 826
    const-string v2, "kotlin.Unit"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "INSTANCE"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 827
    const-class v4, Landroid/content/Context;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 828
    const/4 v5, 0x1

    new-array v6, v5, [Z

    const/4 v7, 0x0

    aput-boolean v7, v6, v7

    .line 829
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v8

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v9

    new-instance v10, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda40;

    invoke-direct {v10, v6, v2, p0, v4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda40;-><init>([ZLjava/lang/Object;Landroid/content/Context;Ljava/lang/Object;)V

    invoke-static {v8, v9, v10}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v2

    .line 860
    const-class v6, Ljava/lang/String;

    const-class v8, Ljava/lang/String;

    filled-new-array {v6, v8, v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v6, "buildToggle"

    invoke-virtual {v0, v6, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const-string v6, "toggle"

    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s710:Ljava/lang/String;

    filled-new-array {v6, v8, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 861
    invoke-virtual {v1, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 863
    :try_start_0
    const-string v1, "com.jmgo.setting.widget.ConfigItemKt"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "showPopString"

    const-class v6, Landroid/view/View;

    const-class v8, Ljava/lang/String;

    filled-new-array {v6, v8}, [Ljava/lang/Class;

    move-result-object v6

    .line 864
    invoke-virtual {v1, v2, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s711:Ljava/lang/String;

    filled-new-array {v4, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 865
    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 868
    :catchall_0
    move-exception v1

    :goto_0
    nop

    .line 869
    move-object v1, v4

    check-cast v1, Landroid/view/View;

    const-string v2, "settings_plus_ai_night"

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 870
    const-string v2, "com.jmgo.setting.utils.ViewExtKt"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-class v6, Landroid/widget/LinearLayout;

    filled-new-array {v6, v0}, [Ljava/lang/Class;

    move-result-object v0

    .line 871
    const-string v6, "addConfigItem"

    invoke-virtual {v2, v6, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p1, v4}, [Ljava/lang/Object;

    move-result-object p1

    .line 872
    invoke-virtual {v0, v3, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 873
    :try_start_1
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "setChecked"

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 874
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->nightWanted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 875
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    move v5, v7

    .line 874
    :goto_1
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v4, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 876
    goto :goto_2

    :catchall_1
    move-exception p1

    const-string v0, "JMGO_EQ_UI"

    const-string v2, "AI_NIGHT_START_STATE_FAILED"

    invoke-static {v0, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 877
    :goto_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->available(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_1

    const p0, 0x3f0ccccd    # 0.55f

    invoke-virtual {v1, p0}, Landroid/view/View;->setAlpha(F)V

    .line 878
    :cond_1
    return-object v1
.end method

.method private static addRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1085
    const-string v0, "com.jmgo.setting.widget.ConfigItem"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1086
    const-string v1, "kotlin.jvm.functions.Function1"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1087
    const-string v2, "kotlin.Unit"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "INSTANCE"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1088
    const-class v4, Landroid/content/Context;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 1089
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v5

    new-instance v6, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda15;

    invoke-direct {v6, p0, p4, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda15;-><init>(Landroid/view/View;Ljava/lang/Runnable;Ljava/lang/Object;)V

    invoke-static {v4, v5, v6}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p4

    .line 1099
    const-class v2, Ljava/lang/String;

    const-class v4, Ljava/lang/String;

    const-class v5, Ljava/lang/String;

    filled-new-array {v2, v4, v5, v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "buildButton"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const-string v2, "button"

    filled-new-array {v2, p2, v3, p4}, [Ljava/lang/Object;

    move-result-object p2

    .line 1100
    invoke-virtual {v1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1101
    const-string p2, "com.jmgo.setting.utils.ViewExtKt"

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    const-class p4, Landroid/widget/LinearLayout;

    filled-new-array {p4, v0}, [Ljava/lang/Class;

    move-result-object p4

    .line 1102
    const-string v0, "addConfigItem"

    invoke-virtual {p2, v0, p4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, v3, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1103
    const-string p1, "com.jmgo.setting.widget.ConfigItemKt"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-class p2, Landroid/view/View;

    const-class p4, Ljava/lang/String;

    filled-new-array {p2, p4}, [Ljava/lang/Class;

    move-result-object p2

    .line 1104
    const-string p4, "showPopString"

    invoke-virtual {p1, p4, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    filled-new-array {p0, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, v3, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1105
    return-object p0
.end method

.method private static aiOption(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZII[Z[Landroid/widget/PopupWindow;)V
    .locals 8

    .line 556
    new-instance v7, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda37;

    move-object v0, v7

    move-object v1, p6

    move-object v2, p0

    move v3, p4

    move v4, p5

    move-object v5, p7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda37;-><init>([ZLandroid/content/Context;II[Landroid/widget/PopupWindow;Ljava/lang/String;)V

    invoke-static {p0, p1, p2, p3, v7}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 574
    return-void
.end method

.method private static applyOrdinaryAi(Landroid/content/Context;II)Z
    .locals 0

    .line 551
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/DurableAiAudio;->select(Landroid/content/Context;II)Z

    move-result p0

    return p0
.end method

.method public static attachAudioPage(Ljava/lang/Object;Landroid/view/View;)V
    .locals 8

    .line 1187
    const-string v0, "JMGO_EQ_UI"

    if-eqz p0, :cond_6

    instance-of v1, p1, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_6

    const-string v1, "KD11CN"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 1188
    :cond_0
    check-cast p1, Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1189
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->activeAudio:Ljava/lang/ref/WeakReference;

    .line 1193
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1194
    move v3, v2

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v5, "settings_plus_eq_row"

    if-ge v3, v4, :cond_2

    .line 1195
    :try_start_1
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1196
    new-instance p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda4;

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda4;-><init>()V

    const-wide/16 v1, 0x118

    invoke-virtual {p1, p0, v1, v2}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1197
    return-void

    .line 1194
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1201
    :cond_2
    new-instance v3, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Object;Landroid/content/Context;)V

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 1214
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s581:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s712:Ljava/lang/String;

    new-instance v6, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda6;

    invoke-direct {v6, v1, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda6;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-static {v1, p1, v3, v4, v6}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    .line 1217
    invoke-virtual {v3, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1218
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s580:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s713:Ljava/lang/String;

    new-instance v5, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda7;

    invoke-direct {v5, v1, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda7;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-static {v1, p1, v3, v4, v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    .line 1221
    const-string v4, "settings_plus_eq_presets"

    invoke-virtual {v3, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1224
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s714:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s715:Ljava/lang/String;

    new-instance v5, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda8;

    invoke-direct {v5, v1, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda8;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-static {v1, p1, v3, v4, v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    .line 1227
    const-string v4, "settings_plus_ai_separation"

    invoke-virtual {v3, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1228
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s716:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s717:Ljava/lang/String;

    new-instance v5, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda9;

    invoke-direct {v5, v1, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda9;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-static {v1, p1, v3, v4, v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    .line 1231
    const-string v4, "settings_plus_ai_dialogue"

    invoke-virtual {v3, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1232
    invoke-static {v1, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->addAiNightToggle(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/view/View;

    .line 1233
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->moveBassBelowAiNight(Ljava/lang/Object;Landroid/widget/LinearLayout;)V

    .line 1236
    const-string v3, "dtsDrc"

    const-string v4, "audioDE"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    :goto_1
    const/16 v4, 0x8

    const/4 v5, 0x1

    const/4 v6, 0x2

    if-ge v2, v6, :cond_4

    aget-object v6, v3, v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1238
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 1239
    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1240
    invoke-virtual {v6, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 1241
    instance-of v6, v5, Landroid/view/View;

    if-eqz v6, :cond_3

    check-cast v5, Landroid/view/View;

    invoke-virtual {v5, v4}, Landroid/view/View;->setVisibility(I)V
    :try_end_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 1242
    :catch_0
    move-exception v4

    :cond_3
    :goto_2
    nop

    .line 1236
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1244
    :cond_4
    :try_start_3
    invoke-static {v1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->probe(Landroid/content/Context;)V

    .line 1251
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "audioMode"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 1252
    invoke-virtual {v2, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1253
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1254
    instance-of v2, p0, Landroid/view/View;

    if-eqz v2, :cond_5

    .line 1255
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1256
    const-string p0, "OEM_AUDIO_MODE_ROW_HIDDEN_2_REPLACEMENTS"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1258
    :cond_5
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s718:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s719:Ljava/lang/String;

    new-instance v3, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda10;

    invoke-direct {v3, v1, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda10;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-static {v1, p1, p0, v2, v3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object p0

    .line 1262
    const-string v1, "settings_plus_audio_defaults"

    invoke-virtual {p0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1265
    new-instance v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda11;-><init>(Landroid/view/View;Landroid/widget/LinearLayout;)V

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 1272
    new-instance p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda12;

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda12;-><init>()V

    const-wide/16 v1, 0x17c

    invoke-virtual {p1, p0, v1, v2}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1273
    const-string p0, "SOUND_ROWS_ATTACHED eq=true presets=true ai=durable reset=true"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1277
    goto :goto_3

    .line 1274
    :catchall_0
    move-exception p0

    .line 1275
    const-string p1, "SOUND_ROWS_ATTACH_FAILED"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1278
    :goto_3
    return-void

    .line 1187
    :cond_6
    :goto_4
    return-void
.end method

.method public static decorateOEMEffectsPage(Landroid/view/View;)V
    .locals 10

    .line 1062
    const-string v0, "JMGO_EQ_UI"

    sget-boolean v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->effectsNavigationPending:Z

    if-eqz v1, :cond_6

    if-nez p0, :cond_0

    goto/16 :goto_4

    .line 1063
    :cond_0
    const/4 v1, 0x0

    sput-boolean v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->effectsNavigationPending:Z

    .line 1065
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 1066
    const-string v3, "item_audio_mode_standard"

    const-string v4, "item_audio_mode_music"

    const-string v5, "item_audio_mode_cinema"

    const-string v6, "item_audio_mode_sports"

    const-string v7, "item_audio_mode_user"

    const-string v8, "jmgo_sound"

    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1071
    nop

    .line 1072
    move v4, v1

    :goto_0
    const/4 v5, 0x0

    const-string v6, "id"

    const/4 v7, 0x6

    if-ge v1, v7, :cond_3

    :try_start_1
    aget-object v7, v3, v1

    .line 1073
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v7, v6, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 1074
    if-nez v6, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 1075
    :goto_1
    if-eqz v5, :cond_2

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v4, v4, 0x1

    .line 1072
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1077
    :cond_3
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v3, "page_title"

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v6, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1078
    if-nez v1, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 1079
    :goto_2
    instance-of p0, v5, Landroid/widget/TextView;

    if-eqz p0, :cond_5

    move-object p0, v5

    check-cast p0, Landroid/widget/TextView;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s720:Ljava/lang/String;

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1080
    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OEM_EFFECTS_ONLY_VIEW rowsHidden="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " header="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    instance-of v1, v5, Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1082
    goto :goto_3

    :catchall_0
    move-exception p0

    const-string v1, "OEM_EFFECTS_ONLY_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1083
    :goto_3
    return-void

    .line 1062
    :cond_6
    :goto_4
    return-void
.end method

.method private static dialogueChoice(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;I[Landroid/widget/TextView;[Ljava/lang/String;[I[Z[Landroid/widget/PopupWindow;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 0

    .line 536
    const/4 p5, 0x0

    aget p7, p6, p5

    if-ne p7, p3, :cond_0

    const/4 p5, 0x1

    :cond_0
    invoke-static {p0, p1, p2, p5, p9}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    .line 537
    aput-object p1, p4, p3

    .line 538
    new-instance p2, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda62;

    invoke-direct {p2, p1, p0, p6, p3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda62;-><init>(Landroid/widget/TextView;Landroid/content/Context;[II)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 544
    invoke-static {p1, p8}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dialogueLeftToParent(Landroid/view/View;[Landroid/widget/PopupWindow;)V

    .line 545
    return-object p1
.end method

.method private static dialogueLeftToParent(Landroid/view/View;[Landroid/widget/PopupWindow;)V
    .locals 1

    .line 453
    new-instance v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda29;

    invoke-direct {v0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda29;-><init>([Landroid/widget/PopupWindow;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 461
    return-void
.end method

.method private static dockAction(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 3

    .line 252
    const/16 v0, 0xd

    const v1, -0xe0d11

    invoke-static {p0, p2, v0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    .line 253
    const/16 v0, 0x11

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 254
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 255
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 256
    const/4 v0, 0x0

    invoke-static {p0, v0, v0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 257
    new-instance v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda35;

    invoke-direct {v1, p2, p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda35;-><init>(Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 261
    new-instance v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda36;

    invoke-direct {v1, p3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda36;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 262
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42240000    # 41.0f

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p3, v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 263
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 264
    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, p3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 265
    const/high16 v0, 0x41100000    # 9.0f

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 266
    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 267
    return-object p2
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 104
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

.method static synthetic lambda$addAiNightToggle$37(Landroid/content/Context;Ljava/lang/Object;[ZZZ)V
    .locals 6

    .line 839
    const-string v0, "JMGO_EQ_UI"

    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->nightWanted(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 840
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->isEnabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    .line 841
    :goto_0
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "setChecked"

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 842
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, p1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 843
    goto :goto_1

    :catchall_0
    move-exception p1

    const-string v3, "AI_NIGHT_UI_REFRESH_FAILED"

    invoke-static {v0, v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 844
    :goto_1
    aput-boolean v2, p2, v2

    .line 845
    if-eqz p3, :cond_3

    if-eq p4, v1, :cond_1

    goto :goto_3

    .line 847
    :cond_1
    if-eqz p4, :cond_2

    .line 848
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s721:Ljava/lang/String;

    goto :goto_2

    :cond_2
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s722:Ljava/lang/String;

    .line 847
    :goto_2
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_4

    .line 846
    :cond_3
    :goto_3
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s723:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 849
    :goto_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "AI_NIGHT_TOGGLE requested="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " actual="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " success="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 851
    return-void
.end method

.method static synthetic lambda$addAiNightToggle$38(Landroid/content/Context;ZLjava/lang/Object;[Z)V
    .locals 8

    .line 837
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/DurableAiAudio;->setNight(Landroid/content/Context;Z)Z

    move-result v4

    .line 838
    sget-object v6, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->MAIN:Landroid/os/Handler;

    new-instance v7, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda26;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda26;-><init>(Landroid/content/Context;Ljava/lang/Object;[ZZZ)V

    invoke-virtual {v6, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 852
    return-void
.end method

.method static synthetic lambda$addAiNightToggle$39([ZLjava/lang/Object;Landroid/content/Context;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 831
    const-string v0, "invoke"

    invoke-virtual {p5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 832
    aget-boolean p4, p0, v2

    if-eqz p4, :cond_0

    return-object p1

    .line 833
    :cond_0
    if-eqz p6, :cond_1

    array-length p4, p6

    if-le p4, v1, :cond_1

    sget-object p4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aget-object p5, p6, v1

    .line 834
    invoke-virtual {p4, p5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    move p4, v1

    goto :goto_0

    :cond_1
    move p4, v2

    .line 835
    :goto_0
    aput-boolean v1, p0, v2

    .line 836
    new-instance p5, Ljava/lang/Thread;

    new-instance p6, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda53;

    invoke-direct {p6, p2, p4, p3, p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda53;-><init>(Landroid/content/Context;ZLjava/lang/Object;[Z)V

    const-string p0, "JMGO-AI-Night"

    invoke-direct {p5, p6, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 852
    invoke-virtual {p5}, Ljava/lang/Thread;->start()V

    .line 853
    return-object p1

    .line 855
    :cond_2
    const-string p0, "hashCode"

    invoke-virtual {p5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {p4}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 856
    :cond_3
    const-string p0, "equals"

    invoke-virtual {p5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 857
    if-eqz p6, :cond_4

    array-length p0, p6

    if-lez p0, :cond_4

    aget-object p0, p6, v2

    if-ne p4, p0, :cond_4

    goto :goto_1

    :cond_4
    move v1, v2

    :goto_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 858
    :cond_5
    const-string p0, "JMGO AI night toggle"

    return-object p0
.end method

.method static synthetic lambda$addRow$57(Landroid/view/View;Ljava/lang/Runnable;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1090
    const-string v0, "invoke"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1091
    sput-object p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->lastSoundInvokedRow:Landroid/view/View;

    .line 1092
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1093
    return-object p2

    .line 1095
    :cond_0
    const-string p0, "hashCode"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {p3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 1096
    :cond_1
    const-string p0, "equals"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x0

    if-eqz p5, :cond_2

    array-length p1, p5

    if-lez p1, :cond_2

    aget-object p1, p5, p0

    if-ne p3, p1, :cond_2

    const/4 p0, 0x1

    :cond_2
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 1097
    :cond_3
    const-string p0, "JMGO Sound native row"

    return-object p0
.end method

.method static synthetic lambda$aiOption$21([ZZ[Landroid/widget/PopupWindow;Landroid/content/Context;Ljava/lang/String;II)V
    .locals 2

    .line 562
    const/4 v0, 0x0

    aput-boolean v0, p0, v0

    .line 563
    const-string p0, "/"

    const-string v1, "JMGO_EQ_UI"

    if-eqz p1, :cond_1

    .line 564
    aget-object p1, p2, v0

    if-eqz p1, :cond_0

    aget-object p1, p2, v0

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 565
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "AI \u00b7 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s724:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 566
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "AI_PRESET_APPLIED "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 568
    :cond_1
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s725:Ljava/lang/String;

    invoke-static {p3, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 569
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "AI_PRESET_FAILED "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 571
    :goto_0
    return-void
.end method

.method static synthetic lambda$aiOption$22(Landroid/content/Context;II[Z[Landroid/widget/PopupWindow;Ljava/lang/String;)V
    .locals 10

    .line 560
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->applyOrdinaryAi(Landroid/content/Context;II)Z

    move-result v2

    .line 561
    sget-object v8, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->MAIN:Landroid/os/Handler;

    new-instance v9, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda24;

    move-object v0, v9

    move-object v1, p3

    move-object v3, p4

    move-object v4, p0

    move-object v5, p5

    move v6, p1

    move v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda24;-><init>([ZZ[Landroid/widget/PopupWindow;Landroid/content/Context;Ljava/lang/String;II)V

    invoke-virtual {v8, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 572
    return-void
.end method

.method static synthetic lambda$aiOption$23([ZLandroid/content/Context;II[Landroid/widget/PopupWindow;Ljava/lang/String;)V
    .locals 9

    .line 557
    const/4 v0, 0x0

    aget-boolean v1, p0, v0

    if-eqz v1, :cond_0

    return-void

    .line 558
    :cond_0
    const/4 v1, 0x1

    aput-boolean v1, p0, v0

    .line 559
    new-instance v0, Ljava/lang/Thread;

    new-instance v8, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda22;

    move-object v1, v8

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p0

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda22;-><init>(Landroid/content/Context;II[Z[Landroid/widget/PopupWindow;Ljava/lang/String;)V

    const-string p0, "JMGO-AIVS-Preset"

    invoke-direct {v0, v8, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 572
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 573
    return-void
.end method

.method static synthetic lambda$attachAudioPage$62()V
    .locals 0

    .line 1196
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->maybeOpenPending()Z

    return-void
.end method

.method static synthetic lambda$attachAudioPage$63(Ljava/lang/Object;Landroid/content/Context;)V
    .locals 3

    .line 1203
    const-string v0, "JMGO_EQ_UI"

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "audioOut"

    .line 1204
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 1205
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1206
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1207
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_0

    .line 1208
    check-cast p0, Landroid/view/View;

    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->bind(Landroid/content/Context;Landroid/view/View;)V

    goto :goto_0

    .line 1209
    :cond_0
    const-string p0, "AUDIO_OUT_ROW_NOT_ADVERTISED"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1212
    :goto_0
    goto :goto_1

    .line 1210
    :catchall_0
    move-exception p0

    .line 1211
    const-string p1, "AUDIO_OUT_VISIBILITY_UNAVAILABLE"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1213
    :goto_1
    return-void
.end method

.method static synthetic lambda$attachAudioPage$64(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 1216
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showEq(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$attachAudioPage$65(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 1220
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showPresets(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$attachAudioPage$66(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 1226
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showAivsSeparation(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$attachAudioPage$67(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 1230
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showAiDialogue(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$attachAudioPage$68(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 1261
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showAudioDefaults(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$attachAudioPage$69(Landroid/view/View;Landroid/widget/LinearLayout;)V
    .locals 2

    .line 1266
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eq v0, p1, :cond_0

    return-void

    .line 1267
    :cond_0
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 1268
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1269
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SOUND_DEFAULTS_MOVED_TO_PAGE_END index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1270
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1269
    const-string p1, "JMGO_EQ_UI"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1271
    return-void
.end method

.method static synthetic lambda$attachAudioPage$70()V
    .locals 0

    .line 1272
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->maybeOpenPending()Z

    return-void
.end method

.method static synthetic lambda$dialogueChoice$20(Landroid/widget/TextView;Landroid/content/Context;[IILandroid/view/View;Z)V
    .locals 1

    .line 539
    const/4 p4, 0x0

    aget v0, p2, p4

    if-ne v0, p3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, p4

    :goto_0
    invoke-static {p1, p5, v0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 541
    if-eqz p5, :cond_1

    const/4 p1, -0x1

    goto :goto_1

    .line 542
    :cond_1
    aget p1, p2, p4

    if-ne p1, p3, :cond_2

    const p1, -0x411536

    goto :goto_1

    :cond_2
    const p1, -0xe0d11

    .line 541
    :goto_1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 543
    return-void
.end method

.method static synthetic lambda$dialogueLeftToParent$17([Landroid/widget/PopupWindow;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 454
    const/16 p1, 0x15

    const/4 v0, 0x0

    if-ne p2, p1, :cond_1

    .line 455
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    aget-object p1, p0, v0

    if-eqz p1, :cond_0

    .line 456
    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 457
    :cond_0
    const/4 p0, 0x1

    return p0

    .line 459
    :cond_1
    return v0
.end method

.method static synthetic lambda$dockAction$3(Landroid/widget/TextView;Landroid/content/Context;Landroid/view/View;Z)V
    .locals 0

    .line 258
    const/4 p2, 0x0

    invoke-static {p1, p3, p2}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 259
    if-eqz p3, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const p1, -0xe0d11

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 260
    return-void
.end method

.method static synthetic lambda$dockAction$4(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 261
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$mixSlider$18(Landroid/widget/LinearLayout;Landroid/content/Context;Landroid/widget/SeekBar;Landroid/widget/TextView;Ljava/lang/String;Landroid/view/View;Z)V
    .locals 0

    .line 480
    const/4 p5, 0x0

    invoke-static {p1, p6, p5}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 481
    nop

    .line 482
    if-eqz p6, :cond_0

    const p0, -0x99142b

    goto :goto_0

    :cond_0
    const p0, -0x9b3a4c

    .line 481
    :goto_0
    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 483
    nop

    .line 484
    const/4 p0, -0x1

    if-eqz p6, :cond_1

    move p1, p0

    goto :goto_1

    :cond_1
    const p1, -0x472226

    .line 483
    :goto_1
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 485
    if-eqz p6, :cond_2

    goto :goto_2

    :cond_2
    const p0, -0x160d0c

    :goto_2
    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 486
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "AI_MANUAL_SCALE_FOCUS "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " focused="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_EQ_UI"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 487
    return-void
.end method

.method static synthetic lambda$mixSlider$19(Landroid/widget/SeekBar;Ljava/lang/Runnable;Ljava/lang/String;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 498
    const/16 p3, 0x15

    const/4 v0, 0x0

    const/16 v1, 0x16

    if-eq p4, p3, :cond_1

    if-ne p4, v1, :cond_0

    goto :goto_0

    .line 511
    :cond_0
    return v0

    .line 500
    :cond_1
    :goto_0
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    if-nez p3, :cond_4

    .line 501
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result p3

    .line 502
    if-ne p4, v1, :cond_2

    const/4 p4, 0x5

    goto :goto_1

    :cond_2
    const/4 p4, -0x5

    .line 503
    :goto_1
    add-int p5, p3, p4

    invoke-static {v0, p5}, Ljava/lang/Math;->max(II)I

    move-result p5

    const/16 v0, 0x64

    invoke-static {v0, p5}, Ljava/lang/Math;->min(II)I

    move-result p5

    .line 504
    invoke-virtual {p0, p5}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 505
    if-eq p5, p3, :cond_3

    if-eqz p1, :cond_3

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 506
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "AI_MANUAL_SLIDER_ARROW "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " value="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " delta="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_EQ_UI"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 509
    :cond_4
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$option$5(Landroid/widget/TextView;Landroid/content/Context;ZLandroid/view/View;Z)V
    .locals 0

    .line 277
    invoke-static {p1, p4, p2}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 278
    if-eqz p4, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    const p1, -0x411536

    goto :goto_0

    :cond_1
    const p1, -0xe0d11

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 279
    return-void
.end method

.method static synthetic lambda$option$6(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 280
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$popup$0(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 229
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 230
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 231
    invoke-virtual {p1}, Landroid/view/View;->hasWindowFocus()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 232
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/view/View;->setFocusable(Z)V

    .line 233
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    .line 234
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "SOUND_POPUP_FOCUS_RESTORED tag="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_EQ_UI"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    :cond_0
    return-void
.end method

.method static synthetic lambda$popup$1(Landroid/view/View;Landroid/view/View;)V
    .locals 3

    .line 227
    if-nez p0, :cond_0

    return-void

    .line 228
    :cond_0
    new-instance v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda23;-><init>(Landroid/view/View;Landroid/view/View;)V

    const-wide/16 v1, 0x5a

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 237
    return-void
.end method

.method static synthetic lambda$popup$2(Landroid/content/Context;)V
    .locals 0

    .line 242
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NativeSoundHint;->hide(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$showAiDialogue$25([ZZ[IILandroid/content/Context;[Landroid/widget/TextView;[Ljava/lang/String;)V
    .locals 1

    .line 653
    const/4 v0, 0x0

    aput-boolean v0, p0, v0

    .line 654
    if-eqz p1, :cond_0

    .line 655
    aput p3, p2, v0

    .line 656
    invoke-static {p4, p5, p6, p3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->redrawDialogueChoices(Landroid/content/Context;[Landroid/widget/TextView;[Ljava/lang/String;I)V

    .line 657
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "AI_DIALOGUE_PERSIST_NO_DISMISS "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_EQ_UI"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 658
    :cond_0
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s726:Ljava/lang/String;

    invoke-static {p4, p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 659
    :goto_0
    return-void
.end method

.method static synthetic lambda$showAiDialogue$26(Landroid/content/Context;[[II[Z[I[Landroid/widget/TextView;[Ljava/lang/String;)V
    .locals 9

    .line 650
    aget-object v0, p1, p2

    const/4 v1, 0x0

    aget v0, v0, v1

    aget-object p1, p1, p2

    const/4 v1, 0x1

    aget p1, p1, v1

    invoke-static {p0, v0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->applyOrdinaryAi(Landroid/content/Context;II)Z

    move-result v3

    .line 652
    sget-object p1, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda0;

    move-object v1, v0

    move-object v2, p3

    move-object v4, p4

    move v5, p2

    move-object v6, p0

    move-object v7, p5

    move-object v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda0;-><init>([ZZ[IILandroid/content/Context;[Landroid/widget/TextView;[Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 660
    return-void
.end method

.method static synthetic lambda$showAiDialogue$27([Z[I[Ljava/lang/Runnable;Landroid/content/Context;[[II[I[Landroid/widget/TextView;[Ljava/lang/String;)V
    .locals 10

    .line 644
    const/4 v0, 0x0

    aget-boolean v1, p0, v0

    if-eqz v1, :cond_0

    return-void

    .line 645
    :cond_0
    aget v1, p1, v0

    const/4 v2, 0x1

    add-int/2addr v1, v2

    aput v1, p1, v0

    .line 646
    aget-object v1, p2, v0

    if-eqz v1, :cond_1

    .line 647
    sget-object v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->MAIN:Landroid/os/Handler;

    aget-object v3, p2, v0

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 648
    :cond_1
    aput-boolean v2, p0, v0

    .line 649
    new-instance v8, Ljava/lang/Thread;

    new-instance v9, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda18;

    move-object v0, v9

    move-object v1, p3

    move-object v2, p4

    move v3, p5

    move-object v4, p0

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    invoke-direct/range {v0 .. v7}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda18;-><init>(Landroid/content/Context;[[II[Z[I[Landroid/widget/TextView;[Ljava/lang/String;)V

    const-string v0, "JMGO-Dialogue-Preset"

    invoke-direct {v8, v9, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 660
    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    .line 661
    return-void
.end method

.method static synthetic lambda$showAiDialogue$28([ZZ[ILandroid/content/Context;[Landroid/widget/TextView;[Ljava/lang/String;II)V
    .locals 1

    .line 674
    const/4 v0, 0x0

    aput-boolean v0, p0, v0

    .line 675
    if-eqz p1, :cond_0

    .line 676
    const/4 p0, 0x4

    aput p0, p2, v0

    .line 677
    invoke-static {p3, p4, p5, p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->redrawDialogueChoices(Landroid/content/Context;[Landroid/widget/TextView;[Ljava/lang/String;I)V

    .line 678
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "AI_MANUAL_PROFILE_RESTORED "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_EQ_UI"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 679
    :cond_0
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s727:Ljava/lang/String;

    invoke-static {p3, p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 680
    :goto_0
    return-void
.end method

.method static synthetic lambda$showAiDialogue$29(Landroid/content/Context;II[Z[I[Landroid/widget/TextView;[Ljava/lang/String;)V
    .locals 11

    .line 672
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->applyOrdinaryAi(Landroid/content/Context;II)Z

    move-result v2

    .line 673
    sget-object v9, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->MAIN:Landroid/os/Handler;

    new-instance v10, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;

    move-object v0, v10

    move-object v1, p3

    move-object v3, p4

    move-object v4, p0

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move v7, p1

    move v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda64;-><init>([ZZ[ILandroid/content/Context;[Landroid/widget/TextView;[Ljava/lang/String;II)V

    invoke-virtual {v9, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 681
    return-void
.end method

.method static synthetic lambda$showAiDialogue$30([Z[Z[I[Ljava/lang/Runnable;[ILandroid/content/Context;[I[Landroid/widget/TextView;[Ljava/lang/String;)V
    .locals 10

    .line 665
    const/4 v0, 0x0

    aget-boolean v1, p0, v0

    if-nez v1, :cond_2

    aget-boolean v1, p1, v0

    if-nez v1, :cond_0

    goto :goto_0

    .line 666
    :cond_0
    aget v1, p2, v0

    const/4 v2, 0x1

    add-int/2addr v1, v2

    aput v1, p2, v0

    .line 667
    aget-object v1, p3, v0

    if-eqz v1, :cond_1

    .line 668
    sget-object v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->MAIN:Landroid/os/Handler;

    aget-object v3, p3, v0

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 669
    :cond_1
    aget v3, p4, v0

    aget v4, p4, v2

    .line 670
    aput-boolean v2, p0, v0

    .line 671
    new-instance v8, Ljava/lang/Thread;

    new-instance v9, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda32;

    move-object v0, v9

    move-object v1, p5

    move v2, v3

    move v3, v4

    move-object v4, p0

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    invoke-direct/range {v0 .. v7}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda32;-><init>(Landroid/content/Context;II[Z[I[Landroid/widget/TextView;[Ljava/lang/String;)V

    const-string v0, "JMGO-Dialogue-Manual-Profile"

    invoke-direct {v8, v9, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 681
    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    .line 682
    return-void

    .line 665
    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic lambda$showAiDialogue$31(Landroid/widget/TextView;[ILandroid/content/Context;[Landroid/widget/TextView;[Ljava/lang/String;[Ljava/lang/Runnable;[I[Landroid/widget/PopupWindow;[Z[ILandroid/content/SharedPreferences;[I[Z)V
    .locals 13

    .line 709
    move-object v0, p0

    const/4 v10, 0x0

    invoke-virtual {p0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 710
    const/4 v11, 0x1

    invoke-virtual {p0, v11}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 711
    const/4 v0, 0x4

    aput v0, p1, v10

    .line 712
    move-object v6, p2

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    invoke-static {p2, v1, v2, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->redrawDialogueChoices(Landroid/content/Context;[Landroid/widget/TextView;[Ljava/lang/String;I)V

    .line 713
    aget-object v0, p5, v10

    if-eqz v0, :cond_0

    .line 714
    sget-object v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->MAIN:Landroid/os/Handler;

    aget-object v1, p5, v10

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 715
    :cond_0
    aget v0, p6, v10

    add-int/lit8 v1, v0, 0x1

    aput v1, p6, v10

    .line 716
    new-instance v12, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;

    move-object v0, v12

    move-object/from16 v2, p6

    move-object/from16 v3, p7

    move-object/from16 v4, p8

    move-object/from16 v5, p9

    move-object v6, p2

    move-object/from16 v7, p10

    move-object/from16 v8, p11

    move-object/from16 v9, p12

    invoke-direct/range {v0 .. v9}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;-><init>(I[I[Landroid/widget/PopupWindow;[Z[ILandroid/content/Context;Landroid/content/SharedPreferences;[I[Z)V

    .line 749
    aput-object v12, p5, v10

    .line 750
    sget-object v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->MAIN:Landroid/os/Handler;

    const-wide/16 v1, 0x104

    invoke-virtual {v0, v12, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 751
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AI_MANUAL_REVEALED_ON_SLIDER_MOVE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v1, p9, v10

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v1, p9, v11

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO_EQ_UI"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 753
    return-void
.end method

.method static synthetic lambda$showAiDialogue$32([ZZ[III[ZLandroid/widget/TextView;[ILandroid/content/Context;[Landroid/widget/TextView;[Ljava/lang/String;)V
    .locals 1

    .line 784
    const/4 v0, 0x0

    aput-boolean v0, p0, v0

    .line 785
    if-eqz p1, :cond_0

    .line 786
    aput p3, p2, v0

    const/4 p0, 0x1

    aput p4, p2, p0

    .line 787
    aput-boolean p0, p5, v0

    .line 788
    invoke-virtual {p6, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 789
    invoke-virtual {p6, p0}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 790
    const/4 p0, 0x4

    aput p0, p7, v0

    .line 791
    invoke-static {p8, p9, p10, p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->redrawDialogueChoices(Landroid/content/Context;[Landroid/widget/TextView;[Ljava/lang/String;I)V

    .line 792
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "AI_MANUAL_PROFILE_SAVED "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_EQ_UI"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 793
    :cond_0
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s728:Ljava/lang/String;

    invoke-static {p8, p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 794
    :goto_0
    return-void
.end method

.method static synthetic lambda$showAiDialogue$33(Landroid/content/Context;IILandroid/content/SharedPreferences;[Z[I[ZLandroid/widget/TextView;[I[Landroid/widget/TextView;[Ljava/lang/String;)V
    .locals 14

    .line 779
    invoke-static/range {p0 .. p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->applyOrdinaryAi(Landroid/content/Context;II)Z

    move-result v0

    .line 780
    if-eqz v0, :cond_0

    invoke-interface/range {p3 .. p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "saved"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 781
    const-string v1, "voice"

    move v6, p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "accomp"

    move/from16 v7, p2

    invoke-interface {v0, v1, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    move v4, v0

    goto :goto_0

    .line 780
    :cond_0
    move v6, p1

    move/from16 v7, p2

    move v4, v0

    .line 782
    :goto_0
    nop

    .line 783
    sget-object v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda3;

    move-object v2, v1

    move-object/from16 v3, p4

    move-object/from16 v5, p5

    move v6, p1

    move/from16 v7, p2

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object v11, p0

    move-object/from16 v12, p9

    move-object/from16 v13, p10

    invoke-direct/range {v2 .. v13}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda3;-><init>([ZZ[III[ZLandroid/widget/TextView;[ILandroid/content/Context;[Landroid/widget/TextView;[Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 795
    return-void
.end method

.method static synthetic lambda$showAiDialogue$34([Z[I[Ljava/lang/Runnable;[ILandroid/content/Context;Landroid/content/SharedPreferences;[I[ZLandroid/widget/TextView;[I[Landroid/widget/TextView;[Ljava/lang/String;)V
    .locals 14

    .line 768
    const/4 v0, 0x0

    aget-boolean v1, p0, v0

    if-eqz v1, :cond_0

    return-void

    .line 769
    :cond_0
    aget v1, p1, v0

    const/4 v2, 0x1

    add-int/2addr v1, v2

    aput v1, p1, v0

    .line 770
    aget-object v1, p2, v0

    if-eqz v1, :cond_1

    .line 771
    sget-object v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->MAIN:Landroid/os/Handler;

    aget-object v3, p2, v0

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 772
    :cond_1
    aget v1, p3, v0

    aget v3, p3, v2

    add-int/2addr v1, v3

    if-nez v1, :cond_2

    .line 773
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s729:Ljava/lang/String;

    move-object/from16 v1, p4

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 774
    return-void

    .line 776
    :cond_2
    move-object/from16 v1, p4

    aget v3, p3, v0

    aget v4, p3, v2

    .line 777
    aput-boolean v2, p0, v0

    .line 778
    new-instance v12, Ljava/lang/Thread;

    new-instance v13, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda61;

    move-object v0, v13

    move v2, v3

    move v3, v4

    move-object/from16 v4, p5

    move-object v5, p0

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    invoke-direct/range {v0 .. v11}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda61;-><init>(Landroid/content/Context;IILandroid/content/SharedPreferences;[Z[I[ZLandroid/widget/TextView;[I[Landroid/widget/TextView;[Ljava/lang/String;)V

    const-string v0, "JMGO-Dialogue-Manual-Save"

    invoke-direct {v12, v13, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 795
    invoke-virtual {v12}, Ljava/lang/Thread;->start()V

    .line 796
    return-void
.end method

.method static synthetic lambda$showAiDialogue$35([Landroid/widget/PopupWindow;)V
    .locals 2

    .line 798
    const/4 v0, 0x0

    aget-object v1, p0, v0

    if-eqz v1, :cond_0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$showAiDialogue$36([Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 2

    .line 808
    const/4 v0, 0x0

    aget-object v1, p0, v0

    if-eqz v1, :cond_0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 809
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 810
    :cond_0
    return-void
.end method

.method static synthetic lambda$showAivsSeparation$24([Landroid/widget/PopupWindow;)V
    .locals 1

    .line 593
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method

.method static synthetic lambda$showAudioDefaults$58([ZZ[Landroid/widget/PopupWindow;Landroid/content/Context;)V
    .locals 1

    .line 1166
    const/4 v0, 0x0

    aput-boolean v0, p0, v0

    .line 1167
    if-eqz p1, :cond_1

    .line 1168
    aget-object p0, p2, v0

    if-eqz p0, :cond_0

    aget-object p0, p2, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 1169
    :cond_0
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s730:Ljava/lang/String;

    invoke-static {p3, p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 1171
    :cond_1
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s731:Ljava/lang/String;

    invoke-static {p3, p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 1173
    :goto_0
    return-void
.end method

.method static synthetic lambda$showAudioDefaults$59(Landroid/content/Context;[Z[Landroid/widget/PopupWindow;)V
    .locals 3

    .line 1164
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundDefaultsBridge;->reset(Landroid/content/Context;)Z

    move-result v0

    .line 1165
    sget-object v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda14;

    invoke-direct {v2, p1, v0, p2, p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda14;-><init>([ZZ[Landroid/widget/PopupWindow;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1174
    return-void
.end method

.method static synthetic lambda$showAudioDefaults$60([ZLandroid/content/Context;[Landroid/widget/PopupWindow;)V
    .locals 2

    .line 1161
    const/4 v0, 0x0

    aget-boolean v1, p0, v0

    if-eqz v1, :cond_0

    return-void

    .line 1162
    :cond_0
    const/4 v1, 0x1

    aput-boolean v1, p0, v0

    .line 1163
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda60;

    invoke-direct {v1, p1, p0, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda60;-><init>(Landroid/content/Context;[Z[Landroid/widget/PopupWindow;)V

    const-string p0, "JMGO-Reset-Sound"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1174
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1175
    return-void
.end method

.method static synthetic lambda$showAudioDefaults$61([Landroid/widget/PopupWindow;)V
    .locals 1

    .line 1176
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method

.method static synthetic lambda$showDelete$52([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 972
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showManage(Landroid/content/Context;Landroid/view/View;)V

    .line 973
    return-void
.end method

.method static synthetic lambda$showDelete$53(Landroid/content/Context;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;[Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 2

    .line 975
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundProfilesRepository;->load(Landroid/content/Context;)Lcom/jmgo/setting/recovery/SoundProfileCatalog;

    move-result-object v0

    .line 976
    if-eqz v0, :cond_2

    iget-object v1, p1, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->remove(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SoundProfilesRepository;->commit(Landroid/content/Context;Lcom/jmgo/setting/recovery/SoundProfileCatalog;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 979
    :cond_0
    iget-object p1, p1, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->id:Ljava/lang/String;

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->selected(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->off(Landroid/content/Context;)Z

    .line 980
    :cond_1
    const/4 p1, 0x0

    aget-object p1, p2, p1

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    invoke-static {p0, p3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showPresets(Landroid/content/Context;Landroid/view/View;)V

    .line 981
    return-void

    .line 977
    :cond_2
    :goto_0
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s732:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$showEq$10([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 350
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 351
    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showPresets(Landroid/content/Context;Landroid/view/View;)V

    .line 352
    return-void
.end method

.method static synthetic lambda$showEq$11(Landroid/content/Context;[Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 2

    .line 358
    const/4 v0, 0x0

    filled-new-array {v0, v0, v0, v0, v0}, [I

    move-result-object v1

    .line 359
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->update(Landroid/content/Context;[I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 360
    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    invoke-static {p0, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showEq(Landroid/content/Context;Landroid/view/View;)V

    goto :goto_0

    .line 361
    :cond_0
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s733:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 362
    :goto_0
    return-void
.end method

.method static synthetic lambda$showEq$12([Landroid/widget/PopupWindow;)V
    .locals 1

    .line 363
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method

.method static synthetic lambda$showEq$7(Landroid/widget/TextView;I)V
    .locals 2

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->DETAILS:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s734:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showEq$8([IILandroid/content/Context;I)Z
    .locals 2

    .line 309
    aget v0, p0, p1

    .line 310
    aput p3, p0, p1

    .line 311
    invoke-static {p2, p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->update(Landroid/content/Context;[I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 312
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "EQ_VERTICAL_STEP band="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " gain="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_EQ_UI"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    const/4 p0, 0x1

    return p0

    .line 315
    :cond_0
    aput v0, p0, p1

    .line 316
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s735:Ljava/lang/String;

    invoke-static {p2, p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 317
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$showEq$9([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;[I)V
    .locals 1

    .line 346
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 347
    invoke-virtual {p3}, [I->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    const/4 p3, 0x0

    invoke-static {p1, p2, p3, p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showNameEditor(Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;[I)V

    .line 348
    return-void
.end method

.method static synthetic lambda$showManage$46([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)V
    .locals 1

    .line 939
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    invoke-static {p1, p2, p3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showProfileActions(Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)V

    .line 940
    return-void
.end method

.method static synthetic lambda$showManage$47([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 944
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showPresets(Landroid/content/Context;Landroid/view/View;)V

    .line 945
    return-void
.end method

.method static synthetic lambda$showNameEditor$54(Landroid/content/Context;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;Landroid/widget/EditText;[I[Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 4

    .line 1004
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundProfilesRepository;->load(Landroid/content/Context;)Lcom/jmgo/setting/recovery/SoundProfileCatalog;

    move-result-object v0

    .line 1005
    if-nez v0, :cond_0

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s736:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 1007
    :cond_0
    const-string v1, "JMGO_EQ_UI"

    if-nez p1, :cond_1

    .line 1008
    :try_start_0
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, p3}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->add(Ljava/lang/String;[I)Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    move-result-object v2

    goto :goto_0

    .line 1009
    :cond_1
    iget-object v2, p1, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->id:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3, p3}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->update(Ljava/lang/String;Ljava/lang/String;[I)Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    move-result-object v2

    .line 1010
    :goto_0
    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SoundProfilesRepository;->commit(Landroid/content/Context;Lcom/jmgo/setting/recovery/SoundProfileCatalog;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1011
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s737:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 1014
    :cond_2
    if-nez p1, :cond_3

    invoke-static {}, Lcom/jmgo/setting/recovery/SoundEqEngine;->active()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1015
    iget-object v0, v2, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->id:Ljava/lang/String;

    invoke-static {p0, p3, v0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->select(Landroid/content/Context;[ILjava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1017
    :cond_3
    const/4 p3, 0x0

    :try_start_1
    const-string v0, "input_method"

    .line 1018
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1019
    invoke-virtual {p2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    invoke-virtual {v0, p2, p3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 1020
    :catchall_0
    move-exception p2

    :goto_1
    nop

    .line 1021
    :try_start_2
    aget-object p2, p4, p3

    invoke-virtual {p2}, Landroid/widget/PopupWindow;->dismiss()V

    invoke-static {p0, p5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showPresets(Landroid/content/Context;Landroid/view/View;)V

    .line 1022
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "USER_PRESET_SAVED type="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    if-nez p1, :cond_4

    const-string p1, "create"

    goto :goto_2

    :cond_4
    const-string p1, "rename"

    :goto_2
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    .line 1025
    :catchall_1
    move-exception p1

    const-string p2, "SAVE_PROFILE_FAILED"

    invoke-static {v1, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s738:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_4

    .line 1023
    :catch_0
    move-exception p1

    .line 1024
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s739:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 1025
    :goto_3
    nop

    .line 1026
    :goto_4
    return-void
.end method

.method static synthetic lambda$showNameEditor$55([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 1028
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showPresets(Landroid/content/Context;Landroid/view/View;)V

    .line 1029
    return-void
.end method

.method static synthetic lambda$showNameEditor$56(Landroid/content/Context;Landroid/widget/EditText;)V
    .locals 1

    .line 1034
    :try_start_0
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    .line 1035
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1036
    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "JMGO_EQ_UI"

    const-string v0, "INPUT_METHOD_NOT_AVAILABLE"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1037
    :goto_0
    return-void
.end method

.method static synthetic lambda$showNativeDialogueLevels$13([ZZII[Landroid/widget/PopupWindow;Landroid/view/View;Landroid/content/Context;)V
    .locals 1

    .line 419
    const/4 v0, 0x0

    aput-boolean v0, p0, v0

    .line 420
    const-string p0, "JMGO_EQ_UI"

    if-eqz p1, :cond_1

    if-ne p2, p3, :cond_1

    .line 421
    aget-object p1, p4, v0

    if-eqz p1, :cond_0

    aget-object p1, p4, v0

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 423
    :cond_0
    :try_start_0
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string p4, "setValueString"

    const-class v0, Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    .line 424
    invoke-virtual {p1, p4, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    sget-object p4, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->LEVELS:[Ljava/lang/String;

    aget-object p4, p4, p3

    filled-new-array {p4}, [Ljava/lang/Object;

    move-result-object p4

    .line 425
    invoke-virtual {p1, p5, p4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 428
    goto :goto_0

    .line 426
    :catchall_0
    move-exception p1

    .line 427
    const-string p4, "AUDIODE_ROW_TEXT_UPDATE_FAILED"

    invoke-static {p0, p4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 429
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "AudioDE: "

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object p4, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->LEVELS:[Ljava/lang/String;

    aget-object p3, p4, p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object p3, Lcom/jmgo/setting/plus/Tr;->s740:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ")"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p6, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 431
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "NATIVE_AUDIODE_LEVEL_SELECTED value="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 433
    :cond_1
    sget-object p4, Lcom/jmgo/setting/plus/Tr;->s741:Ljava/lang/String;

    invoke-static {p6, p4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 434
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "NATIVE_AUDIODE_SELECTION_FAILED wanted="

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, " read="

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " result="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    :goto_1
    return-void
.end method

.method static synthetic lambda$showNativeDialogueLevels$14(Landroid/content/Context;I[Z[Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 10

    .line 416
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->apply(Landroid/content/Context;I)Z

    move-result v2

    .line 417
    invoke-static {}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->read()I

    move-result v3

    .line 418
    sget-object v8, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->MAIN:Landroid/os/Handler;

    new-instance v9, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;

    move-object v0, v9

    move-object v1, p2

    move v4, p1

    move-object v5, p3

    move-object v6, p4

    move-object v7, p0

    invoke-direct/range {v0 .. v7}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda13;-><init>([ZZII[Landroid/widget/PopupWindow;Landroid/view/View;Landroid/content/Context;)V

    invoke-virtual {v8, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 438
    return-void
.end method

.method static synthetic lambda$showNativeDialogueLevels$15([ZLandroid/content/Context;I[Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 8

    .line 413
    const/4 v0, 0x0

    aget-boolean v1, p0, v0

    if-eqz v1, :cond_0

    return-void

    .line 414
    :cond_0
    const/4 v1, 0x1

    aput-boolean v1, p0, v0

    .line 415
    new-instance v0, Ljava/lang/Thread;

    new-instance v7, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda63;

    move-object v1, v7

    move-object v2, p1

    move v3, p2

    move-object v4, p0

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda63;-><init>(Landroid/content/Context;I[Z[Landroid/widget/PopupWindow;Landroid/view/View;)V

    const-string p0, "JMGO-AudioDE-Control"

    invoke-direct {v0, v7, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 438
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 439
    return-void
.end method

.method static synthetic lambda$showNativeDialogueLevels$16([Landroid/widget/PopupWindow;)V
    .locals 1

    .line 442
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method

.method static synthetic lambda$showPresets$40(Landroid/content/Context;I[Landroid/widget/PopupWindow;)V
    .locals 1

    .line 892
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->factory(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 893
    const/4 p0, 0x0

    aget-object p0, p2, p0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "OEM_PRESET_SELECTED "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_EQ_UI"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 894
    :cond_0
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s742:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 895
    :goto_0
    return-void
.end method

.method static synthetic lambda$showPresets$41(Landroid/content/Context;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;[Landroid/widget/PopupWindow;)V
    .locals 2

    .line 905
    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->gains()[I

    move-result-object v0

    iget-object v1, p1, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->id:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->select(Landroid/content/Context;[ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 906
    const/4 p0, 0x0

    aget-object p0, p2, p0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "USER_PRESET_SELECTED "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, p1, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->id:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_EQ_UI"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 907
    :cond_0
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s743:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 908
    :goto_0
    return-void
.end method

.method static synthetic lambda$showPresets$42([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;Landroid/view/View;)Z
    .locals 0

    .line 910
    const/4 p4, 0x0

    aget-object p0, p0, p4

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 911
    invoke-static {p1, p2, p3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showProfileActions(Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)V

    .line 912
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$showPresets$43([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 918
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showManage(Landroid/content/Context;Landroid/view/View;)V

    .line 919
    return-void
.end method

.method static synthetic lambda$showPresets$44([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 923
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showEq(Landroid/content/Context;Landroid/view/View;)V

    .line 924
    return-void
.end method

.method static synthetic lambda$showPresets$45([Landroid/widget/PopupWindow;)V
    .locals 1

    .line 925
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method

.method static synthetic lambda$showProfileActions$48(Landroid/content/Context;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;[Landroid/widget/PopupWindow;)V
    .locals 1

    .line 953
    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->gains()[I

    move-result-object v0

    iget-object p1, p1, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->id:Ljava/lang/String;

    invoke-static {p0, v0, p1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->select(Landroid/content/Context;[ILjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    aget-object p0, p2, p0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    goto :goto_0

    .line 954
    :cond_0
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s744:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 955
    :goto_0
    return-void
.end method

.method static synthetic lambda$showProfileActions$49([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)V
    .locals 1

    .line 957
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    invoke-virtual {p3}, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->gains()[I

    move-result-object p0

    invoke-static {p1, p2, p3, p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showNameEditor(Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;[I)V

    .line 958
    return-void
.end method

.method static synthetic lambda$showProfileActions$50([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)V
    .locals 1

    .line 960
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    invoke-static {p1, p2, p3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showDelete(Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)V

    .line 961
    return-void
.end method

.method static synthetic lambda$showProfileActions$51([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 963
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showManage(Landroid/content/Context;Landroid/view/View;)V

    .line 964
    return-void
.end method

.method private static mixSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;I[II[Landroid/widget/PopupWindow;Ljava/lang/Runnable;)Landroid/widget/SeekBar;
    .locals 13

    .line 465
    move-object v6, p0

    move-object v7, p2

    move/from16 v0, p3

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 466
    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 467
    const/16 v1, 0x10

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 468
    const/high16 v1, 0x41100000    # 9.0f

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v8, v1, v9, v2, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 469
    invoke-static {p0, v9, v9}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 470
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xc

    const v3, -0x160d0c

    invoke-static {p0, v1, v2, v3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    .line 471
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x430e0000    # 142.0f

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x42200000    # 40.0f

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 472
    new-instance v11, Landroid/widget/SeekBar;

    invoke-direct {v11, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 473
    const/16 v1, 0x64

    invoke-virtual {v11, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 474
    invoke-virtual {v11, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 475
    const/4 v0, 0x5

    invoke-virtual {v11, v0}, Landroid/widget/SeekBar;->setKeyProgressIncrement(I)V

    .line 476
    const/4 v0, 0x1

    invoke-virtual {v11, v0}, Landroid/widget/SeekBar;->setFocusable(Z)V

    .line 477
    const v0, -0x9b3a4c

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 478
    const v0, -0x472226

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 479
    new-instance v12, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda30;

    move-object v0, v12

    move-object v1, v8

    move-object v2, p0

    move-object v3, v11

    move-object v4, v10

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda30;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;Landroid/widget/SeekBar;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v11, v12}, Landroid/widget/SeekBar;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 488
    new-instance v12, Lcom/jmgo/setting/recovery/SoundSettingsBridge$1;

    move-object v0, v12

    move-object/from16 v1, p4

    move/from16 v2, p5

    move-object v3, v10

    move-object v4, p2

    move-object/from16 v5, p7

    invoke-direct/range {v0 .. v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$1;-><init>([IILandroid/widget/TextView;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v11, v12}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 497
    new-instance v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda31;

    move-object/from16 v1, p7

    invoke-direct {v0, v11, v1, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda31;-><init>(Landroid/widget/SeekBar;Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Landroid/widget/SeekBar;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 513
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42180000    # 38.0f

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v9, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 514
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42300000    # 44.0f

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 515
    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 516
    move-object v1, p1

    invoke-virtual {p1, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 517
    return-object v11
.end method

.method private static moveBassBelowAiNight(Ljava/lang/Object;Landroid/widget/LinearLayout;)V
    .locals 9

    .line 1111
    const-string v0, "JMGO_EQ_UI"

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "reduceBass"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 1112
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1113
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1114
    instance-of v1, p0, Landroid/view/View;

    if-nez v1, :cond_0

    return-void

    .line 1115
    :cond_0
    check-cast p0, Landroid/view/View;

    .line 1116
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eq v1, p1, :cond_1

    .line 1117
    const-string p0, "REDUCE_BASS_PARENT_NOT_SOUND_GROUP"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1119
    :cond_1
    nop

    .line 1120
    const/4 v1, 0x0

    move v3, v1

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    const/4 v5, 0x0

    if-ge v3, v4, :cond_3

    .line 1121
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 1122
    const-string v6, "settings_plus_ai_night"

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_1

    .line 1120
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    move-object v4, v5

    .line 1124
    :goto_1
    if-nez v4, :cond_4

    const-string p0, "REDUCE_BASS_NIGHT_ROW_MISSING"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1125
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 1126
    nop

    .line 1127
    nop

    :goto_2
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-ge v1, v6, :cond_6

    .line 1128
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 1129
    const-string v7, "fine_volume_toggle"

    invoke-virtual {v6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_3

    .line 1127
    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_6
    move-object v6, v5

    .line 1131
    :goto_3
    if-eqz v6, :cond_7

    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne v1, p1, :cond_7

    .line 1132
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 1133
    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 1134
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v7

    add-int/2addr v7, v2

    invoke-virtual {p1, v6, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1136
    :cond_7
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 1137
    if-eqz v6, :cond_8

    move-object v4, v6

    :cond_8
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v1

    .line 1138
    if-gez v1, :cond_9

    invoke-virtual {p1, p0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 1139
    :cond_9
    add-int/2addr v1, v2

    invoke-virtual {p1, p0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1141
    :try_start_1
    const-string p1, "com.jmgo.setting.widget.ConfigItemKt"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string v1, "showPopString"

    const-class v2, Landroid/view/View;

    const-class v3, Ljava/lang/String;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    .line 1142
    invoke-virtual {p1, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s745:Ljava/lang/String;

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object p0

    .line 1143
    invoke-virtual {p1, v5, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    .line 1144
    :catchall_0
    move-exception p0

    :try_start_2
    const-string p1, "REDUCE_BASS_TOOLTIP_FAILED"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_4
    nop

    .line 1145
    const-string p0, "FINE_AND_BASS_MOVED_BELOW_AI_NIGHT"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1146
    goto :goto_5

    :catchall_1
    move-exception p0

    const-string p1, "REDUCE_BASS_MOVE_FAILED"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1147
    :goto_5
    return-void
.end method

.method private static notify(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 107
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 108
    return-void
.end method

.method public static openLiveAdvanced(Ljava/lang/String;)Z
    .locals 14

    .line 59
    const-string v0, "sound_shortcut"

    const-string v1, "JMGO_EQ_UI"

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    const/4 v4, 0x0

    if-eq v2, v3, :cond_0

    return v4

    .line 60
    :cond_0
    sget-object v2, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->activeAudio:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 61
    if-nez v2, :cond_1

    return v4

    .line 62
    :cond_1
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->isShown()Z

    move-result v3

    if-nez v3, :cond_2

    goto/16 :goto_5

    .line 67
    :cond_2
    nop

    .line 68
    move v3, v4

    :goto_0
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    const-string v6, "night"

    const-string v7, "fine"

    const-string v8, "dialogue"

    const-string v9, "separation"

    const-string v10, "presets"

    const-string v11, "eq"

    if-ge v3, v5, :cond_a

    .line 69
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 70
    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v12

    .line 71
    invoke-virtual {v11, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    const-string v13, "settings_plus_eq_row"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_8

    .line 72
    :cond_3
    invoke-virtual {v10, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_4

    const-string v13, "settings_plus_eq_presets"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_8

    .line 73
    :cond_4
    invoke-virtual {v9, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    const-string v13, "settings_plus_ai_separation"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_8

    .line 74
    :cond_5
    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6

    const-string v13, "settings_plus_ai_dialogue"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_8

    .line 75
    :cond_6
    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_7

    const-string v13, "settings_plus_ai_night"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_8

    .line 76
    :cond_7
    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_9

    const-string v13, "fine_volume_toggle"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_9

    .line 77
    :cond_8
    goto :goto_1

    .line 68
    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_a
    const/4 v5, 0x0

    .line 80
    :goto_1
    if-nez v5, :cond_b

    return v4

    .line 82
    :cond_b
    :try_start_0
    invoke-virtual {v5}, Landroid/view/View;->requestFocus()Z

    .line 83
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v12, 0x1

    sparse-switch v3, :sswitch_data_0

    :cond_c
    goto :goto_2

    :sswitch_0
    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    const/4 v3, 0x4

    goto :goto_3

    :sswitch_1
    invoke-virtual {p0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    const/4 v3, 0x5

    goto :goto_3

    :sswitch_2
    invoke-virtual {p0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    move v3, v4

    goto :goto_3

    :sswitch_3
    invoke-virtual {p0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    const/4 v3, 0x3

    goto :goto_3

    :sswitch_4
    invoke-virtual {p0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    move v3, v12

    goto :goto_3

    :sswitch_5
    invoke-virtual {p0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    const/4 v3, 0x2

    goto :goto_3

    :goto_2
    const/4 v3, -0x1

    :goto_3
    packed-switch v3, :pswitch_data_0

    .line 89
    return v4

    .line 88
    :pswitch_0
    goto :goto_4

    .line 87
    :pswitch_1
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showAiDialogue(Landroid/content/Context;Landroid/view/View;)V

    goto :goto_4

    .line 86
    :pswitch_2
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showAivsSeparation(Landroid/content/Context;Landroid/view/View;)V

    goto :goto_4

    .line 85
    :pswitch_3
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showPresets(Landroid/content/Context;Landroid/view/View;)V

    goto :goto_4

    .line 84
    :pswitch_4
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showEq(Landroid/content/Context;Landroid/view/View;)V

    .line 91
    :goto_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ADVANCED_LIVE_TARGET_OPENED "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v5, "opened_native"

    invoke-static {v3, v0, p0, v5}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    return v12

    .line 94
    :catchall_0
    move-exception v3

    .line 95
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "advanced_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "sound"

    invoke-static {v5, v7, v6, v3}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->failure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 96
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ADVANCED_LIVE_TARGET_FAILED "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 97
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "failed_"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 98
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 97
    invoke-static {v1, v0, p0, v2}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    return v4

    .line 62
    :cond_d
    :goto_5
    return v4

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7e2c9cba -> :sswitch_5
        -0x12f8868c -> :sswitch_4
        -0xdf02628 -> :sswitch_3
        0xcac -> :sswitch_2
        0x2ff5ba -> :sswitch_1
        0x63f6418 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private static openOEMEffects(Ljava/lang/Object;Landroid/content/Context;)V
    .locals 8

    .line 1042
    const-string v0, "JMGO_EQ_UI"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    sput-boolean v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->effectsNavigationPending:Z

    .line 1043
    const-string v3, "com.jmgo.setting.module.ModuleView"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 1044
    const-string v4, "com.jmgo.setting.module.audio.AudioModeCfg"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 1045
    const-class v5, Landroid/content/Context;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 1046
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "getSettingViewModel"

    new-array v7, v2, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v5, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1047
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "getMainLiveData"

    new-array v7, v2, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v5, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1048
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "setOperation"

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v7}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v5, v6, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 1049
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v4, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1050
    const-string p0, "OEM_JMGO_SOUND_OPEN via AudioModeCfg"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1055
    goto :goto_0

    .line 1051
    :catchall_0
    move-exception p0

    .line 1052
    sput-boolean v2, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->effectsNavigationPending:Z

    .line 1053
    const-string v1, "OEM_SOUND_NAV_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1054
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s746:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 1056
    :goto_0
    return-void
.end method

.method private static option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 3

    .line 271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p3, :cond_0

    const-string v1, "\u2713  "

    goto :goto_0

    :cond_0
    const-string v1, "   "

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    if-eqz p3, :cond_1

    const v0, -0x411536

    goto :goto_1

    :cond_1
    const v0, -0xe0d11

    :goto_1
    const/16 v1, 0xe

    invoke-static {p0, p2, v1, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    .line 272
    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x41500000    # 13.0f

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 273
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 274
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 275
    invoke-static {p0, v2, p3}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 276
    new-instance v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda38;

    invoke-direct {v0, p2, p0, p3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda38;-><init>(Landroid/widget/TextView;Landroid/content/Context;Z)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 280
    new-instance p3, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda39;

    invoke-direct {p3, p4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda39;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 281
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x42200000    # 40.0f

    invoke-static {p0, p4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result p4

    const/4 v0, -0x1

    invoke-direct {p3, v0, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 282
    const/high16 p4, 0x40400000    # 3.0f

    invoke-static {p0, p4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 283
    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 284
    return-object p2
.end method

.method private static panel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 110
    invoke-static {p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayPanel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 112
    :try_start_0
    const-string v1, "com.jmgo.setting.recovery.PanelTransparency"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "read"

    const-class v3, Landroid/content/Context;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    .line 113
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 114
    instance-of v1, p0, Ljava/lang/Number;

    if-eqz v1, :cond_0

    .line 115
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    const/16 v1, 0x64

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v2, 0x0

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 117
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    mul-int/lit16 p0, p0, 0xff

    add-int/lit8 p0, p0, 0x32

    div-int/2addr p0, v1

    const/16 v1, 0x5a

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 119
    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    .line 120
    return-object v0
.end method

.method private static popup(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;I)Landroid/widget/PopupWindow;
    .locals 1

    .line 173
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->popup(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;IZ)Landroid/widget/PopupWindow;

    move-result-object p0

    return-object p0
.end method

.method private static popup(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;IZ)Landroid/widget/PopupWindow;
    .locals 17

    .line 177
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p4

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 178
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 179
    const/4 v6, 0x2

    new-array v7, v6, [I

    .line 180
    invoke-virtual {v1, v7}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 184
    const/4 v8, 0x0

    aget v9, v7, v8

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v10

    add-int/2addr v9, v10

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v0, v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v11

    add-int/2addr v9, v11

    .line 185
    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {v0, v11}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v12

    const/4 v13, 0x1

    aget v14, v7, v13

    const/high16 v15, 0x40c00000    # 6.0f

    invoke-static {v0, v15}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v15

    add-int/2addr v14, v15

    invoke-static {v12, v14}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 186
    const/high16 v14, 0x43520000    # 210.0f

    invoke-static {v0, v14}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v15

    sub-int v15, v4, v15

    if-lt v9, v15, :cond_0

    invoke-static {v0, v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v9

    aget v15, v7, v8

    .line 187
    invoke-static {v0, v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v16

    add-int v15, v15, v16

    .line 186
    invoke-static {v9, v15}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 188
    :cond_0
    const/high16 v15, 0x43c50000    # 394.0f

    invoke-static {v0, v15}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v15

    const/high16 v10, 0x435c0000    # 220.0f

    invoke-static {v0, v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v10

    sub-int v16, v4, v9

    .line 189
    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v0, v6}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v6

    sub-int v6, v16, v6

    .line 188
    invoke-static {v10, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v15, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 190
    invoke-static {v0, v14}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v10

    sub-int v14, v5, v12

    invoke-static {v0, v11}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v11

    sub-int/2addr v14, v11

    invoke-static {v10, v14}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 191
    nop

    .line 192
    const/high16 v11, 0x40000000    # 2.0f

    invoke-static {v6, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v11

    .line 193
    invoke-static {v8, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v14

    .line 191
    invoke-virtual {v2, v11, v14}, Landroid/widget/LinearLayout;->measure(II)V

    .line 194
    invoke-virtual/range {p2 .. p2}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v11

    .line 195
    invoke-static {v11, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 196
    new-instance v11, Lcom/jmgo/setting/recovery/SoundSettingsBridge$SoundDetailScroller;

    invoke-direct {v11, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$SoundDetailScroller;-><init>(Landroid/content/Context;)V

    .line 197
    invoke-virtual {v11, v13}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$SoundDetailScroller;->setFillViewport(Z)V

    .line 198
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->panel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-virtual {v11, v14}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$SoundDetailScroller;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 199
    invoke-virtual {v11, v13}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$SoundDetailScroller;->setClipToOutline(Z)V

    .line 202
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 203
    invoke-virtual {v11, v13}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$SoundDetailScroller;->setVerticalScrollBarEnabled(Z)V

    .line 204
    const/4 v14, 0x2

    invoke-virtual {v11, v14}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$SoundDetailScroller;->setOverScrollMode(I)V

    .line 205
    new-instance v14, Landroid/view/ViewGroup$LayoutParams;

    const/4 v15, -0x1

    const/4 v8, -0x2

    invoke-direct {v14, v15, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v2, v14}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$SoundDetailScroller;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    new-instance v8, Landroid/widget/PopupWindow;

    invoke-direct {v8, v11, v6, v10, v13}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 208
    iput-object v8, v11, Lcom/jmgo/setting/recovery/SoundSettingsBridge$SoundDetailScroller;->owner:Landroid/widget/PopupWindow;

    .line 209
    invoke-virtual {v8, v13}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 210
    new-instance v11, Landroid/graphics/drawable/ColorDrawable;

    const/4 v14, 0x0

    invoke-direct {v11, v14}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v8, v11}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 211
    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v0, v11}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v8, v11}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 212
    if-eqz v3, :cond_1

    .line 213
    invoke-virtual {v8, v13}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    .line 214
    const/16 v11, 0x10

    invoke-virtual {v8, v11}, Landroid/widget/PopupWindow;->setSoftInputMode(I)V

    goto :goto_0

    .line 216
    :cond_1
    const/4 v11, 0x2

    invoke-virtual {v8, v11}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    .line 218
    :goto_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v11

    .line 219
    if-eqz v11, :cond_2

    goto :goto_1

    .line 220
    :cond_2
    sget-object v11, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->lastSoundInvokedRow:Landroid/view/View;

    if-eqz v11, :cond_3

    sget-object v11, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->lastSoundInvokedRow:Landroid/view/View;

    .line 221
    invoke-virtual {v11}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v11

    if-eqz v11, :cond_3

    sget-object v11, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->lastSoundInvokedRow:Landroid/view/View;

    goto :goto_1

    :cond_3
    const/4 v11, 0x0

    .line 226
    :goto_1
    new-instance v13, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda33;

    invoke-direct {v13, v11, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda33;-><init>(Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v8, v13}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 238
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/NativeSoundHint;->hide(Landroid/content/Context;)V

    .line 239
    const/4 v11, 0x0

    invoke-virtual {v8, v1, v11, v9, v12}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 242
    new-instance v11, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda34;

    invoke-direct {v11, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda34;-><init>(Landroid/content/Context;)V

    const-wide/16 v13, 0x46

    invoke-virtual {v2, v11, v13, v14}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 243
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SOUND_POPUP_RIGHT_RESTORED x="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " y="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " width="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " height="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " parentRight="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x0

    aget v2, v7, v2

    .line 245
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v1

    add-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " screen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " keyboard="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 243
    const-string v1, "JMGO_EQ_UI"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    return-object v8
.end method

.method private static redrawDialogueChoices(Landroid/content/Context;[Landroid/widget/TextView;[Ljava/lang/String;I)V
    .locals 6

    .line 521
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_5

    .line 522
    aget-object v2, p1, v1

    .line 523
    if-nez v2, :cond_0

    goto :goto_4

    .line 524
    :cond_0
    if-ne v1, p3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    move v3, v0

    .line 525
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v3, :cond_2

    const-string v5, "\u2713  "

    goto :goto_2

    :cond_2
    const-string v5, "   "

    :goto_2
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v5, p2, v1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 526
    invoke-virtual {v2}, Landroid/widget/TextView;->hasFocus()Z

    move-result v4

    if-eqz v4, :cond_3

    const/4 v4, -0x1

    goto :goto_3

    .line 527
    :cond_3
    if-eqz v3, :cond_4

    const v4, -0x411536

    goto :goto_3

    :cond_4
    const v4, -0xe0d11

    .line 526
    :goto_3
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 528
    nop

    .line 529
    invoke-virtual {v2}, Landroid/widget/TextView;->hasFocus()Z

    move-result v4

    .line 528
    invoke-static {p0, v4, v3}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 521
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 531
    :cond_5
    return-void
.end method

.method private static root(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 5

    .line 132
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 133
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 134
    const/high16 v1, 0x41880000    # 17.0f

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x41a80000    # 21.0f

    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 135
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->panel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 136
    const/16 v1, 0x11

    const v2, -0xc0b0e

    invoke-static {p0, p1, v1, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 137
    const-string v1, "sans-serif-medium"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 138
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x41f80000    # 31.0f

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 140
    const/16 p1, 0xb

    const v1, -0x473d3a

    invoke-static {p0, p2, p1, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 141
    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 142
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p2, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 143
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 144
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    :cond_0
    return-object v0
.end method

.method private static saveButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 1

    .line 287
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, p3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method public static showAiDialogue(Landroid/content/Context;Landroid/view/View;)V
    .locals 34

    .line 602
    move-object/from16 v15, p0

    const-string v0, "saved"

    const-string v14, "JMGO_EQ_UI"

    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->available(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 603
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s747:Ljava/lang/String;

    invoke-static {v15, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 604
    return-void

    .line 607
    :cond_0
    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->selection(Landroid/content/Context;)[I

    move-result-object v1

    .line 608
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->isEnabled(Landroid/content/Context;)Z

    move-result v2

    .line 609
    const/16 v3, 0x14

    const/16 v4, 0x50

    const/16 v5, 0x32

    const/16 v6, 0x64

    const/4 v13, 0x1

    const/4 v12, 0x0

    if-nez v2, :cond_2

    aget v7, v1, v12

    if-ltz v7, :cond_2

    aget v7, v1, v12

    if-ne v7, v6, :cond_1

    aget v7, v1, v13

    if-eq v7, v4, :cond_2

    aget v7, v1, v13

    if-eq v7, v5, :cond_2

    aget v7, v1, v13

    if-eq v7, v3, :cond_2

    :cond_1
    move v7, v13

    goto :goto_0

    :cond_2
    move v7, v12

    .line 612
    :goto_0
    const-string v8, "jmgo_ai_dialogue_manual_3785"

    invoke-virtual {v15, v8, v12}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v11

    .line 614
    invoke-interface {v11, v0, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 615
    const-string v9, "accomp"

    const-string v10, "voice"

    if-eqz v7, :cond_3

    if-nez v8, :cond_3

    .line 616
    :try_start_1
    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8, v0, v13}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    aget v8, v1, v12

    .line 617
    invoke-interface {v0, v10, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    aget v8, v1, v13

    invoke-interface {v0, v9, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v8

    .line 619
    :cond_3
    nop

    .line 620
    if-eqz v7, :cond_4

    aget v0, v1, v12

    goto :goto_1

    :cond_4
    move v0, v6

    :goto_1
    invoke-interface {v11, v10, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 621
    if-eqz v7, :cond_5

    aget v10, v1, v13

    goto :goto_2

    :cond_5
    move v10, v5

    :goto_2
    invoke-interface {v11, v9, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    filled-new-array {v0, v9}, [I

    move-result-object v0

    .line 622
    new-array v10, v13, [Z

    aput-boolean v8, v10, v12

    .line 623
    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v16, v8

    check-cast v16, [I

    .line 624
    if-eqz v7, :cond_6

    const/4 v1, 0x4

    goto :goto_3

    .line 625
    :cond_6
    if-nez v2, :cond_7

    aget v7, v1, v12

    if-ne v7, v6, :cond_7

    aget v7, v1, v13

    if-ne v7, v4, :cond_7

    move v1, v13

    goto :goto_3

    .line 626
    :cond_7
    if-nez v2, :cond_8

    aget v7, v1, v12

    if-ne v7, v6, :cond_8

    aget v7, v1, v13

    if-ne v7, v5, :cond_8

    const/4 v1, 0x2

    goto :goto_3

    .line 627
    :cond_8
    if-nez v2, :cond_9

    aget v2, v1, v12

    if-ne v2, v6, :cond_9

    aget v1, v1, v13

    if-ne v1, v3, :cond_9

    const/4 v1, 0x3

    goto :goto_3

    :cond_9
    move v1, v12

    :goto_3
    filled-new-array {v1}, [I

    move-result-object v17

    .line 628
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s268:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s312:Ljava/lang/String;

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s310:Ljava/lang/String;

    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s311:Ljava/lang/String;

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s748:Ljava/lang/String;

    filled-new-array {v1, v2, v7, v8, v9}, [Ljava/lang/String;

    move-result-object v19

    .line 632
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s716:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s749:Ljava/lang/String;

    invoke-static {v15, v1, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->root(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 634
    new-array v8, v13, [Landroid/widget/PopupWindow;

    const/4 v1, 0x0

    aput-object v1, v8, v12

    .line 635
    new-array v7, v13, [Z

    aput-boolean v12, v7, v12

    .line 636
    const/4 v2, 0x5

    new-array v2, v2, [Landroid/widget/TextView;

    .line 637
    const/4 v13, -0x1

    filled-new-array {v13, v13}, [I

    move-result-object v12

    filled-new-array {v6, v4}, [I

    move-result-object v4

    filled-new-array {v6, v5}, [I

    move-result-object v5

    filled-new-array {v6, v3}, [I

    move-result-object v3

    filled-new-array {v12, v4, v5, v3}, [[I

    move-result-object v12

    .line 638
    filled-new-array {v1}, [Ljava/lang/Runnable;

    move-result-object v22

    .line 639
    const/4 v1, 0x0

    filled-new-array {v1}, [I

    move-result-object v23

    .line 640
    const/4 v6, 0x0

    :goto_4
    const/4 v5, 0x4

    if-ge v6, v5, :cond_a

    .line 641
    nop

    .line 642
    aget-object v18, v19, v6

    new-instance v24, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda65;

    move-object/from16 v1, v24

    move-object/from16 v25, v2

    move-object v2, v7

    move-object/from16 v3, v23

    move-object/from16 v4, v22

    move/from16 v26, v5

    move-object/from16 v5, p0

    move/from16 v27, v6

    move-object v6, v12

    move-object/from16 v28, v7

    move/from16 v7, v27

    move-object/from16 v29, v8

    move-object/from16 v8, v17

    move-object/from16 v26, v9

    move-object/from16 v9, v25

    move-object/from16 v30, v10

    move-object/from16 v10, v19

    invoke-direct/range {v1 .. v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda65;-><init>([Z[I[Ljava/lang/Runnable;Landroid/content/Context;[[II[I[Landroid/widget/TextView;[Ljava/lang/String;)V

    move-object/from16 v1, p0

    move-object/from16 v2, v26

    move-object/from16 v3, v18

    move/from16 v4, v27

    move-object/from16 v5, v25

    move-object/from16 v6, v19

    move-object/from16 v7, v17

    move-object/from16 v8, v28

    move-object/from16 v9, v29

    move-object/from16 v10, v24

    invoke-static/range {v1 .. v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dialogueChoice(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;I[Landroid/widget/TextView;[Ljava/lang/String;[I[Z[Landroid/widget/PopupWindow;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 640
    add-int/lit8 v6, v27, 0x1

    move-object/from16 v2, v25

    move-object/from16 v9, v26

    move-object/from16 v7, v28

    move-object/from16 v8, v29

    move-object/from16 v10, v30

    goto :goto_4

    .line 663
    :cond_a
    move-object/from16 v25, v2

    move-object/from16 v28, v7

    move-object/from16 v29, v8

    move-object/from16 v26, v9

    move-object/from16 v30, v10

    sget-object v12, Lcom/jmgo/setting/plus/Tr;->s750:Ljava/lang/String;

    new-instance v18, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda66;

    move-object/from16 v1, v18

    move-object/from16 v2, v28

    move-object/from16 v3, v30

    move-object/from16 v4, v23

    move-object/from16 v5, v22

    move-object v6, v0

    move-object/from16 v7, p0

    move-object/from16 v8, v17

    move-object/from16 v9, v25

    move-object/from16 v10, v19

    invoke-direct/range {v1 .. v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda66;-><init>([Z[Z[I[Ljava/lang/Runnable;[ILandroid/content/Context;[I[Landroid/widget/TextView;[Ljava/lang/String;)V

    const/4 v4, 0x4

    move-object/from16 v1, p0

    move-object/from16 v2, v26

    move-object v3, v12

    move-object/from16 v5, v25

    move-object/from16 v6, v19

    move-object/from16 v7, v17

    move-object/from16 v8, v28

    move-object/from16 v9, v29

    move-object/from16 v10, v18

    invoke-static/range {v1 .. v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dialogueChoice(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;I[Landroid/widget/TextView;[Ljava/lang/String;[I[Z[Landroid/widget/PopupWindow;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v12

    .line 685
    const/4 v1, 0x0

    aget-boolean v2, v30, v1

    if-eqz v2, :cond_b

    const/4 v9, 0x0

    goto :goto_5

    :cond_b
    const/4 v9, 0x4

    :goto_5
    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 686
    const/4 v1, 0x0

    aget-boolean v2, v30, v1

    invoke-virtual {v12, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 688
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 689
    const/4 v9, 0x1

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 690
    const/high16 v1, 0x40e00000    # 7.0f

    invoke-static {v15, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v15, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v15, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v15, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v10, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 691
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 693
    const v3, -0x2ae2d9d7

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 694
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v15, v3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 695
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v15, v3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v3

    const v4, 0x67536f72

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 696
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 697
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 698
    invoke-static {v15, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 699
    const/high16 v1, 0x41880000    # 17.0f

    invoke-static {v15, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 700
    move-object/from16 v8, v26

    invoke-virtual {v8, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 701
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s751:Ljava/lang/String;

    const/16 v2, 0xc

    const v3, -0x473230

    invoke-static {v15, v1, v2, v3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 702
    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {v15, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v7, 0x0

    invoke-virtual {v1, v2, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 703
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 704
    const/high16 v6, 0x41b00000    # 22.0f

    invoke-static {v15, v6}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 703
    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 708
    new-instance v18, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda67;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    move-object/from16 v1, v18

    move-object v2, v12

    move-object/from16 v3, v17

    move-object/from16 v4, p0

    move-object/from16 v5, v25

    move-object/from16 v6, v19

    move/from16 v20, v7

    move-object/from16 v7, v22

    move-object/from16 v31, v8

    move-object/from16 v8, v23

    move/from16 v21, v9

    move-object/from16 v9, v29

    move-object/from16 v24, v10

    move-object/from16 v10, v28

    move-object/from16 v26, v11

    move-object/from16 v11, v16

    move/from16 v15, v20

    move-object/from16 v20, v12

    move-object/from16 v12, v26

    move-object v13, v0

    move-object/from16 v32, v14

    move-object/from16 v14, v30

    :try_start_2
    invoke-direct/range {v1 .. v14}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda67;-><init>(Landroid/widget/TextView;[ILandroid/content/Context;[Landroid/widget/TextView;[Ljava/lang/String;[Ljava/lang/Runnable;[I[Landroid/widget/PopupWindow;[Z[ILandroid/content/SharedPreferences;[I[Z)V

    .line 754
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s752:Ljava/lang/String;

    aget v4, v16, v15

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, v24

    move-object/from16 v5, v16

    move-object/from16 v7, v29

    move-object/from16 v8, v18

    invoke-static/range {v1 .. v8}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->mixSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;I[II[Landroid/widget/PopupWindow;Ljava/lang/Runnable;)Landroid/widget/SeekBar;

    .line 756
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s753:Ljava/lang/String;

    aget v4, v16, v21

    const/4 v6, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, v24

    move-object/from16 v5, v16

    move-object/from16 v7, v29

    move-object/from16 v8, v18

    invoke-static/range {v1 .. v8}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->mixSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;I[II[Landroid/widget/PopupWindow;Ljava/lang/Runnable;)Landroid/widget/SeekBar;

    .line 758
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s754:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/16 v2, 0xa

    const v3, -0x6b5150

    move-object/from16 v14, p0

    :try_start_3
    invoke-static {v14, v1, v2, v3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 761
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 762
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 763
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {v14, v3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v13, -0x1

    invoke-direct {v2, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 762
    move-object/from16 v3, v24

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 765
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 766
    invoke-virtual {v12, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 767
    sget-object v11, Lcom/jmgo/setting/plus/Tr;->s755:Ljava/lang/String;

    new-instance v10, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda68;

    move-object v1, v10

    move-object/from16 v2, v28

    move-object/from16 v3, v23

    move-object/from16 v4, v22

    move-object/from16 v5, v16

    move-object/from16 v6, p0

    move-object/from16 v7, v26

    move-object v8, v0

    move-object/from16 v9, v30

    move-object v0, v10

    move-object/from16 v10, v20

    move-object v15, v11

    move-object/from16 v11, v17

    move-object/from16 v33, v12

    move-object/from16 v12, v25

    move-object/from16 v13, v19

    invoke-direct/range {v1 .. v13}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda68;-><init>([Z[I[Ljava/lang/Runnable;[ILandroid/content/Context;Landroid/content/SharedPreferences;[I[ZLandroid/widget/TextView;[I[Landroid/widget/TextView;[Ljava/lang/String;)V

    move-object/from16 v1, v33

    invoke-static {v14, v1, v15, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dockAction(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    .line 797
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s141:Ljava/lang/String;

    new-instance v3, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda69;

    move-object/from16 v4, v29

    invoke-direct {v3, v4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda69;-><init>([Landroid/widget/PopupWindow;)V

    invoke-static {v14, v1, v2, v3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dockAction(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 799
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x424c0000    # 51.0f

    invoke-static {v14, v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v5, v31

    invoke-virtual {v5, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 800
    invoke-static {v0, v4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dialogueLeftToParent(Landroid/view/View;[Landroid/widget/PopupWindow;)V

    .line 801
    invoke-static {v2, v4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dialogueLeftToParent(Landroid/view/View;[Landroid/widget/PopupWindow;)V

    .line 802
    const/16 v0, 0x18a

    move-object/from16 v1, p1

    invoke-static {v14, v1, v5, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->popup(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;I)Landroid/widget/PopupWindow;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, v4, v1

    .line 803
    nop

    .line 804
    aget v0, v17, v1

    const/4 v2, 0x4

    if-ne v0, v2, :cond_c

    aget-boolean v0, v30, v1

    if-nez v0, :cond_c

    const/4 v12, 0x0

    goto :goto_6

    :cond_c
    const/4 v0, 0x0

    aget v12, v17, v0

    :goto_6
    aget-object v0, v25, v12

    .line 805
    if-eqz v0, :cond_d

    .line 806
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 807
    new-instance v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda70;

    invoke-direct {v1, v4, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda70;-><init>([Landroid/widget/PopupWindow;Landroid/view/View;)V

    const-wide/16 v2, 0x4b

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 812
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AI_DIALOGUE_OPEN_FOCUS_SELECTED "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    aget v2, v17, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " manualAvailable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    aget-boolean v1, v30, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object/from16 v1, v32

    :try_start_4
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 817
    goto :goto_9

    .line 814
    :catchall_0
    move-exception v0

    goto :goto_8

    :catchall_1
    move-exception v0

    goto :goto_7

    :catchall_2
    move-exception v0

    move-object/from16 v14, p0

    :goto_7
    move-object/from16 v1, v32

    goto :goto_8

    :catchall_3
    move-exception v0

    move-object v1, v14

    move-object v14, v15

    .line 815
    :goto_8
    const-string v2, "AI_DIALOGUE_UI_FAILED"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 816
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s756:Ljava/lang/String;

    invoke-static {v14, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 818
    :goto_9
    return-void
.end method

.method public static showAivsSeparation(Landroid/content/Context;Landroid/view/View;)V
    .locals 16

    .line 576
    move-object/from16 v9, p0

    const-string v10, "JMGO_EQ_UI"

    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/AivsVoiceBridge;->available(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 577
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s757:Ljava/lang/String;

    invoke-static {v9, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 578
    return-void

    .line 581
    :cond_0
    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->selection(Landroid/content/Context;)[I

    move-result-object v0

    .line 582
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s714:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s758:Ljava/lang/String;

    invoke-static {v9, v1, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->root(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v11

    .line 584
    const/4 v12, 0x1

    new-array v13, v12, [Landroid/widget/PopupWindow;

    const/4 v1, 0x0

    const/4 v14, 0x0

    aput-object v1, v13, v14

    .line 585
    new-array v15, v12, [Z

    aput-boolean v14, v15, v14

    .line 586
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s759:Ljava/lang/String;

    aget v1, v0, v14

    if-gez v1, :cond_1

    .line 587
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/AivsNightBridge;->isEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    move v4, v12

    goto :goto_0

    :cond_1
    move v4, v14

    .line 586
    :goto_0
    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object/from16 v1, p0

    move-object v2, v11

    move-object v7, v15

    move-object v8, v13

    invoke-static/range {v1 .. v8}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->aiOption(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZII[Z[Landroid/widget/PopupWindow;)V

    .line 589
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s760:Ljava/lang/String;

    aget v1, v0, v14

    const/16 v8, 0x64

    if-ne v1, v8, :cond_2

    aget v1, v0, v12

    if-nez v1, :cond_2

    move v4, v12

    goto :goto_1

    :cond_2
    move v4, v14

    :goto_1
    const/16 v5, 0x64

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object v2, v11

    move-object v7, v15

    move-object v8, v13

    invoke-static/range {v1 .. v8}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->aiOption(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZII[Z[Landroid/widget/PopupWindow;)V

    .line 591
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s761:Ljava/lang/String;

    aget v1, v0, v14

    if-nez v1, :cond_3

    aget v0, v0, v12

    const/16 v1, 0x64

    if-ne v0, v1, :cond_3

    move v4, v12

    goto :goto_2

    :cond_3
    move v4, v14

    :goto_2
    const/4 v5, 0x0

    const/16 v6, 0x64

    move-object/from16 v1, p0

    move-object v2, v11

    move-object v7, v15

    move-object v8, v13

    invoke-static/range {v1 .. v8}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->aiOption(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZII[Z[Landroid/widget/PopupWindow;)V

    .line 593
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s141:Ljava/lang/String;

    new-instance v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda25;

    invoke-direct {v1, v13}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda25;-><init>([Landroid/widget/PopupWindow;)V

    invoke-static {v9, v11, v0, v14, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 594
    const/16 v0, 0x18a

    move-object/from16 v1, p1

    invoke-static {v9, v1, v11, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->popup(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;I)Landroid/widget/PopupWindow;

    move-result-object v0

    aput-object v0, v13, v14

    .line 595
    const-string v0, "AI_SEPARATION_OPEN"

    invoke-static {v10, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 599
    goto :goto_3

    .line 596
    :catchall_0
    move-exception v0

    .line 597
    const-string v1, "AI_SEPARATION_UI_FAILED"

    invoke-static {v10, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 598
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s762:Ljava/lang/String;

    invoke-static {v9, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 600
    :goto_3
    return-void
.end method

.method private static showAudioDefaults(Landroid/content/Context;Landroid/view/View;)V
    .locals 7

    .line 1153
    const-string v0, "JMGO_EQ_UI"

    :try_start_0
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s718:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s763:Ljava/lang/String;

    invoke-static {p0, v1, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->root(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1158
    const/4 v2, 0x1

    new-array v3, v2, [Landroid/widget/PopupWindow;

    const/4 v4, 0x0

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 1159
    new-array v2, v2, [Z

    aput-boolean v5, v2, v5

    .line 1160
    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s764:Ljava/lang/String;

    new-instance v6, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda16;

    invoke-direct {v6, v2, p0, v3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda16;-><init>([ZLandroid/content/Context;[Landroid/widget/PopupWindow;)V

    invoke-static {p0, v1, v4, v5, v6}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 1176
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s72:Ljava/lang/String;

    new-instance v4, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda17;

    invoke-direct {v4, v3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda17;-><init>([Landroid/widget/PopupWindow;)V

    invoke-static {p0, v1, v2, v5, v4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 1177
    const/16 v2, 0x18a

    invoke-static {p0, p1, v1, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->popup(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;I)Landroid/widget/PopupWindow;

    move-result-object p1

    aput-object p1, v3, v5

    .line 1178
    const-string p1, "SOUND_DEFAULTS_CONFIRM_OPEN"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1182
    goto :goto_0

    .line 1179
    :catchall_0
    move-exception p1

    .line 1180
    const-string v1, "SOUND_DEFAULTS_UI_FAILED"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1181
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s765:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 1183
    :goto_0
    return-void
.end method

.method private static showDelete(Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)V
    .locals 5

    .line 969
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s766:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p2, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00bb?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s767:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->root(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 970
    const/4 v1, 0x1

    new-array v1, v1, [Landroid/widget/PopupWindow;

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 971
    new-instance v2, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda58;

    invoke-direct {v2, v1, p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda58;-><init>([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;)V

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s72:Ljava/lang/String;

    invoke-static {p0, v0, v4, v3, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 974
    new-instance v4, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda59;

    invoke-direct {v4, p0, p2, v1, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda59;-><init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;[Landroid/widget/PopupWindow;Landroid/view/View;)V

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s768:Ljava/lang/String;

    invoke-static {p0, v0, p2, v3, v4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 982
    const/16 p2, 0x1fe

    invoke-static {p0, p1, v0, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->popup(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;I)Landroid/widget/PopupWindow;

    move-result-object p0

    aput-object p0, v1, v3

    .line 983
    invoke-virtual {v2}, Landroid/widget/TextView;->requestFocus()Z

    .line 984
    return-void
.end method

.method private static showEq(Landroid/content/Context;Landroid/view/View;)V
    .locals 18

    .line 292
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "show_editor"

    const-string v3, "sound_eq"

    const-string v4, "JMGO_EQ_UI"

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->savedBands(Landroid/content/Context;)[I

    move-result-object v5

    .line 293
    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s581:Ljava/lang/String;

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s769:Ljava/lang/String;

    invoke-static {v1, v6, v7}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->root(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 295
    const/4 v7, 0x1

    new-array v8, v7, [Landroid/widget/PopupWindow;

    const/4 v9, 0x0

    const/4 v10, 0x0

    aput-object v9, v8, v10

    .line 296
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 297
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 298
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 299
    const/16 v11, 0x31

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 300
    const/4 v11, 0x5

    new-array v12, v11, [Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    .line 301
    move v13, v10

    :goto_0
    if-ge v13, v11, :cond_0

    .line 302
    nop

    .line 303
    new-instance v14, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;

    sget-object v15, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->TITLE:[Ljava/lang/String;

    aget-object v15, v15, v13

    sget-object v16, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->HZ:[Ljava/lang/String;

    aget-object v11, v16, v13

    aget v10, v5, v13

    invoke-direct {v14, v1, v15, v11, v10}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 305
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v10

    invoke-virtual {v14, v10}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setId(I)V

    .line 306
    new-instance v10, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda41;

    invoke-direct {v10, v7, v13}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda41;-><init>(Landroid/widget/TextView;I)V

    invoke-virtual {v14, v10}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setFocusHelp(Ljava/lang/Runnable;)V

    .line 308
    new-instance v10, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda42;

    invoke-direct {v10, v5, v13, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda42;-><init>([IILandroid/content/Context;)V

    invoke-virtual {v14, v10}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setListener(Lcom/jmgo/setting/recovery/SoundEqVerticalBand$ChangeListener;)V

    .line 319
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    .line 320
    const/high16 v11, 0x434c0000    # 204.0f

    invoke-static {v1, v11}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v15, 0x3f800000    # 1.0f

    move-object/from16 v17, v7

    const/4 v7, 0x0

    invoke-direct {v10, v7, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 321
    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v1, v7}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 322
    invoke-static {v1, v7}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 323
    invoke-virtual {v9, v14, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    aput-object v14, v12, v13

    .line 301
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v7, v17

    const/4 v10, 0x0

    const/4 v11, 0x5

    goto :goto_0

    .line 326
    :cond_0
    const/4 v7, 0x0

    :goto_1
    const/4 v10, 0x5

    if-ge v7, v10, :cond_1

    .line 327
    aget-object v10, v12, v7

    add-int/lit8 v11, v7, -0x1

    const/4 v13, 0x0

    invoke-static {v11, v13}, Ljava/lang/Math;->max(II)I

    move-result v11

    aget-object v11, v12, v11

    invoke-virtual {v11}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->getId()I

    move-result v11

    invoke-virtual {v10, v11}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setNextFocusLeftId(I)V

    .line 328
    aget-object v10, v12, v7

    add-int/lit8 v7, v7, 0x1

    const/4 v11, 0x4

    invoke-static {v7, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    aget-object v11, v12, v11

    invoke-virtual {v11}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->getId()I

    move-result v11

    invoke-virtual {v10, v11}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setNextFocusRightId(I)V

    .line 326
    goto :goto_1

    .line 330
    :cond_1
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 331
    const/high16 v10, 0x434e0000    # 206.0f

    invoke-static {v1, v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v10

    const/4 v11, -0x1

    invoke-direct {v7, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 332
    const/high16 v10, 0x40400000    # 3.0f

    invoke-static {v1, v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 333
    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {v1, v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 334
    invoke-virtual {v6, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 336
    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s770:Ljava/lang/String;

    const/16 v9, 0xb

    const v10, -0x483a39

    invoke-static {v1, v7, v9, v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    .line 339
    const/16 v9, 0x11

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 340
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x41c80000    # 25.0f

    invoke-static {v1, v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-direct {v9, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 341
    invoke-virtual {v6, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 343
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 344
    const/4 v9, 0x0

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 345
    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s771:Ljava/lang/String;

    new-instance v10, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda43;

    invoke-direct {v10, v8, v1, v0, v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda43;-><init>([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;[I)V

    invoke-static {v1, v7, v9, v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dockAction(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    .line 349
    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s591:Ljava/lang/String;

    new-instance v10, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda44;

    invoke-direct {v10, v8, v1, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda44;-><init>([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;)V

    invoke-static {v1, v7, v9, v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dockAction(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v9

    .line 353
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x424c0000    # 51.0f

    invoke-static {v1, v13}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-direct {v10, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 355
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 356
    const/4 v10, 0x0

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 357
    sget-object v10, Lcom/jmgo/setting/plus/Tr;->s772:Ljava/lang/String;

    new-instance v14, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda45;

    invoke-direct {v14, v1, v8, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda45;-><init>(Landroid/content/Context;[Landroid/widget/PopupWindow;Landroid/view/View;)V

    invoke-static {v1, v7, v10, v14}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dockAction(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v10

    .line 363
    sget-object v14, Lcom/jmgo/setting/plus/Tr;->s773:Ljava/lang/String;

    new-instance v15, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda46;

    invoke-direct {v15, v8}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda46;-><init>([Landroid/widget/PopupWindow;)V

    invoke-static {v1, v7, v14, v15}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dockAction(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v14

    .line 364
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1, v13}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-direct {v15, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 366
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setId(I)V

    .line 367
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v7

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setId(I)V

    .line 368
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v7

    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setId(I)V

    .line 369
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v7

    invoke-virtual {v14, v7}, Landroid/widget/TextView;->setId(I)V

    .line 370
    invoke-virtual {v9}, Landroid/widget/TextView;->getId()I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setNextFocusRightId(I)V

    .line 371
    invoke-virtual {v5}, Landroid/widget/TextView;->getId()I

    move-result v7

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setNextFocusLeftId(I)V

    .line 372
    invoke-virtual {v14}, Landroid/widget/TextView;->getId()I

    move-result v7

    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setNextFocusRightId(I)V

    .line 373
    invoke-virtual {v10}, Landroid/widget/TextView;->getId()I

    move-result v7

    invoke-virtual {v14, v7}, Landroid/widget/TextView;->setNextFocusLeftId(I)V

    .line 374
    const/4 v7, 0x2

    aget-object v10, v12, v7

    invoke-virtual {v10}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->getId()I

    move-result v10

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setNextFocusUpId(I)V

    .line 375
    const/4 v10, 0x3

    aget-object v10, v12, v10

    invoke-virtual {v10}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->getId()I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setNextFocusUpId(I)V

    .line 376
    const/4 v9, 0x0

    :goto_2
    const/4 v10, 0x5

    if-ge v9, v10, :cond_2

    aget-object v11, v12, v9

    invoke-virtual {v11, v5}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->setActionFocus(Landroid/view/View;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 378
    :cond_2
    const/16 v5, 0x18a

    invoke-static {v1, v0, v6, v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->popup(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;I)Landroid/widget/PopupWindow;

    move-result-object v0

    const/4 v5, 0x0

    aput-object v0, v8, v5

    .line 379
    aget-object v0, v12, v7

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/SoundEqVerticalBand;->requestFocus()Z

    .line 380
    const-string v0, "opened"

    invoke-static {v1, v3, v2, v0}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 381
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EQ_VERTICAL_EDITOR_OPEN bands=5 dock=right "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 382
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 381
    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 388
    goto :goto_3

    .line 383
    :catchall_0
    move-exception v0

    .line 384
    const-string v5, "EQ_EDITOR_FAILED"

    invoke-static {v4, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 385
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "failed_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 386
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 385
    invoke-static {v1, v3, v2, v0}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 387
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s774:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 389
    :goto_3
    return-void
.end method

.method private static showManage(Landroid/content/Context;Landroid/view/View;)V
    .locals 8

    .line 932
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundProfilesRepository;->load(Landroid/content/Context;)Lcom/jmgo/setting/recovery/SoundProfileCatalog;

    move-result-object v0

    .line 933
    if-nez v0, :cond_0

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s775:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 934
    :cond_0
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s776:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s777:Ljava/lang/String;

    invoke-static {p0, v1, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->root(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 935
    const/4 v2, 0x1

    new-array v2, v2, [Landroid/widget/PopupWindow;

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput-object v4, v2, v3

    .line 936
    nop

    .line 937
    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->list()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    .line 938
    iget-object v6, v5, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->name:Ljava/lang/String;

    new-instance v7, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda27;

    invoke-direct {v7, v2, p0, p1, v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda27;-><init>([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)V

    invoke-static {p0, v1, v6, v3, v7}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    .line 941
    if-nez v4, :cond_1

    move-object v4, v5

    .line 942
    :cond_1
    goto :goto_0

    .line 943
    :cond_2
    new-instance v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda28;

    invoke-direct {v0, v2, p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda28;-><init>([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;)V

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s778:Ljava/lang/String;

    invoke-static {p0, v1, v5, v3, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    .line 946
    const/16 v5, 0x208

    invoke-static {p0, p1, v1, v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->popup(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;I)Landroid/widget/PopupWindow;

    move-result-object p0

    aput-object p0, v2, v3

    .line 947
    if-nez v4, :cond_3

    move-object v4, v0

    :cond_3
    invoke-virtual {v4}, Landroid/widget/TextView;->requestFocus()Z

    .line 948
    return-void
.end method

.method private static showNameEditor(Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;[I)V
    .locals 15

    .line 986
    move-object v7, p0

    move-object/from16 v8, p1

    move-object/from16 v2, p2

    if-nez v2, :cond_0

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s779:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s780:Ljava/lang/String;

    :goto_0
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s781:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->root(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 987
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 988
    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 989
    if-nez v2, :cond_1

    const-string v0, ""

    goto :goto_1

    :cond_1
    iget-object v0, v2, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->name:Ljava/lang/String;

    :goto_1
    invoke-virtual {v10, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 990
    const/high16 v0, 0x41880000    # 17.0f

    invoke-virtual {v10, v0}, Landroid/widget/EditText;->setTextSize(F)V

    .line 991
    const/4 v0, -0x1

    invoke-virtual {v10, v0}, Landroid/widget/EditText;->setTextColor(I)V

    .line 992
    const v1, -0x625653

    invoke-virtual {v10, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 993
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s782:Ljava/lang/String;

    invoke-virtual {v10, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 994
    const/16 v1, 0x4001

    invoke-virtual {v10, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 996
    const/4 v1, 0x6

    invoke-virtual {v10, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 997
    const/4 v12, 0x0

    invoke-static {p0, v12, v12}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 998
    const/high16 v1, 0x41700000    # 15.0f

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v10, v3, v5, v1, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 999
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42700000    # 60.0f

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1000
    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1001
    invoke-virtual {v9, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1002
    new-array v13, v11, [Landroid/widget/PopupWindow;

    const/4 v0, 0x0

    aput-object v0, v13, v12

    .line 1003
    new-instance v14, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda19;

    move-object v0, v14

    move-object v1, p0

    move-object/from16 v2, p2

    move-object v3, v10

    move-object/from16 v4, p3

    move-object v5, v13

    move-object/from16 v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda19;-><init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;Landroid/widget/EditText;[I[Landroid/widget/PopupWindow;Landroid/view/View;)V

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s771:Ljava/lang/String;

    invoke-static {p0, v9, v0, v12, v14}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 1027
    new-instance v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda20;

    invoke-direct {v0, v13, p0, v8}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda20;-><init>([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;)V

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s72:Ljava/lang/String;

    invoke-static {p0, v9, v1, v12, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 1030
    const/16 v0, 0x18a

    invoke-static {p0, v8, v9, v0, v11}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->popup(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;IZ)Landroid/widget/PopupWindow;

    move-result-object v0

    aput-object v0, v13, v12

    .line 1031
    invoke-virtual {v10}, Landroid/widget/EditText;->requestFocus()Z

    .line 1032
    new-instance v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda21;

    invoke-direct {v0, p0, v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda21;-><init>(Landroid/content/Context;Landroid/widget/EditText;)V

    const-wide/16 v1, 0xdc

    invoke-virtual {v10, v0, v1, v2}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1038
    const-string v0, "JMGO_EQ_UI"

    const-string v1, "PROFILE_NAME_EDITOR_OPEN"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1039
    return-void
.end method

.method public static showNativeDialogueLevels(Landroid/content/Context;Landroid/view/View;)V
    .locals 17

    .line 392
    move-object/from16 v7, p0

    const-string v8, "JMGO_EQ_UI"

    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->supported(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 393
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s783:Ljava/lang/String;

    invoke-static {v7, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 394
    return-void

    .line 396
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->read()I

    move-result v0

    .line 397
    if-ltz v0, :cond_6

    const/4 v1, 0x3

    if-le v0, v1, :cond_1

    goto/16 :goto_3

    .line 402
    :cond_1
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s784:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s785:Ljava/lang/String;

    invoke-static {v7, v1, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->root(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 405
    const/4 v10, 0x1

    new-array v11, v10, [Landroid/widget/PopupWindow;

    const/4 v1, 0x0

    const/4 v12, 0x0

    aput-object v1, v11, v12

    .line 406
    new-array v13, v10, [Z

    aput-boolean v12, v13, v12

    .line 407
    nop

    .line 408
    move-object v14, v1

    move v15, v12

    :goto_0
    const/4 v1, 0x4

    if-ge v15, v1, :cond_4

    .line 409
    nop

    .line 410
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->LEVELS:[Ljava/lang/String;

    aget-object v2, v2, v15

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    if-ne v15, v0, :cond_2

    move v5, v10

    goto :goto_1

    :cond_2
    move v5, v12

    :goto_1
    new-instance v4, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda1;

    move-object v1, v4

    move-object v2, v13

    move-object/from16 v3, p0

    move-object v10, v4

    move v4, v15

    move v12, v5

    move-object v5, v11

    move-object/from16 v16, v13

    move-object v13, v6

    move-object/from16 v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda1;-><init>([ZLandroid/content/Context;I[Landroid/widget/PopupWindow;Landroid/view/View;)V

    invoke-static {v7, v9, v13, v12, v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    .line 440
    if-ne v15, v0, :cond_3

    move-object v14, v1

    .line 408
    :cond_3
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v13, v16

    const/4 v10, 0x1

    const/4 v12, 0x0

    goto :goto_0

    .line 442
    :cond_4
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s141:Ljava/lang/String;

    new-instance v2, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda2;

    invoke-direct {v2, v11}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda2;-><init>([Landroid/widget/PopupWindow;)V

    invoke-static {v7, v9, v1, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->saveButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 443
    const/16 v1, 0x18a

    move-object/from16 v2, p1

    invoke-static {v7, v2, v9, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->popup(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;I)Landroid/widget/PopupWindow;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v11, v2

    .line 444
    if-eqz v14, :cond_5

    invoke-virtual {v14}, Landroid/widget/TextView;->requestFocus()Z

    .line 445
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AUDIODE_LEVEL_SELECTOR_OPEN current="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 449
    goto :goto_2

    .line 446
    :catchall_0
    move-exception v0

    .line 447
    const-string v1, "AUDIODE_SELECTOR_FAILED"

    invoke-static {v8, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 448
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s786:Ljava/lang/String;

    invoke-static {v7, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 450
    :goto_2
    return-void

    .line 398
    :cond_6
    :goto_3
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s787:Ljava/lang/String;

    invoke-static {v7, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 399
    return-void
.end method

.method private static showPresets(Landroid/content/Context;Landroid/view/View;)V
    .locals 16

    .line 883
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "JMGO_EQ_UI"

    :try_start_0
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s580:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s788:Ljava/lang/String;

    invoke-static {v1, v3, v4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->root(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 884
    const/4 v4, 0x1

    new-array v5, v4, [Landroid/widget/PopupWindow;

    const/4 v6, 0x0

    const/4 v7, 0x0

    aput-object v6, v5, v7

    .line 885
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundEqEngine;->factoryMode()I

    move-result v8

    .line 886
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundEqEngine;->active()Z

    move-result v9

    .line 887
    nop

    .line 888
    move v10, v7

    :goto_0
    const/4 v11, 0x4

    if-ge v10, v11, :cond_2

    .line 889
    nop

    .line 890
    if-nez v9, :cond_0

    if-ne v8, v10, :cond_0

    move v11, v4

    goto :goto_1

    :cond_0
    move v11, v7

    .line 891
    :goto_1
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v13, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->OEM:[Ljava/lang/String;

    aget-object v13, v13, v10

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " \u00b7 JMGO"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda47;

    invoke-direct {v13, v1, v10, v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda47;-><init>(Landroid/content/Context;I[Landroid/widget/PopupWindow;)V

    invoke-static {v1, v3, v12, v11, v13}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v12

    .line 896
    if-eqz v11, :cond_1

    move-object v6, v12

    .line 888
    :cond_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 898
    :cond_2
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SoundProfilesRepository;->load(Landroid/content/Context;)Lcom/jmgo/setting/recovery/SoundProfileCatalog;

    move-result-object v10

    .line 899
    if-nez v10, :cond_3

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s789:Ljava/lang/String;

    invoke-static {v1, v4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_4

    .line 901
    :cond_3
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->selected(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    .line 902
    invoke-virtual {v10}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->list()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_6

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    .line 903
    if-eqz v9, :cond_4

    iget-object v14, v13, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->id:Ljava/lang/String;

    invoke-virtual {v14, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_4

    move v14, v4

    goto :goto_3

    :cond_4
    move v14, v7

    .line 904
    :goto_3
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v13, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->name:Ljava/lang/String;

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v15, Lcom/jmgo/setting/plus/Tr;->s790:Ljava/lang/String;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v15, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda48;

    invoke-direct {v15, v1, v13, v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda48;-><init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;[Landroid/widget/PopupWindow;)V

    invoke-static {v1, v3, v4, v14, v15}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    .line 909
    new-instance v15, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda49;

    invoke-direct {v15, v5, v1, v0, v13}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda49;-><init>([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)V

    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 914
    if-eqz v14, :cond_5

    move-object v6, v4

    .line 915
    :cond_5
    const/4 v4, 0x1

    goto :goto_2

    .line 916
    :cond_6
    invoke-virtual {v10}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->list()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    .line 917
    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s791:Ljava/lang/String;

    new-instance v9, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda50;

    invoke-direct {v9, v5, v1, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda50;-><init>([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;)V

    invoke-static {v1, v3, v4, v9}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->saveButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 922
    :cond_7
    :goto_4
    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s792:Ljava/lang/String;

    new-instance v9, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda51;

    invoke-direct {v9, v5, v1, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda51;-><init>([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;)V

    invoke-static {v1, v3, v4, v9}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->saveButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 925
    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s141:Ljava/lang/String;

    new-instance v9, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda52;

    invoke-direct {v9, v5}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda52;-><init>([Landroid/widget/PopupWindow;)V

    invoke-static {v1, v3, v4, v9}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->saveButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    .line 926
    const/16 v9, 0x18a

    invoke-static {v1, v0, v3, v9}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->popup(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;I)Landroid/widget/PopupWindow;

    move-result-object v0

    aput-object v0, v5, v7

    .line 927
    if-eqz v6, :cond_8

    goto :goto_5

    :cond_8
    move-object v6, v4

    :goto_5
    invoke-virtual {v6}, Landroid/widget/TextView;->requestFocus()Z

    .line 928
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PRESETS_OPEN factory="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " user="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v10, :cond_9

    const/4 v3, -0x1

    goto :goto_6

    :cond_9
    invoke-virtual {v10}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->list()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    :goto_6
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 929
    goto :goto_7

    :catchall_0
    move-exception v0

    const-string v3, "PRESETS_OPEN_FAILED"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s793:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->notify(Landroid/content/Context;Ljava/lang/String;)V

    .line 930
    :goto_7
    return-void
.end method

.method private static showProfileActions(Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)V
    .locals 6

    .line 950
    iget-object v0, p2, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->name:Ljava/lang/String;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s794:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->root(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 951
    const/4 v1, 0x1

    new-array v1, v1, [Landroid/widget/PopupWindow;

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 952
    new-instance v2, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda54;

    invoke-direct {v2, p0, p2, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda54;-><init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;[Landroid/widget/PopupWindow;)V

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s755:Ljava/lang/String;

    invoke-static {p0, v0, v4, v3, v2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 956
    new-instance v4, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda55;

    invoke-direct {v4, v1, p0, p1, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda55;-><init>([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)V

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s795:Ljava/lang/String;

    invoke-static {p0, v0, v5, v3, v4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 959
    new-instance v4, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda56;

    invoke-direct {v4, v1, p0, p1, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda56;-><init>([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)V

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s648:Ljava/lang/String;

    invoke-static {p0, v0, p2, v3, v4}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 962
    new-instance p2, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda57;

    invoke-direct {p2, v1, p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$$ExternalSyntheticLambda57;-><init>([Landroid/widget/PopupWindow;Landroid/content/Context;Landroid/view/View;)V

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s796:Ljava/lang/String;

    invoke-static {p0, v0, v4, v3, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->option(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 965
    const/16 p2, 0x1fe

    invoke-static {p0, p1, v0, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->popup(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;I)Landroid/widget/PopupWindow;

    move-result-object p0

    aput-object p0, v1, v3

    .line 966
    invoke-virtual {v2}, Landroid/widget/TextView;->requestFocus()Z

    .line 967
    return-void
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 123
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 124
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 125
    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 126
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 127
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 128
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 129
    return-object v0
.end method
