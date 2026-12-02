.class public final Lcom/jmgo/setting/recovery/LaserBrightnessZero;
.super Ljava/lang/Object;
.source "LaserBrightnessZero.java"


# static fields
.field private static final DLP_TOKEN:Ljava/lang/String; = "com.jmgo.middleware.dlp.IJmGODlpManagerService"

.field private static final MIN:[I

.field private static final NORMAL:[I

.field private static final PREF:Ljava/lang/String; = "jmgo_native_laser_zero_3790"

.field private static final REG:[I

.field private static final ROOT_TOKEN:Ljava/lang/String; = "com.jmgo.middleware.service.IJmGOSystemService"

.field private static final TAG:Ljava/lang/String; = "JMGO_LIGHT_ZERO_3792"

.field private static dlp:Landroid/os/IBinder;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 24
    const/16 v0, 0x6e

    const/16 v1, 0x6f

    const/16 v2, 0x6d

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->REG:[I

    .line 25
    const/16 v0, 0x10e

    const/16 v1, 0x104

    const/16 v2, 0x12c

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->MIN:[I

    .line 26
    const/16 v0, 0x154

    const/16 v1, 0x14a

    filled-new-array {v0, v1, v2}, [I

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->NORMAL:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static canOfferZero()Z
    .locals 5

    const/4 v0, 0x0

    return v0

    .line 110
    const-string v0, "KD11CN"

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 111
    if-eqz v0, :cond_0

    .line 112
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->readRgb()[I

    move-result-object v1

    .line 113
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UI_ZERO_CAPABILITY rgb="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x0

    aget v3, v1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v4, 0x1

    aget v4, v1, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x2

    aget v1, v1, v3

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " seek="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 114
    const/16 v2, 0x200

    invoke-static {v2}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->get(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x64

    invoke-static {v2}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->get(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " dynBlack="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 115
    const/16 v2, 0x380

    invoke-static {v2}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->get(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 113
    const-string v2, "JMGO_LIGHT_ZERO_3792"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    :cond_0
    return v0
.end method

.method private static get(I)I
    .locals 7

    .line 51
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 53
    const/4 v2, -0x1

    :try_start_0
    const-string v3, "com.jmgo.middleware.dlp.IJmGODlpManagerService"

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 54
    invoke-virtual {v0, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 55
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->service()Landroid/os/IBinder;

    move-result-object v3

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-interface {v3, v4, v0, v1, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_0

    .line 62
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 55
    return v2

    .line 56
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 57
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 62
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 57
    return p0

    .line 58
    :catchall_0
    move-exception v3

    .line 59
    const/4 v4, 0x0

    :try_start_2
    sput-object v4, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->dlp:Landroid/os/IBinder;

    .line 60
    const-string v4, "JMGO_LIGHT_ZERO_3792"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "READ_UNAVAILABLE index="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 61
    nop

    .line 62
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 61
    return v2

    .line 62
    :catchall_1
    move-exception p0

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p0
.end method

.method public static declared-synchronized isActive(Landroid/content/Context;)Z
    .locals 6

    const-class v0, Lcom/jmgo/setting/recovery/LaserBrightnessZero;

    monitor-enter v0

    .line 144
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->canOfferZero()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "active"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 145
    :cond_0
    const/16 v1, 0x200

    invoke-static {v1}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->get(I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 146
    if-eqz v1, :cond_1

    monitor-exit v0

    return v2

    .line 147
    :cond_1
    :try_start_1
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->readRgb()[I

    move-result-object v1

    .line 148
    sget-object v3, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->MIN:[I

    invoke-static {v1, v3}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->matches([I[I)Z

    move-result v3

    .line 149
    if-nez v3, :cond_2

    .line 150
    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v4, "active"

    invoke-interface {p0, v4, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 151
    const-string p0, "JMGO_LIGHT_ZERO_3792"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ZERO_STALE_FLAG_CLEARED R="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget v2, v1, v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " G="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v4, 0x1

    aget v4, v1, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " B="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v4, 0x2

    aget v1, v1, v4

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 153
    :cond_2
    monitor-exit v0

    return v3

    .line 144
    :cond_3
    :goto_0
    monitor-exit v0

    return v2

    .line 143
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized leaveZero(Landroid/content/Context;)V
    .locals 3

    const-class v0, Lcom/jmgo/setting/recovery/LaserBrightnessZero;

    monitor-enter v0

    .line 234
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "active"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 235
    const-string p0, "JMGO_LIGHT_ZERO_3792"

    const-string v1, "RETURN_TO_STOCK_BRIGHTNESS"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 236
    monitor-exit v0

    return-void

    .line 233
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static matches([I[I)Z
    .locals 4

    .line 140
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_1

    aget v2, p0, v1

    aget v3, p1, v1

    if-eq v2, v3, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 141
    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 107
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_native_laser_zero_3790"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static readRgb()[I
    .locals 5

    .line 124
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    const-string v2, "/sys/class/jmgo_dlp/brightness"

    invoke-direct {v1, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 126
    :try_start_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 127
    if-eqz v1, :cond_1

    .line 128
    const-string v2, "^R([0-9]+)G([0-9]+)B([0-9]+)C([0-9]+)$"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 130
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 131
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 132
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 133
    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x3

    invoke-virtual {v1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    filled-new-array {v2, v3, v1}, [I

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 134
    :try_start_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 132
    return-object v1

    .line 131
    :cond_0
    :try_start_3
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "unexpected brightness format"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 127
    :cond_1
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "empty brightness"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 124
    :catchall_0
    move-exception v1

    :try_start_4
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 134
    :catchall_2
    move-exception v0

    .line 135
    const-string v1, "JMGO_LIGHT_ZERO_3792"

    const-string v2, "LIVE_RGB_READBACK_UNAVAILABLE"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 136
    const/4 v0, -0x1

    filled-new-array {v0, v0, v0}, [I

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized selectZero(Landroid/content/Context;)Z
    .locals 10

    const-class v0, Lcom/jmgo/setting/recovery/LaserBrightnessZero;

    monitor-enter v0

    .line 162
    :try_start_0
    const-string v1, "RGB_ZERO"

    invoke-static {v1}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->allowHardwareAction(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return v2

    .line 163
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->canOfferZero()Z

    move-result v1

    if-nez v1, :cond_1

    .line 164
    const-string p0, "JMGO_LIGHT_ZERO_3792"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DENY_MODEL "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return v2

    .line 166
    :cond_1
    const/16 v1, 0x380

    :try_start_2
    invoke-static {v1}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->get(I)I

    move-result v1

    if-eqz v1, :cond_2

    .line 167
    const-string p0, "JMGO_LIGHT_ZERO_3792"

    const-string v1, "DENY_DYNAMIC_BLACK_ACTIVE"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return v2

    .line 169
    :cond_2
    const/16 v1, 0x200

    :try_start_3
    invoke-static {v1}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->get(I)I

    move-result v3

    .line 170
    if-ltz v3, :cond_10

    const/16 v4, 0x64

    if-le v3, v4, :cond_3

    goto/16 :goto_3

    .line 178
    :cond_3
    invoke-static {v4}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->get(I)I

    move-result v5

    .line 179
    const/16 v6, 0xe

    if-ne v5, v6, :cond_4

    .line 180
    const-string v7, "JMGO_LIGHT_ZERO_3792"

    const-string v8, "AUTO_BRIGHTNESS_TO_MANUAL_FOR_EXPLICIT_ZERO"

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    const/4 v7, -0x1

    invoke-static {v4, v7}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->set(II)Z

    move-result v4

    if-nez v4, :cond_4

    .line 183
    const-string p0, "JMGO_LIGHT_ZERO_3792"

    const-string v1, "FAILED_DISABLE_AUTO_BRIGHTNESS"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 184
    monitor-exit v0

    return v2

    .line 187
    :cond_4
    if-nez v3, :cond_5

    if-ne v5, v6, :cond_6

    :cond_5
    :try_start_4
    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->set(II)Z

    move-result v3

    if-nez v3, :cond_6

    .line 188
    const-string p0, "JMGO_LIGHT_ZERO_3792"

    const-string v1, "FAILED_NATIVE_BRIGHTNESS_1"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit v0

    return v2

    .line 190
    :cond_6
    :try_start_5
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->readRgb()[I

    move-result-object v3

    .line 191
    sget-object v4, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->MIN:[I

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->matches([I[I)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_7

    .line 192
    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "active"

    invoke-interface {p0, v1, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    .line 193
    const-string v1, "JMGO_LIGHT_ZERO_3792"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ALREADY_FACTORY_RGB_MIN persisted="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 194
    monitor-exit v0

    return p0

    .line 196
    :cond_7
    :try_start_6
    sget-object v4, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->NORMAL:[I

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->matches([I[I)Z

    move-result v4

    const/4 v6, 0x2

    if-nez v4, :cond_8

    .line 197
    const-string p0, "JMGO_LIGHT_ZERO_3792"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DENY_UNEXPECTED_RGB "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v4, v3, v2

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v4, v3, v5

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v3, v3, v6

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 199
    monitor-exit v0

    return v2

    .line 201
    :cond_8
    nop

    .line 202
    move v3, v2

    :goto_0
    const/4 v4, 0x3

    if-ge v3, v4, :cond_a

    .line 203
    :try_start_7
    sget-object v7, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->REG:[I

    aget v7, v7, v3

    sget-object v8, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->MIN:[I

    aget v8, v8, v3

    invoke-static {v7, v8}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->set(II)Z

    move-result v7

    if-nez v7, :cond_9

    .line 204
    const-string v7, "JMGO_LIGHT_ZERO_3792"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "FAILED_CHANNEL_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    move v3, v2

    goto :goto_1

    .line 202
    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_a
    move v3, v5

    .line 208
    :goto_1
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->readRgb()[I

    move-result-object v7

    .line 209
    if-eqz v3, :cond_b

    sget-object v3, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->MIN:[I

    invoke-static {v7, v3}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->matches([I[I)Z

    move-result v3

    .line 210
    :cond_b
    if-eqz v3, :cond_c

    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v8, "active"

    invoke-interface {v3, v8, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v3

    .line 211
    :cond_c
    if-nez v3, :cond_f

    .line 214
    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v3, "active"

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 215
    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->set(II)Z

    move-result p0

    .line 216
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->readRgb()[I

    move-result-object v1

    .line 217
    sget-object v3, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->NORMAL:[I

    invoke-static {v1, v3}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->matches([I[I)Z

    move-result v3

    if-nez v3, :cond_e

    .line 219
    move v1, v2

    :goto_2
    if-ge v1, v4, :cond_d

    sget-object v3, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->REG:[I

    aget v3, v3, v1

    sget-object v7, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->NORMAL:[I

    aget v7, v7, v1

    invoke-static {v3, v7}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->set(II)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 220
    :cond_d
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->readRgb()[I

    move-result-object v1

    .line 222
    :cond_e
    const-string v3, "JMGO_LIGHT_ZERO_3792"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ZERO_FAILED_ROLLBACK set="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " restored="

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v4, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->NORMAL:[I

    .line 223
    invoke-static {v1, v4}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->matches([I[I)Z

    move-result v4

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " actual="

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    aget v4, v1, v2

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, "/"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    aget v4, v1, v5

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, "/"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    aget v1, v1, v6

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 222
    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 225
    monitor-exit v0

    return v2

    .line 227
    :cond_f
    :try_start_8
    const-string p0, "JMGO_LIGHT_ZERO_3792"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FACTORY_MIN_ACTIVATED R="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v2, v7, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " G="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v2, v7, v5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " B="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v2, v7, v6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 229
    monitor-exit v0

    return v5

    .line 171
    :cond_10
    :goto_3
    :try_start_9
    const-string p0, "JMGO_LIGHT_ZERO_3792"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DENY_INVALID_BRIGHTNESS_INDEX "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    monitor-exit v0

    return v2

    .line 161
    :catchall_0
    move-exception p0

    :try_start_a
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    throw p0
.end method

.method private static declared-synchronized service()Landroid/os/IBinder;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/jmgo/setting/recovery/LaserBrightnessZero;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->dlp:Landroid/os/IBinder;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->dlp:Landroid/os/IBinder;

    invoke-interface {v1}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->dlp:Landroid/os/IBinder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v0

    return-object v1

    .line 34
    :cond_0
    :try_start_1
    const-string v1, "android.os.ServiceManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 35
    const-string v2, "getService"

    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 36
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 37
    const-string v2, "jmgomiddle-01"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder;

    .line 38
    if-eqz v1, :cond_3

    .line 39
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 41
    :try_start_2
    const-string v4, "com.jmgo.middleware.service.IJmGOSystemService"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 42
    const/4 v4, 0x5

    const/4 v5, 0x0

    invoke-interface {v1, v4, v2, v3, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 44
    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    .line 45
    invoke-virtual {v3}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    sput-object v1, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->dlp:Landroid/os/IBinder;

    .line 46
    sget-object v1, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->dlp:Landroid/os/IBinder;

    if-eqz v1, :cond_1

    .line 47
    sget-object v1, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->dlp:Landroid/os/IBinder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 48
    :try_start_3
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 47
    monitor-exit v0

    return-object v1

    .line 46
    :cond_1
    :try_start_4
    new-instance v1, Ljava/lang/Exception;

    const-string v4, "DLP binder null"

    invoke-direct {v1, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 43
    :cond_2
    new-instance v1, Ljava/lang/Exception;

    const-string v4, "DLP discovery unavailable"

    invoke-direct {v1, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 48
    :catchall_0
    move-exception v1

    :try_start_5
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    throw v1

    .line 38
    :cond_3
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "JMGO service absent"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 32
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v1
.end method

.method private static set(II)Z
    .locals 11

    .line 65
    const-string v0, "JMGO_LIGHT_ZERO_3792"

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 67
    const/4 v3, 0x0

    :try_start_0
    const-string v4, "com.jmgo.middleware.dlp.IJmGODlpManagerService"

    invoke-virtual {v1, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 68
    invoke-virtual {v1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 69
    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 70
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->service()Landroid/os/IBinder;

    move-result-object v4

    const/4 v5, 0x1

    invoke-interface {v4, v5, v1, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v4, :cond_0

    .line 102
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 70
    return v3

    .line 71
    :cond_0
    :try_start_1
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    .line 72
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 73
    const-string v6, " desired="

    const-string v7, " ack="

    const/16 v8, 0x6d

    if-lt p0, v8, :cond_4

    const/16 v8, 0x6f

    if-gt p0, v8, :cond_4

    .line 76
    move v8, v3

    :goto_0
    const/16 v9, 0x10

    if-ge v8, v9, :cond_3

    .line 77
    :try_start_2
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->readRgb()[I

    move-result-object v9

    add-int/lit8 v10, p0, -0x6d

    aget v9, v9, v10

    .line 78
    if-ne v9, p1, :cond_1

    .line 79
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "RGB_CONFIRMED index="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v6, " poll="

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 81
    nop

    .line 102
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 81
    return v5

    .line 83
    :cond_1
    const/16 v9, 0xf

    if-ge v8, v9, :cond_2

    .line 84
    const-wide/16 v9, 0x3c

    :try_start_3
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 87
    goto :goto_1

    .line 84
    :catch_0
    move-exception p1

    .line 85
    :try_start_4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 86
    nop

    .line 102
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 86
    return v3

    .line 76
    :cond_2
    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 90
    :cond_3
    :try_start_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "RGB_TIMEOUT index="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " requested="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v5, " actual="

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 91
    invoke-static {}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->readRgb()[I

    move-result-object v5

    add-int/lit8 v6, p0, -0x6d

    aget v5, v5, v6

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 90
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 92
    nop

    .line 102
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 92
    return v3

    .line 94
    :cond_4
    :try_start_6
    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->get(I)I

    move-result v8

    .line 95
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "SET index="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " readback="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 97
    if-ne v8, p1, :cond_5

    move v3, v5

    .line 102
    :cond_5
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 97
    return v3

    .line 98
    :catchall_0
    move-exception p1

    .line 99
    const/4 v4, 0x0

    :try_start_7
    sput-object v4, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->dlp:Landroid/os/IBinder;

    .line 100
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SET_UNAVAILABLE index="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 101
    nop

    .line 102
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 101
    return v3

    .line 102
    :catchall_1
    move-exception p0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    throw p0
.end method

.method public static uiIndex(Landroid/content/Context;I)I
    .locals 1

    .line 159
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/LaserBrightnessZero;->isActive(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p1, 0x0

    :cond_0
    return p1
.end method
