.class public final Lcom/jmgo/setting/recovery/N5SUMHardwareProfile;
.super Ljava/lang/Object;
.source "N5SUMHardwareProfile.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static memcValidated(Landroid/content/Context;)Z
    .locals 1

    .line 8
    if-eqz p0, :cond_0

    const-string p0, "KD11CN"

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
