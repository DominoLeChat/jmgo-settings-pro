.class public final Lcom/jmgo/setting/recovery/LaserIdleModePolicy;
.super Ljava/lang/Object;
.source "LaserIdleModePolicy.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static protectedReason(Ljava/lang/String;IZ)Ljava/lang/String;
    .locals 3

    .line 9
    const-string v0, "SOURCE_UNKNOWN"

    if-nez p0, :cond_0

    return-object v0

    .line 10
    :cond_0
    const-string v1, "HDMI"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "IDLE_ALLOWED"

    if-nez v1, :cond_4

    const-string v1, "HDMI2"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 15
    :cond_1
    const-string p1, "STORAGE"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return-object v0

    .line 16
    :cond_2
    if-eqz p2, :cond_3

    const-string p0, "ANDROID_GAME"

    return-object p0

    .line 17
    :cond_3
    return-object v2

    .line 11
    :cond_4
    :goto_0
    const/4 p0, 0x1

    if-ne p1, p0, :cond_5

    const-string p0, "HDMI_SIGNAL"

    return-object p0

    .line 12
    :cond_5
    if-nez p1, :cond_6

    return-object v2

    .line 13
    :cond_6
    return-object v0
.end method
