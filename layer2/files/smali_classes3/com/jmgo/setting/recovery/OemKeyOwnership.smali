.class public final Lcom/jmgo/setting/recovery/OemKeyOwnership;
.super Ljava/lang/Object;
.source "OemKeyOwnership.java"


# static fields
.field private static final ACTION:Ljava/lang/String; = "action.jmgo.request.accessibility.service"

.field public static final HIPPO:Ljava/lang/String; = "com.jmgo.hippo/com.jmgo.middleware.service.JmgoKeyAccessibilityService"

.field private static final MAIN:Landroid/os/Handler;

.field private static final PREF:Ljava/lang/String; = "jmgo_portability_owner_v3803"

.field public static final PTZ:Ljava/lang/String; = "com.jmgo.ptz/com.jmgo.ptz.accessibility.PTZKeyAccessibilityService"

.field private static final TAG:Ljava/lang/String; = "JMGO_PORT_KEYS"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/OemKeyOwnership;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static active(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4

    .line 29
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "enabled_accessibility_services"

    invoke-static {p0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 31
    if-nez p0, :cond_0

    return v0

    .line 32
    :cond_0
    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 33
    :cond_2
    goto :goto_1

    :catchall_0
    move-exception p0

    const-string p1, "JMGO_PORT_KEYS"

    const-string v1, "A11Y_READ_FAILED"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 34
    :goto_1
    return v0
.end method

.method public static approveFromUser(Landroid/content/Context;)Z
    .locals 5

    .line 47
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->verifiedHardware()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 48
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 49
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "user_consent"

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 50
    const-string v3, "suspend_hippo"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 51
    const-string v2, "hippo_initial"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "com.jmgo.hippo/com.jmgo.middleware.service.JmgoKeyAccessibilityService"

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->active(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 52
    :cond_1
    const-string v2, "ptz_initial"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "com.jmgo.ptz/com.jmgo.ptz.accessibility.PTZKeyAccessibilityService"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->active(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    invoke-interface {v1, v2, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 53
    :cond_2
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    return p0
.end method

.method public static approvePtzBinding(Landroid/content/Context;)Z
    .locals 4

    .line 57
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->verifiedHardware()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 58
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 59
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "ptz_binding_allowed"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 60
    const-string v2, "ptz_initial"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "com.jmgo.ptz/com.jmgo.ptz.accessibility.PTZKeyAccessibilityService"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->active(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    invoke-interface {v1, v2, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 61
    :cond_1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    return p0
.end method

.method public static canManagePtz(Landroid/content/Context;)Z
    .locals 2

    .line 64
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->verifiedHardware()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 65
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "ptz_binding_allowed"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 64
    :goto_0
    return v1
.end method

.method public static diagnostic(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    .line 144
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 145
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s454:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "com.jmgo.hippo/com.jmgo.middleware.service.JmgoKeyAccessibilityService"

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->active(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s455:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s456:Ljava/lang/String;

    if-eqz v2, :cond_0

    move-object v2, v3

    goto :goto_0

    :cond_0
    move-object v2, v4

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", PTZ "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 146
    const-string v2, "com.jmgo.ptz/com.jmgo.ptz.accessibility.PTZKeyAccessibilityService"

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->active(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v3, v4

    :goto_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s457:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 147
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->userConsented(Landroid/content/Context;)Z

    move-result p0

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s458:Ljava/lang/String;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s459:Ljava/lang/String;

    if-eqz p0, :cond_2

    move-object p0, v2

    goto :goto_2

    :cond_2
    move-object p0, v3

    :goto_2
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s460:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 148
    const-string v1, "hippo_managed"

    const/4 v4, 0x0

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_4

    .line 149
    const-string v1, "ptz_managed"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_3

    :cond_3
    move-object v2, v3

    goto :goto_4

    :cond_4
    :goto_3
    nop

    :goto_4
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 145
    return-object p0
.end method

.method public static hippoPresent(Landroid/content/Context;)Z
    .locals 1

    .line 36
    const-string v0, "com.jmgo.hippo/com.jmgo.middleware.service.JmgoKeyAccessibilityService"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->active(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$restore$0(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 116
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->active(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    .line 117
    const-string v1, "JMGO_PORT_KEYS"

    if-eqz v0, :cond_0

    .line 118
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 119
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "OEM_RESTORED "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 121
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "OEM_RESTORE_UNCONFIRMED "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    :goto_0
    return-void
.end method

.method private static mark(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 83
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 85
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 86
    invoke-interface {v0, p2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0, p3}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->active(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    invoke-interface {v1, p2, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 87
    :cond_0
    const/4 p0, 0x1

    invoke-interface {v1, p1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 88
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    return p0
.end method

.method public static mayManageHippo(Landroid/content/Context;I)Z
    .locals 2

    .line 42
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->verifiedHardware()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 43
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "suspend_hippo"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->userConsented(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 42
    :cond_2
    :goto_0
    return v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 25
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_portability_owner_v3803"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static ptzPresent(Landroid/content/Context;)Z
    .locals 1

    .line 37
    const-string v0, "com.jmgo.ptz/com.jmgo.ptz.accessibility.PTZKeyAccessibilityService"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->active(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static requestHippoDisable(Landroid/content/Context;)Z
    .locals 4

    .line 91
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "jarvis_hippo_key_override"

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 92
    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->mayManageHippo(Landroid/content/Context;I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 93
    :cond_0
    const-string v0, "com.jmgo.hippo/com.jmgo.middleware.service.JmgoKeyAccessibilityService"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->active(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    return v1

    .line 94
    :cond_1
    const-string v2, "hippo_managed"

    const-string v3, "hippo_initial"

    invoke-static {p0, v2, v3, v0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->mark(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 95
    :cond_2
    invoke-static {p0, v0, v1}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->send(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static requestPtzDisable(Landroid/content/Context;)Z
    .locals 4

    .line 98
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->canManagePtz(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 99
    :cond_0
    const-string v0, "com.jmgo.ptz/com.jmgo.ptz.accessibility.PTZKeyAccessibilityService"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->active(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 p0, 0x1

    return p0

    .line 100
    :cond_1
    const-string v2, "ptz_managed"

    const-string v3, "ptz_initial"

    invoke-static {p0, v2, v3, v0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->mark(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 101
    :cond_2
    invoke-static {p0, v0, v1}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->send(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static restore(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .line 105
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 106
    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_0

    return v3

    .line 108
    :cond_0
    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-nez p2, :cond_1

    .line 109
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    return p0

    .line 111
    :cond_1
    invoke-static {p0, p3}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->active(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 112
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    return p0

    .line 113
    :cond_2
    invoke-static {p0, p3, v3}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->send(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p2

    if-nez p2, :cond_3

    return v1

    .line 115
    :cond_3
    sget-object p2, Lcom/jmgo/setting/recovery/OemKeyOwnership;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/jmgo/setting/recovery/OemKeyOwnership$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p3, p1}, Lcom/jmgo/setting/recovery/OemKeyOwnership$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p0, 0x4b0

    invoke-virtual {p2, v0, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 124
    return v3
.end method

.method public static restoreFromUser(Landroid/content/Context;)V
    .locals 3

    .line 138
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "suspend_hippo"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 139
    const-string v1, "ptz_binding_allowed"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 140
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->restorePtz(Landroid/content/Context;)Z

    .line 141
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->restoreHippo(Landroid/content/Context;)Z

    .line 142
    return-void
.end method

.method public static restoreHippo(Landroid/content/Context;)Z
    .locals 3

    .line 127
    const-string v0, "hippo_initial"

    const-string v1, "com.jmgo.hippo/com.jmgo.middleware.service.JmgoKeyAccessibilityService"

    const-string v2, "hippo_managed"

    invoke-static {p0, v2, v0, v1}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->restore(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static restorePtz(Landroid/content/Context;)Z
    .locals 3

    .line 130
    const-string v0, "ptz_initial"

    const-string v1, "com.jmgo.ptz/com.jmgo.ptz.accessibility.PTZKeyAccessibilityService"

    const-string v2, "ptz_managed"

    invoke-static {p0, v2, v0, v1}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->restore(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static send(Landroid/content/Context;Ljava/lang/String;Z)Z
    .locals 4

    .line 68
    const-string v0, "JMGO_PORT_KEYS"

    const-string v1, "OEM_KEY_BROADCAST"

    invoke-static {v1}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->allowHardwareAction(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 70
    :cond_0
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v3, "action.jmgo.request.accessibility.service"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 71
    const-string v3, "com.jmgo.hippo"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 72
    const-string v3, "compontentNameStr"

    invoke-virtual {v1, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 73
    const-string v3, "enabled"

    invoke-virtual {v1, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 74
    invoke-virtual {p0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 75
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OEM_SERVICE_REQUEST component="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " enabled="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    const/4 p0, 0x1

    return p0

    .line 77
    :catchall_0
    move-exception p0

    .line 78
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OEM_SERVICE_REQUEST_FAILED component="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 79
    return v2
.end method

.method public static userConsented(Landroid/content/Context;)Z
    .locals 2

    .line 39
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "user_consent"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method
