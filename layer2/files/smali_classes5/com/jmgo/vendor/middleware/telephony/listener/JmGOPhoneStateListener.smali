.class public Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;
.super Ljava/lang/Object;
.source "JmGOPhoneStateListener.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "JmGOPhoneStateListener"

.field private static volatile mPhoneStateListener:Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;->mPhoneStateListener:Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 20
    sget-object v0, Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;->mPhoneStateListener:Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;

    if-nez v0, :cond_1

    .line 21
    const-class v0, Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;

    monitor-enter v0

    .line 22
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;->mPhoneStateListener:Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;

    if-nez v1, :cond_0

    .line 23
    new-instance v1, Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;->mPhoneStateListener:Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;

    .line 25
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 27
    :cond_1
    :goto_0
    sget-object v0, Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;->mPhoneStateListener:Lcom/jmgo/vendor/middleware/telephony/listener/JmGOPhoneStateListener;

    return-object v0
.end method

.method private isEmpty()Z
    .locals 1

    .line 40
    const/4 v0, 0x1

    return v0
.end method

.method private removeOutDateHandler()V
    .locals 0

    .line 34
    return-void
.end method


# virtual methods
.method public attachHandler(Landroid/os/Handler;)V
    .locals 0
    .param p1, "handler"    # Landroid/os/Handler;

    .line 31
    return-void
.end method

.method public releaseHandler()V
    .locals 0

    .line 37
    return-void
.end method

.method public sendMsg(II)V
    .locals 0
    .param p1, "source"    # I
    .param p2, "what"    # I

    .line 44
    return-void
.end method

.method public sendMsg(Landroid/os/Bundle;)V
    .locals 0
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 48
    return-void
.end method
