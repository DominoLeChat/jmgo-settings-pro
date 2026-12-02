.class public final Lcom/jmgo/setting/recovery/InputCycleController;
.super Ljava/lang/Object;
.source "InputCycleController.java"


# static fields
.field public static final ACTION:Ljava/lang/String; = "NEXT_ACTIVE_INPUT"

.field private static final HANDLER:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "JmgoInputCycle"

.field private static lastRequest:J

.field private static pending:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/InputCycleController;->HANDLER:Landroid/os/Handler;

    .line 19
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/InputCycleController;->pending:Z

    .line 20
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/jmgo/setting/recovery/InputCycleController;->lastRequest:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static declared-synchronized cycle(Landroid/content/Context;)V
    .locals 15

    const-class v0, Lcom/jmgo/setting/recovery/InputCycleController;

    monitor-enter v0

    .line 61
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 62
    sget-boolean v3, Lcom/jmgo/setting/recovery/InputCycleController;->pending:Z

    if-nez v3, :cond_b

    sget-wide v3, Lcom/jmgo/setting/recovery/InputCycleController;->lastRequest:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x1f4

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    goto/16 :goto_4

    .line 63
    :cond_0
    sput-wide v1, Lcom/jmgo/setting/recovery/InputCycleController;->lastRequest:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 65
    const/4 v1, 0x0

    :try_start_1
    const-string v2, "com.jmgo.systemlibrary.tv.ApiTVManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 66
    const-string v3, "com.jmgo.systemlibrary.tv.ApiTVManager$SYS_TV_SOURCE"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 67
    const-string v4, "getInstance"

    const-class v5, Landroid/content/Context;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 68
    if-nez v4, :cond_1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s189:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/InputCycleController;->notice(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    .line 69
    :cond_1
    :try_start_2
    const-string v5, "getInputSource"

    new-array v6, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 70
    const-string v6, "getInputState"

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v2, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 71
    const-string v7, "setInputSource"

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v2, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 72
    new-array v7, v1, [Ljava/lang/Object;

    invoke-virtual {v5, v4, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 73
    if-nez v7, :cond_2

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s190:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/InputCycleController;->notice(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-void

    .line 74
    :cond_2
    :try_start_3
    check-cast v7, Ljava/lang/Enum;

    invoke-virtual {v7}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v7

    .line 76
    const-string v8, "STORAGE"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_3

    move v8, v1

    goto :goto_0

    :cond_3
    const-string v8, "HDMI"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    move v8, v9

    goto :goto_0

    :cond_4
    const-string v8, "HDMI2"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    const/4 v8, 0x2

    goto :goto_0

    :cond_5
    const/4 v8, -0x1

    .line 77
    :goto_0
    if-gez v8, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s191:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s192:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/InputCycleController;->notice(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v0

    return-void

    .line 78
    :cond_6
    :try_start_4
    const-string v10, "HDMI"

    invoke-static {v3, v10}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v10

    .line 79
    const-string v11, "HDMI2"

    invoke-static {v3, v11}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v11

    .line 80
    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v6, v4, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    .line 81
    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v6, v4, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 82
    if-ne v10, v9, :cond_7

    move v11, v9

    goto :goto_1

    :cond_7
    move v11, v1

    :goto_1
    if-ne v6, v9, :cond_8

    move v12, v9

    goto :goto_2

    :cond_8
    move v12, v1

    :goto_2
    invoke-static {v8, v11, v12}, Lcom/jmgo/setting/recovery/InputCycleController;->next(IZZ)I

    move-result v11

    .line 83
    const-string v12, "JmgoInputCycle"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "current="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v13, " state1="

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, " state2="

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " target="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v11}, Lcom/jmgo/setting/recovery/InputCycleController;->name(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    if-ne v11, v8, :cond_9

    .line 85
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s193:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/InputCycleController;->notice(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 86
    monitor-exit v0

    return-void

    .line 88
    :cond_9
    :try_start_5
    invoke-static {v11}, Lcom/jmgo/setting/recovery/InputCycleController;->name(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v3

    .line 89
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 90
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    .line 91
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s194:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/InputCycleController;->notice(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 92
    monitor-exit v0

    return-void

    .line 94
    :cond_a
    :try_start_6
    sput-boolean v9, Lcom/jmgo/setting/recovery/InputCycleController;->pending:Z

    .line 95
    sget-object v2, Lcom/jmgo/setting/recovery/InputCycleController;->HANDLER:Landroid/os/Handler;

    new-instance v3, Lcom/jmgo/setting/recovery/InputCycleController$$ExternalSyntheticLambda0;

    invoke-direct {v3, v5, v4, v11}, Lcom/jmgo/setting/recovery/InputCycleController$$ExternalSyntheticLambda0;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Object;I)V

    const-wide/16 v4, 0x2ee

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 110
    goto :goto_3

    .line 106
    :catchall_0
    move-exception v2

    .line 107
    :try_start_7
    sput-boolean v1, Lcom/jmgo/setting/recovery/InputCycleController;->pending:Z

    .line 108
    const-string v1, "JmgoInputCycle"

    const-string v3, "OEM source control unavailable"

    invoke-static {v1, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 109
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s195:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/InputCycleController;->notice(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 111
    :goto_3
    monitor-exit v0

    return-void

    .line 62
    :cond_b
    :goto_4
    monitor-exit v0

    return-void

    .line 60
    :catchall_1
    move-exception p0

    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    throw p0
.end method

.method public static dispatch(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 30
    invoke-static {p1}, Lcom/jmgo/setting/recovery/InputCycleController;->isInputAction(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 31
    :cond_0
    const/4 p1, 0x1

    if-nez p0, :cond_1

    return p1

    .line 32
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 33
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_2

    invoke-static {p0}, Lcom/jmgo/setting/recovery/InputCycleController;->cycle(Landroid/content/Context;)V

    goto :goto_0

    .line 34
    :cond_2
    sget-object v0, Lcom/jmgo/setting/recovery/InputCycleController;->HANDLER:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/InputCycleController$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/InputCycleController$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 35
    :goto_0
    return p1
.end method

.method public static isInputAction(Ljava/lang/String;)Z
    .locals 1

    .line 24
    const-string v0, "NEXT_ACTIVE_INPUT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$cycle$1(Ljava/lang/reflect/Method;Ljava/lang/Object;I)V
    .locals 4

    .line 96
    const-class v0, Lcom/jmgo/setting/recovery/InputCycleController;

    monitor-enter v0

    .line 98
    const/4 v1, 0x0

    :try_start_0
    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 99
    instance-of p1, p0, Ljava/lang/Enum;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Enum;

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 100
    :goto_0
    invoke-static {p2}, Lcom/jmgo/setting/recovery/InputCycleController;->name(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "JmgoInputCycle"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Verified source="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 101
    :cond_1
    const-string p1, "JmgoInputCycle"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unconfirmed source requested="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p2}, Lcom/jmgo/setting/recovery/InputCycleController;->name(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " actual="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 102
    :catchall_0
    move-exception p0

    :try_start_1
    const-string p1, "JmgoInputCycle"

    const-string p2, "Source readback unavailable"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 103
    :goto_1
    :try_start_2
    sput-boolean v1, Lcom/jmgo/setting/recovery/InputCycleController;->pending:Z

    .line 104
    monitor-exit v0

    .line 105
    return-void

    .line 103
    :catchall_1
    move-exception p0

    sput-boolean v1, Lcom/jmgo/setting/recovery/InputCycleController;->pending:Z

    throw p0

    .line 104
    :catchall_2
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    throw p0
.end method

.method static synthetic lambda$dispatch$0(Landroid/content/Context;)V
    .locals 0

    .line 34
    invoke-static {p0}, Lcom/jmgo/setting/recovery/InputCycleController;->cycle(Landroid/content/Context;)V

    return-void
.end method

.method private static name(I)Ljava/lang/String;
    .locals 0

    .line 43
    packed-switch p0, :pswitch_data_0

    .line 46
    const-string p0, "HDMI2"

    return-object p0

    .line 45
    :pswitch_0
    const-string p0, "HDMI"

    return-object p0

    .line 44
    :pswitch_1
    const-string p0, "STORAGE"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static next(IZZ)I
    .locals 5

    .line 51
    if-ltz p0, :cond_3

    const/4 v0, 0x2

    if-le p0, v0, :cond_0

    goto :goto_1

    .line 52
    :cond_0
    const/4 v1, 0x3

    new-array v2, v1, [Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    aput-boolean v4, v2, v3

    aput-boolean p1, v2, v4

    aput-boolean p2, v2, v0

    .line 53
    nop

    :goto_0
    if-gt v4, v0, :cond_2

    .line 54
    add-int p1, p0, v4

    rem-int/2addr p1, v1

    .line 55
    aget-boolean p2, v2, p1

    if-eqz p2, :cond_1

    return p1

    .line 53
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 57
    :cond_2
    return p0

    .line 51
    :cond_3
    :goto_1
    const/4 p0, -0x1

    return p0
.end method

.method private static notice(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 38
    const-string v0, "JmgoInputCycle"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "Toast unavailable"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 41
    :goto_0
    return-void
.end method

.method public static resolveActionLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 27
    invoke-static {p0}, Lcom/jmgo/setting/recovery/InputCycleController;->isInputAction(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s5:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method
