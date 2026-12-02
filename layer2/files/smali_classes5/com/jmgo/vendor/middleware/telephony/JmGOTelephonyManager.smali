.class public Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;
.super Ljava/lang/Object;
.source "JmGOTelephonyManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "JmGOTelephonyManager"

.field private static mContext:Landroid/content/Context;

.field static mInstance:Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;

.field private static mSelectableSubInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mPhoneStateListener:Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;->mInstance:Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;->mPhoneStateListener:Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;

    .line 24
    :try_start_0
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;->mSelectableSubInfos:Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    goto :goto_0

    .line 26
    :catch_0
    move-exception v0

    .line 27
    .local v0, "e":Ljava/lang/SecurityException;
    invoke-virtual {v0}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 29
    .end local v0    # "e":Ljava/lang/SecurityException;
    :goto_0
    return-void
.end method

.method public static getDataEnabled()Z
    .locals 1

    .line 63
    const/4 v0, 0x0

    .line 64
    .local v0, "enable":Z
    return v0
.end method

.method public static getDataEnabled(I)Z
    .locals 1
    .param p0, "subId"    # I

    .line 69
    const/4 v0, 0x0

    .line 71
    .local v0, "enable":Z
    return v0
.end method

.method public static getDefaultSim()I
    .locals 1

    .line 51
    const/4 v0, -0x1

    return v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 32
    sput-object p0, Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;->mContext:Landroid/content/Context;

    .line 33
    const-class v0, Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;

    monitor-enter v0

    .line 34
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;->mInstance:Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;

    if-nez v1, :cond_0

    .line 35
    new-instance v1, Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;->mInstance:Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;

    .line 36
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 37
    sget-object v0, Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;->mInstance:Lcom/jmgo/vendor/middleware/telephony/JmGOTelephonyManager;

    return-object v0

    .line 36
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static getNetworkType(I)Ljava/lang/String;
    .locals 1
    .param p0, "type"    # I

    .line 88
    const-string v0, ""

    .line 89
    .local v0, "result":Ljava/lang/String;
    return-object v0
.end method

.method public static getSimState()I
    .locals 1

    .line 75
    const/4 v0, 0x0

    return v0
.end method

.method public static getSimState(I)I
    .locals 1
    .param p0, "slotIdx"    # I

    .line 79
    const/4 v0, 0x0

    return v0
.end method

.method public static getSlotIndex(I)I
    .locals 1
    .param p0, "index"    # I

    .line 46
    const/4 v0, 0x0

    return v0
.end method

.method public static getTypeName(I)Ljava/lang/String;
    .locals 1
    .param p0, "slotIdx"    # I

    .line 84
    const-string v0, ""

    return-object v0
.end method

.method public static setDataEnabled(IZ)V
    .locals 0
    .param p0, "subId"    # I
    .param p1, "enable"    # Z

    .line 60
    return-void
.end method

.method public static setDataEnabled(Z)V
    .locals 0
    .param p0, "enable"    # Z

    .line 56
    return-void
.end method


# virtual methods
.method public setPhoneStateListener(Landroid/os/Handler;)Z
    .locals 1
    .param p1, "handler"    # Landroid/os/Handler;

    .line 42
    const/4 v0, 0x1

    return v0
.end method
