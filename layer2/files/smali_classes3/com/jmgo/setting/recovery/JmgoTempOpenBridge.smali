.class public final Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;
.super Ljava/lang/Object;
.source "JmgoTempOpenBridge.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "JMGO_M4_Nav"

.field private static final main:Landroid/os/Handler;

.field private static volatile pending:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 16
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->pending:J

    .line 17
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->main:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static containsText(Landroid/view/View;Ljava/lang/String;)Z
    .locals 4

    .line 79
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 80
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    check-cast p0, Landroid/view/ViewGroup;

    move v0, v2

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->containsText(Landroid/view/View;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 81
    :cond_2
    return v2
.end method

.method static synthetic lambda$trySelect$0(Landroid/app/Dialog;I)V
    .locals 10

    .line 55
    const-string v0, "JMGO_M4_Nav"

    sget-wide v1, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->pending:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v5, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->pending:J

    sub-long/2addr v1, v5

    const-wide/16 v5, 0x2134

    cmp-long v1, v1, v5

    if-lez v1, :cond_0

    goto/16 :goto_3

    .line 56
    :cond_0
    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    const/16 v2, 0x12

    if-nez v1, :cond_2

    .line 57
    if-ge p1, v2, :cond_1

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->trySelect(Landroid/app/Dialog;I)V

    :cond_1
    return-void

    .line 60
    :cond_2
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 61
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const-string v6, "list_module"

    const-string v7, "id"

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v6, v7, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 62
    invoke-virtual {p0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 63
    instance-of v5, v1, Landroid/view/ViewGroup;

    if-nez v5, :cond_3

    return-void

    .line 64
    :cond_3
    move-object v5, v1

    check-cast v5, Landroid/view/ViewGroup;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    .line 65
    const/4 v7, 0x0

    :goto_0
    if-ge v7, v6, :cond_5

    .line 66
    invoke-virtual {v5, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 67
    const-string v9, "JMGO Temp"

    invoke-static {v8, v9}, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->containsText(Landroid/view/View;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 68
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "setSelectorIndex"

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v8}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v5, v6, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    sput-wide v3, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->pending:J

    .line 70
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Native JMGO Temp selected, nav index "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    return-void

    .line 65
    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 74
    :cond_5
    if-ge p1, v2, :cond_6

    add-int/lit8 v1, p1, 0x1

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->trySelect(Landroid/app/Dialog;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 75
    :catchall_0
    move-exception v1

    const-string v3, "select pending"

    invoke-static {v0, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-ge p1, v2, :cond_6

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->trySelect(Landroid/app/Dialog;I)V

    goto :goto_2

    :cond_6
    :goto_1
    nop

    .line 76
    :goto_2
    return-void

    .line 55
    :cond_7
    :goto_3
    return-void
.end method

.method public static onMenuBuilt(Landroid/app/Dialog;)V
    .locals 4

    .line 49
    sget-wide v0, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->pending:J

    .line 50
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x2134

    cmp-long v0, v2, v0

    if-lez v0, :cond_0

    goto :goto_0

    .line 51
    :cond_0
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->trySelect(Landroid/app/Dialog;I)V

    .line 52
    return-void

    .line 50
    :cond_1
    :goto_0
    return-void
.end method

.method public static openFromContext(Landroid/content/Context;)V
    .locals 4

    invoke-static {}, Lcom/jmgo/setting/plus/Plus;->isStockLayout()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/plus/Plus;->temperatureOffNotice(Landroid/content/Context;)V

    return-void

    .line 34
    :cond_0
    const-string v0, "JMGO_M4_Nav"

    if-nez p0, :cond_1

    return-void

    .line 36
    :cond_1
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sput-wide v1, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->pending:J

    .line 37
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 38
    const-string v2, "com.jmgo.setting.SettingService"

    invoke-virtual {v1, p0, v2}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 39
    const-string v2, "android.settings.SETTINGS"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 40
    const-string v2, "clone_compact_parent"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 41
    invoke-virtual {p0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 42
    const-string p0, "Opening native JMGO Temp from physical key"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    goto :goto_0

    .line 43
    :catchall_0
    move-exception p0

    .line 44
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->pending:J

    .line 45
    const-string v1, "Cannot launch native diagnostics from key"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 47
    :goto_0
    return-void
.end method

.method public static openFromQuick(Landroid/app/Dialog;)V
    .locals 5

    invoke-static {}, Lcom/jmgo/setting/plus/Plus;->isStockLayout()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/plus/Plus;->temperatureOffNotice(Landroid/content/Context;)V

    return-void

    .line 20
    :cond_0
    const-string v0, "JMGO_M4_Nav"

    if-nez p0, :cond_1

    const-string p0, "Expected quick dialog was null"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 21
    :cond_1
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 23
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sput-wide v2, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->pending:J

    .line 24
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const-string v3, "com.jmgo.setting.SettingService"

    invoke-virtual {v2, v1, v3}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 25
    const-string v3, "android.settings.SETTINGS"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "clone_compact_parent"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 26
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    .line 27
    invoke-virtual {v1, v2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 28
    const-string p0, "Opening internal JMGO Temp through OEM expanded settings"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    goto :goto_0

    :catchall_0
    move-exception p0

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->pending:J

    const-string v1, "Cannot open native diagnostics"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 30
    :goto_0
    return-void
.end method

.method private static trySelect(Landroid/app/Dialog;I)V
    .locals 2

    .line 54
    sget-object v0, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge$$ExternalSyntheticLambda0;-><init>(Landroid/app/Dialog;I)V

    .line 76
    if-nez p1, :cond_0

    const-wide/16 p0, 0xfa

    goto :goto_0

    :cond_0
    const-wide/16 p0, 0xbe

    .line 54
    :goto_0
    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 77
    return-void
.end method
