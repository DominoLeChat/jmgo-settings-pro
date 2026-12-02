.class public final Lcom/jmgo/setting/recovery/PortabilityHardwareGate;
.super Ljava/lang/Object;
.source "PortabilityHardwareGate.java"


# static fields
.field private static final FW:Ljava/lang/String; = "1.1.31.12"

.field private static final MODEL:Ljava/lang/String; = "KD11CN"

.field private static final TAG:Ljava/lang/String; = "JMGO_PORTABILITY"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allowDlpWrite(I)Z
    .locals 2

    .line 35
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->verifiedHardware()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 36
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DLP_WRITE_DENIED_UNVERIFIED_PROFILE index=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 37
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " model="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " fingerprint="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 36
    const-string v0, "JMGO_PORTABILITY"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    const/4 p0, 0x0

    return p0
.end method

.method public static allowHardwareAction(Ljava/lang/String;)Z
    .locals 2

    .line 42
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->verifiedHardware()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 43
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HARDWARE_ACTION_DENIED_UNVERIFIED_PROFILE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " model="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "JMGO_PORTABILITY"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    const/4 p0, 0x0

    return p0
.end method

.method public static summary()Ljava/lang/String;
    .locals 1

    .line 48
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->supportedDevice()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 49
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s516:Ljava/lang/String;

    goto :goto_0

    .line 50
    :cond_0
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s517:Ljava/lang/String;

    .line 48
    :goto_0
    return-object v0
.end method

.method public static supportedDevice()Z
    .locals 2

    .line 19
    const-string v0, "KD11CN"

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static verifiedHardware()Z
    .locals 1

    .line 22
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->supportedDevice()Z

    move-result v0

    return v0
.end method

.method public static verifiedNotificationBinder()Z
    .locals 3

    .line 28
    sget-object v0, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    .line 29
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->supportedDevice()Z

    move-result v1

    if-eqz v1, :cond_0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-ne v1, v2, :cond_0

    if-eqz v0, :cond_0

    .line 30
    const-string v1, "/KD11CN:14/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 31
    const-string v1, "/1.1.31.12:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 29
    :goto_0
    return v0
.end method
