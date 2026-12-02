.class public final Lcom/jmgo/setting/recovery/SoundDefaultsBridge;
.super Ljava/lang/Object;
.source "SoundDefaultsBridge.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "JMGO_SOUND_DEFAULTS_3778"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static reset(Landroid/content/Context;)Z
    .locals 3

    .line 14
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 16
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DurableAiAudio;->resetAi(Landroid/content/Context;)Z

    move-result v1

    .line 17
    const-string v2, "JMGO_SOUND_DEFAULTS_3778"

    if-nez v1, :cond_1

    const-string p0, "RESET_STOPPED_AI_FAILED"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 18
    :cond_1
    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->setEnabled(Landroid/content/Context;Z)Z

    move-result v1

    .line 19
    if-nez v1, :cond_2

    const-string p0, "RESET_STOPPED_AVC_FAILED"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 20
    :cond_2
    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->setPresenceEnabled(Landroid/content/Context;Z)Z

    move-result v1

    .line 21
    if-nez v1, :cond_3

    const-string p0, "RESET_STOPPED_SPEECH_EQ_FAILED"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 22
    :cond_3
    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->setEnabled(Landroid/content/Context;Z)Z

    move-result v1

    .line 23
    if-nez v1, :cond_4

    const-string p0, "RESET_STOPPED_LEGACY_NIGHT_FAILED"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 24
    :cond_4
    filled-new-array {v0, v0, v0, v0, v0}, [I

    move-result-object v1

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/SoundEqEngine;->update(Landroid/content/Context;[I)Z

    move-result v1

    .line 25
    if-nez v1, :cond_5

    const-string p0, "RESET_STOPPED_EQ_FAILED"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 26
    :cond_5
    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SoundEqEngine;->factory(Landroid/content/Context;I)Z

    move-result v1

    .line 27
    if-nez v1, :cond_6

    const-string p0, "RESET_STOPPED_OEM_STANDARD_FAILED"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 28
    :cond_6
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeBridge;->resetToDefault(Landroid/content/Context;)Z

    move-result p0

    .line 29
    if-nez p0, :cond_7

    const-string p0, "RESET_STOPPED_FINE_FAILED"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 30
    :cond_7
    const-string p0, "RESET_COMPLETE ai=off avc=off voiceEq=off dynamicNight=off eq=0 factory=standard fine=off"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    const/4 p0, 0x1

    return p0
.end method
