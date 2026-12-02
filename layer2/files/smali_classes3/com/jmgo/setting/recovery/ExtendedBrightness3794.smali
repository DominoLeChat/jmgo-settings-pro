.class public final Lcom/jmgo/setting/recovery/ExtendedBrightness3794;
.super Ljava/lang/Object;
.source "ExtendedBrightness3794.java"


# static fields
.field private static final AUTO:Ljava/lang/String; = "auto_was_enabled"

.field private static final AUTO_ZERO:Ljava/lang/String; = "auto_restored_at_zero"

.field private static final MAIN:Landroid/os/Handler;

.field private static final PREF:Ljava/lang/String; = "jmgo_extended_brightness_3794"

.field private static final TAG:Ljava/lang/String; = "JMGO_EXT_BRIGHT_3794"

.field private static final VALUE:Ljava/lang/String; = "negative_step"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static available()Z
    .locals 2

    const/4 v0, 0x0

    return v0

    .line 31
    const-string v0, "KD11CN"

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static declared-synchronized beforeNormal(Landroid/content/Context;)Z
    .locals 5

    const-class v0, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;

    monitor-enter v0

    .line 160
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->available()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    if-nez v1, :cond_0

    monitor-exit v0

    return v2

    .line 161
    :cond_0
    const/4 v1, 0x0

    :try_start_1
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->select(Landroid/content/Context;I)Z

    move-result v3

    if-nez v3, :cond_1

    .line 162
    const-string p0, "JMGO_EXT_BRIGHT_3794"

    const-string v2, "OVERLAY_DISABLE_FAILED"

    invoke-static {p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 163
    monitor-exit v0

    return v1

    .line 165
    :cond_1
    :try_start_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "negative_step"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "auto_was_enabled"

    .line 166
    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "auto_restored_at_zero"

    .line 167
    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v3, :cond_2

    monitor-exit v0

    return v1

    .line 168
    :cond_2
    :try_start_3
    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->leaveZero(Landroid/content/Context;)V

    .line 169
    const-string p0, "JMGO_EXT_BRIGHT_3794"

    const-string v1, "RESTORED_NATIVE_BRIGHTNESS_RANGE"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 170
    monitor-exit v0

    return v2

    .line 159
    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method public static displayIndex(Landroid/content/Context;I)I
    .locals 3

    .line 91
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->uiIndex(Landroid/content/Context;I)I

    move-result p1

    .line 92
    if-eqz p1, :cond_0

    return p1

    .line 93
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->selected(Landroid/content/Context;)I

    move-result p1

    .line 94
    const/4 v0, 0x0

    if-ltz p1, :cond_1

    return v0

    .line 95
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->saved(Landroid/content/Context;)I

    move-result v1

    neg-int v2, p1

    mul-int/lit8 v2, v2, 0xa

    if-eq v1, v2, :cond_2

    return v0

    .line 96
    :cond_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->supported(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_3

    return v0

    .line 97
    :cond_3
    return p1
.end method

.method private static dlpGet(I)I
    .locals 3

    .line 38
    :try_start_0
    const-string v0, "com.jmgo.setting.recovery.OemDlpBinderClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    .line 39
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    return p0

    .line 40
    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DLP_READ_FAILED key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "JMGO_EXT_BRIGHT_3794"

    invoke-static {v1, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 p0, -0x3e7

    return p0
.end method

.method private static dlpSet(II)Z
    .locals 7

    .line 44
    const-string v0, "JMGO_EXT_BRIGHT_3794"

    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v3, "com.jmgo.setting.recovery.OemDlpBinderClient"

    .line 45
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "set"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5, v6}, [Ljava/lang/Class;

    move-result-object v5

    .line 46
    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 44
    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 47
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->dlpGet(I)I

    move-result v3

    .line 48
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "DLP_AUTO_MODE_SET key="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " value="

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " accepted="

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " readback="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    if-ne v3, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    .line 51
    :catchall_0
    move-exception p0

    const-string p1, "DLP_SET_FAILED"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method public static isSelected(Landroid/content/Context;)Z
    .locals 1

    .line 87
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->selected(Landroid/content/Context;)I

    move-result v0

    .line 88
    if-gez v0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->saved(Landroid/content/Context;)I

    move-result p0

    neg-int v0, v0

    mul-int/lit8 v0, v0, 0xa

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$restoreRequested$0(Landroid/content/Context;)V
    .locals 4

    .line 181
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->selected(Landroid/content/Context;)I

    move-result v0

    .line 182
    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 183
    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->saved(Landroid/content/Context;)I

    move-result v0

    if-lez v0, :cond_0

    .line 184
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->select(Landroid/content/Context;I)Z

    .line 186
    :cond_0
    return-void

    .line 188
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->supported(Landroid/content/Context;)Z

    move-result v2

    const-string v3, "JMGO_EXT_BRIGHT_3794"

    if-nez v2, :cond_2

    .line 189
    const-string v0, "RESTORE_DENIED_OVERLAY_PERMISSION"

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->select(Landroid/content/Context;I)Z

    .line 191
    return-void

    .line 193
    :cond_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->selectZero(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 194
    const-string v0, "RESTORE_CANNOT_APPLY_LASER_FLOOR"

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->select(Landroid/content/Context;I)Z

    .line 196
    return-void

    .line 198
    :cond_3
    neg-int v1, v0

    mul-int/lit8 v1, v1, 0xa

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->select(Landroid/content/Context;I)Z

    move-result p0

    .line 199
    if-eqz p0, :cond_4

    .line 200
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RESTORED_NEGATIVE_LEVEL step="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 202
    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RESTORE_OVERLAY_FAILED step="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    :goto_0
    return-void
.end method

.method public static declared-synchronized leaveSmartZero(Landroid/content/Context;)Z
    .locals 5

    const-class v0, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;

    monitor-enter v0

    .line 77
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->available()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return v2

    .line 80
    :cond_0
    const/16 v1, 0x64

    :try_start_1
    invoke-static {v1}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->dlpGet(I)I

    move-result v3

    const/16 v4, 0xe

    if-ne v3, v4, :cond_1

    const/4 v3, -0x1

    invoke-static {v1, v3}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->dlpSet(II)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    monitor-exit v0

    return v2

    .line 81
    :cond_1
    const/16 v1, 0x200

    :try_start_2
    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->dlpSet(II)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v1, :cond_2

    monitor-exit v0

    return v2

    .line 82
    :cond_2
    :try_start_3
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->beforeNormal(Landroid/content/Context;)Z

    move-result p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez p0, :cond_3

    monitor-exit v0

    return v2

    .line 83
    :cond_3
    :try_start_4
    const-string p0, "JMGO_EXT_BRIGHT_3794"

    const-string v1, "SMART_ZERO_TO_NATIVE_ONE"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 84
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 76
    :catchall_0
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 28
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_extended_brightness_3794"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized rememberAutoIfActive(Landroid/content/Context;)V
    .locals 4

    const-class v0, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;

    monitor-enter v0

    .line 58
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->available()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 59
    :cond_0
    const/16 v1, 0x64

    :try_start_1
    invoke-static {v1}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->dlpGet(I)I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v2, 0xe

    if-eq v1, v2, :cond_1

    monitor-exit v0

    return-void

    .line 60
    :cond_1
    :try_start_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "auto_was_enabled"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v1, :cond_2

    monitor-exit v0

    return-void

    .line 61
    :cond_2
    :try_start_3
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "auto_was_enabled"

    const/4 v2, 0x1

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 62
    const-string p0, "JMGO_EXT_BRIGHT_3794"

    const-string v1, "SMART_AUTO_PREVIOUSLY_ENABLED"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 63
    :cond_3
    monitor-exit v0

    return-void

    .line 57
    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method public static restoreRequested(Landroid/content/Context;)V
    .locals 4

    .line 177
    const-string v0, "SOFTWARE_LIGHT_RESTORE"

    invoke-static {v0}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->allowHardwareAction(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 178
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->available()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 179
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 180
    sget-object v0, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/ExtendedBrightness3794$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    const-wide/16 v2, 0x640

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 205
    return-void
.end method

.method public static declared-synchronized select(Landroid/content/Context;I)Z
    .locals 8

    const-class v0, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;

    monitor-enter v0

    .line 103
    :try_start_0
    const-string v1, "SOFTWARE_LIGHT_SELECT"

    invoke-static {v1}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->allowHardwareAction(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return v2

    .line 104
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->available()Z

    move-result v1

    if-eqz v1, :cond_f

    if-gtz p1, :cond_f

    const/4 v1, -0x7

    if-ge p1, v1, :cond_1

    goto/16 :goto_3

    .line 105
    :cond_1
    if-gez p1, :cond_2

    invoke-static {p0}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->supported(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 106
    const-string p0, "JMGO_EXT_BRIGHT_3794"

    const-string p1, "NO_OVERLAY_PERMISSION_OR_UNSUPPORTED_MODEL"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 107
    monitor-exit v0

    return v2

    .line 109
    :cond_2
    :try_start_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->selected(Landroid/content/Context;)I

    move-result v1

    .line 110
    const/16 v3, 0x64

    invoke-static {v3}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->dlpGet(I)I

    move-result v4

    const/16 v5, 0xe

    const/4 v6, 0x1

    if-ne v4, v5, :cond_3

    move v4, v6

    goto :goto_0

    :cond_3
    move v4, v2

    .line 111
    :goto_0
    if-eqz v4, :cond_4

    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->rememberAutoIfActive(Landroid/content/Context;)V

    .line 112
    :cond_4
    if-nez p1, :cond_5

    if-gez v1, :cond_5

    .line 113
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v7, "auto_was_enabled"

    invoke-interface {v4, v7, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_5

    move v4, v6

    goto :goto_1

    :cond_5
    move v4, v2

    .line 114
    :goto_1
    if-eqz v4, :cond_9

    .line 117
    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->select(Landroid/content/Context;I)Z

    move-result p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez p1, :cond_6

    monitor-exit v0

    return v2

    .line 118
    :cond_6
    :try_start_3
    invoke-static {v3, v5}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->dlpSet(II)Z

    move-result p1

    if-nez p1, :cond_7

    .line 119
    const-string p1, "JMGO_EXT_BRIGHT_3794"

    const-string v1, "OEM_AUTO_RESTORE_FAILED_AT_ZERO"

    invoke-static {p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "negative_step"

    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "auto_restored_at_zero"

    .line 122
    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 123
    monitor-exit v0

    return v2

    .line 125
    :cond_7
    :try_start_4
    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->leaveZero(Landroid/content/Context;)V

    .line 126
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "negative_step"

    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "auto_restored_at_zero"

    .line 127
    invoke-interface {p0, p1, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez p0, :cond_8

    monitor-exit v0

    return v2

    .line 128
    :cond_8
    :try_start_5
    const-string p0, "JMGO_EXT_BRIGHT_3794"

    const-string p1, "AUTO_RESTORED_AT_SOFTWARE_ZERO"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 129
    monitor-exit v0

    return v6

    .line 131
    :cond_9
    if-nez p1, :cond_a

    :try_start_6
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v7, "auto_restored_at_zero"

    invoke-interface {v4, v7, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 132
    invoke-static {v3}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->dlpGet(I)I

    move-result v3

    if-ne v3, v5, :cond_a

    .line 133
    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->select(Landroid/content/Context;I)Z

    .line 134
    const-string p0, "JMGO_EXT_BRIGHT_3794"

    const-string p1, "AUTO_ALREADY_ACTIVE_AT_ZERO"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 135
    monitor-exit v0

    return v6

    .line 137
    :cond_a
    :try_start_7
    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->selectZero(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_b

    .line 138
    const-string p0, "JMGO_EXT_BRIGHT_3794"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FAILED_NATIVE_ZERO selection="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 139
    monitor-exit v0

    return v2

    .line 141
    :cond_b
    neg-int v3, p1

    mul-int/lit8 v3, v3, 0xa

    .line 142
    :try_start_8
    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->select(Landroid/content/Context;I)Z

    move-result v4

    if-nez v4, :cond_c

    .line 143
    const-string p0, "JMGO_EXT_BRIGHT_3794"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SOFTWARE_DIM_FAIL step="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 144
    monitor-exit v0

    return v2

    .line 146
    :cond_c
    :try_start_9
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "negative_step"

    invoke-interface {v4, v5, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "auto_restored_at_zero"

    .line 147
    invoke-interface {v4, v5, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v4

    if-nez v4, :cond_e

    .line 148
    if-gez v1, :cond_d

    neg-int v1, v1

    mul-int/lit8 v1, v1, 0xa

    goto :goto_2

    :cond_d
    move v1, v2

    :goto_2
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/VideoDimmerBridge;->select(Landroid/content/Context;I)Z

    .line 149
    const-string p0, "JMGO_EXT_BRIGHT_3794"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PERSIST_FAILED step="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 150
    monitor-exit v0

    return v2

    .line 152
    :cond_e
    :try_start_a
    const-string p0, "JMGO_EXT_BRIGHT_3794"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "EXTENDED_BRIGHTNESS_SELECTED step="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " opticalRGB=factoryMinimum overlayPercent="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 154
    monitor-exit v0

    return v6

    .line 104
    :cond_f
    :goto_3
    monitor-exit v0

    return v2

    .line 102
    :catchall_0
    move-exception p0

    :try_start_b
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    throw p0
.end method

.method private static selected(Landroid/content/Context;)I
    .locals 2

    .line 34
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "negative_step"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 35
    const/4 v0, -0x7

    if-lt p0, v0, :cond_0

    const/4 v0, -0x1

    if-gt p0, v0, :cond_0

    move v1, p0

    :cond_0
    return v1
.end method

.method public static declared-synchronized smartStep(Landroid/content/Context;)I
    .locals 5

    const-class v0, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;

    monitor-enter v0

    .line 68
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->available()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    if-nez v1, :cond_0

    monitor-exit v0

    return v2

    .line 69
    :cond_0
    :try_start_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->selected(Landroid/content/Context;)I

    move-result v1

    .line 70
    if-gez v1, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->isSelected(Landroid/content/Context;)Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_1

    monitor-exit v0

    return v1

    .line 71
    :cond_1
    :try_start_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "auto_restored_at_zero"

    const/4 v4, 0x0

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x64

    invoke-static {v1}, Lcom/jmgo/setting/recovery/ExtendedBrightness3794;->dlpGet(I)I

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/16 v3, 0xe

    if-ne v1, v3, :cond_2

    .line 72
    monitor-exit v0

    return v4

    .line 73
    :cond_2
    :try_start_3
    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->isActive(Landroid/content/Context;)Z

    move-result p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p0, :cond_3

    monitor-exit v0

    return v4

    .line 74
    :cond_3
    monitor-exit v0

    return v2

    .line 67
    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method
