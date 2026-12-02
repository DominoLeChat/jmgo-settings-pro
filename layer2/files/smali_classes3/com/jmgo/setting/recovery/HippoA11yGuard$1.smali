.class Lcom/jmgo/setting/recovery/HippoA11yGuard$1;
.super Ljava/lang/Object;
.source "HippoA11yGuard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/HippoA11yGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Landroid/content/Context;)V
    .locals 2

    .line 54
    const-string v0, "JmgoHippoGuard"

    invoke-static {}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$000()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$100()Landroid/content/Context;

    move-result-object v1

    if-eq v1, p0, :cond_0

    goto :goto_2

    .line 56
    :cond_0
    nop

    .line 57
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "enabled_accessibility_services"

    .line 56
    invoke-static {p0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 58
    if-nez p0, :cond_1

    .line 59
    const-string p0, "HIPPO_DISABLE_READBACK_UNAVAILABLE"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 60
    :cond_1
    const-string v1, "com.jmgo.hippo/com.jmgo.middleware.service.JmgoKeyAccessibilityService"

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$200(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 61
    const-string p0, "HIPPO_DISABLE_UNCONFIRMED service_still_enabled"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 63
    :cond_2
    const-string p0, "HIPPO_DISABLE_CONFIRMED service_absent"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    :goto_0
    goto :goto_1

    .line 65
    :catchall_0
    move-exception p0

    .line 66
    const-string v1, "HIPPO_DISABLE_READBACK_ERROR"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 68
    :goto_1
    return-void

    .line 54
    :cond_3
    :goto_2
    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 30
    const-string v0, "JmgoHippoGuard"

    invoke-static {}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$000()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$100()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 35
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$100()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "jarvis_hippo_key_override"

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 36
    invoke-static {}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$100()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->mayManageHippo(Landroid/content/Context;I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 37
    invoke-static {}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$100()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "enabled_accessibility_services"

    invoke-static {v2, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 39
    if-eqz v2, :cond_2

    const-string v3, "com.jmgo.hippo/com.jmgo.middleware.service.JmgoKeyAccessibilityService"

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$200(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 44
    invoke-static {}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$100()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->requestHippoDisable(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 45
    const-string v1, "HIPPO_DISABLE_SKIP_OR_FAILED"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 47
    :cond_1
    invoke-static {}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$308()I

    .line 48
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HIPPO_AUTO_DISABLE_REQUEST targeted=com.jmgo.hippo opt="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " attempt="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 49
    invoke-static {}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$300()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 48
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    invoke-static {}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$100()Landroid/content/Context;

    move-result-object v1

    .line 53
    invoke-static {}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$400()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/jmgo/setting/recovery/HippoA11yGuard$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1}, Lcom/jmgo/setting/recovery/HippoA11yGuard$1$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    const-wide/16 v4, 0x3e8

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    :cond_2
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v1

    const-string v2, "Periodic Hippo gate failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 73
    :goto_1
    invoke-static {}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$000()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/jmgo/setting/recovery/HippoA11yGuard;->access$400()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1388

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 74
    :cond_3
    return-void

    .line 30
    :cond_4
    :goto_2
    return-void
.end method
