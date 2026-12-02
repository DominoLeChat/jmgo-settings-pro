.class public final Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;
.super Ljava/lang/Object;
.source "StockSettingsInterceptionGate.java"


# static fields
.field private static final COLOR_RECOVERY_WINDOW_MS:J = 0x4b0L

.field private static final SETTINGS_WINDOW_MS:J = 0xdacL

.field private static volatile lastSettingsDown:J

.field private static volatile lastVerifiedColorRecovery:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 14
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->lastSettingsDown:J

    .line 15
    sput-wide v0, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->lastVerifiedColorRecovery:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allowDismiss()Z
    .locals 4

    .line 35
    invoke-static {}, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->allowGenericStock()Z

    move-result v0

    if-nez v0, :cond_1

    sget-wide v0, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->lastVerifiedColorRecovery:J

    .line 36
    const-wide/16 v2, 0x4b0

    invoke-static {v0, v1, v2, v3}, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->recent(JJ)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 35
    :goto_1
    return v0
.end method

.method public static allowGenericStock()Z
    .locals 4

    .line 28
    sget-wide v0, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->lastSettingsDown:J

    const-wide/16 v2, 0xdac

    invoke-static {v0, v1, v2, v3}, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->recent(JJ)Z

    move-result v0

    return v0
.end method

.method public static markVerifiedColorRecovery()V
    .locals 2

    .line 32
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->lastVerifiedColorRecovery:J

    .line 33
    return-void
.end method

.method public static observe(Landroid/view/KeyEvent;)V
    .locals 2

    .line 18
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_3

    .line 19
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 20
    :cond_0
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p0

    .line 21
    const/16 v0, 0x25d

    if-eq p0, v0, :cond_1

    const/16 v0, 0xb0

    if-ne p0, v0, :cond_2

    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->lastSettingsDown:J

    .line 22
    :cond_2
    return-void

    .line 19
    :cond_3
    :goto_0
    return-void
.end method

.method private static recent(JJ)Z
    .locals 4

    .line 24
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 25
    const-wide/16 v2, 0x0

    cmp-long v2, p0, v2

    if-ltz v2, :cond_0

    cmp-long v2, v0, p0

    if-ltz v2, :cond_0

    sub-long/2addr v0, p0

    cmp-long p0, v0, p2

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static reset()V
    .locals 2

    .line 39
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->lastSettingsDown:J

    .line 40
    sput-wide v0, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->lastVerifiedColorRecovery:J

    .line 41
    return-void
.end method
