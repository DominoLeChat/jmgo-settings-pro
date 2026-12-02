.class public final Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher;
.super Ljava/lang/Object;
.source "AirMouseSystemApiLauncher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;
    }
.end annotation


# static fields
.field private static final BINARY:Ljava/lang/String; = "libjmgo_airmouse_inputd.so"

.field private static final SERVICE:Ljava/lang/String; = "com.jmgo.systemapi.SettingService"

.field private static final SYSTEM_API:Ljava/lang/String; = "com.jmgo.systemapi"

.field private static final TAG:Ljava/lang/String; = "JMGO_V83_NATIVE_BOOT"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static launch(Landroid/content/Context;Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;)V
    .locals 6

    .line 27
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 28
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v2, "libjmgo_airmouse_inputd.so"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 31
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    const-string v3, "JMGO_V83_NATIVE_BOOT"

    const/4 v4, 0x0

    if-eqz v2, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->canExecute()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 32
    const-string v0, "/data/app/[^ ]+/lib/(arm64|arm64-v8a)/libjmgo_airmouse_inputd\\.so"

    invoke-virtual {v1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 36
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 37
    const/16 v2, 0x2710

    if-lt v0, v2, :cond_3

    const v2, 0xf423f

    if-le v0, v2, :cond_1

    goto :goto_1

    .line 38
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " --allow-uid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 39
    new-instance v1, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;

    invoke-direct {v1, v0, p0, p1}, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$1;-><init>(Ljava/lang/String;Landroid/content/Context;Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;)V

    .line 63
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 64
    const-string v2, "com.jmgo.systemapi"

    const-string v5, "com.jmgo.systemapi.SettingService"

    invoke-virtual {v0, v2, v5}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 65
    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p0

    if-nez p0, :cond_2

    .line 66
    const-string p0, "OEM_SERVICE_BIND_REJECTED"

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    invoke-interface {p1, v4}, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;->completed(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    :cond_2
    goto :goto_0

    .line 69
    :catchall_0
    move-exception p0

    .line 70
    const-string v0, "OEM_SERVICE_UNAVAILABLE"

    invoke-static {v3, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-interface {p1, v4}, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;->completed(Z)V

    .line 72
    :goto_0
    return-void

    .line 37
    :cond_3
    :goto_1
    invoke-interface {p1, v4}, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;->completed(Z)V

    return-void

    .line 33
    :cond_4
    :goto_2
    const-string p0, "NATIVE_EXECUTABLE_NOT_AVAILABLE"

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    invoke-interface {p1, v4}, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;->completed(Z)V

    return-void
.end method
