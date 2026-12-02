.class public final Lcom/jmgo/setting/recovery/OtaGuardController;
.super Ljava/lang/Object;
.source "OtaGuardController.java"


# static fields
.field static final IO:Ljava/util/concurrent/ExecutorService;

.field static final PREF:Ljava/lang/String; = "settingsplus_ota_guard"

.field static final TAG:Ljava/lang/String; = "SettingsPlusOtaGuard"

.field static final WANT:Ljava/lang/String; = "requested"

.field static final busy:Ljava/util/concurrent/atomic/AtomicBoolean;

.field static volatile message:Ljava/lang/String;

.field static volatile observed:Ljava/lang/String;

.field static final reading:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/OtaGuardController;->IO:Ljava/util/concurrent/ExecutorService;

    .line 13
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/OtaGuardController;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 14
    const-string v0, ""

    sput-object v0, Lcom/jmgo/setting/recovery/OtaGuardController;->message:Ljava/lang/String;

    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/OtaGuardController;->observed:Ljava/lang/String;

    .line 15
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/OtaGuardController;->reading:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static apply(Landroid/content/Context;ZZLjava/lang/Runnable;)Z
    .locals 2

    .line 75
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OtaGuardController;->supported(Landroid/content/Context;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    sget-object p2, Lcom/jmgo/setting/recovery/OtaGuardController;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_1

    .line 76
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    move-object p0, p2

    .line 77
    :goto_0
    nop

    .line 78
    const-string p2, "working"

    sput-object p2, Lcom/jmgo/setting/recovery/OtaGuardController;->message:Ljava/lang/String;

    .line 79
    sget-object p2, Lcom/jmgo/setting/recovery/OtaGuardController;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/jmgo/setting/recovery/OtaGuardController$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p0, p3}, Lcom/jmgo/setting/recovery/OtaGuardController$$ExternalSyntheticLambda0;-><init>(ZLandroid/content/Context;Ljava/lang/Runnable;)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 99
    return v1

    .line 75
    :cond_2
    :goto_1
    return v0
.end method

.method static synthetic lambda$apply$1(ZLandroid/content/Context;Ljava/lang/Runnable;)V
    .locals 4

    .line 82
    const-string v0, "SettingsPlusOtaGuard"

    const-string v1, "requested"

    const/4 v2, 0x0

    if-nez p0, :cond_0

    :try_start_0
    invoke-static {p1}, Lcom/jmgo/setting/recovery/OtaGuardController;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 83
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/OtaGuardController;->read()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/OtaGuardPolicy;->verified(ZLjava/lang/String;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v3, :cond_1

    .line 84
    :try_start_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OtaGuardController;->writeDirect(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    :try_start_2
    const-string v3, "Direct property write unavailable"

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    :goto_0
    invoke-static {}, Lcom/jmgo/setting/recovery/OtaGuardController;->read()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/OtaGuardPolicy;->verified(ZLjava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/OtaGuardController;->writeOem(Landroid/content/Context;Z)V

    .line 87
    :cond_1
    invoke-static {}, Lcom/jmgo/setting/recovery/OtaGuardController;->read()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/OtaGuardPolicy;->verified(ZLjava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 88
    invoke-static {p1}, Lcom/jmgo/setting/recovery/OtaGuardController;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 89
    const-string p0, "verified"

    sput-object p0, Lcom/jmgo/setting/recovery/OtaGuardController;->message:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 94
    invoke-static {}, Lcom/jmgo/setting/recovery/OtaGuardController;->read()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/jmgo/setting/recovery/OtaGuardController;->observed:Ljava/lang/String;

    .line 95
    sget-object p0, Lcom/jmgo/setting/recovery/OtaGuardController;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 96
    if-eqz p2, :cond_4

    goto :goto_1

    .line 88
    :cond_2
    :try_start_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Preference write failed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 87
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Property readback mismatch"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 90
    :catchall_1
    move-exception p0

    .line 91
    :try_start_4
    const-string p1, "failed"

    sput-object p1, Lcom/jmgo/setting/recovery/OtaGuardController;->message:Ljava/lang/String;

    .line 92
    const-string p1, "OTA flag not confirmed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 94
    invoke-static {}, Lcom/jmgo/setting/recovery/OtaGuardController;->read()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/jmgo/setting/recovery/OtaGuardController;->observed:Ljava/lang/String;

    .line 95
    sget-object p0, Lcom/jmgo/setting/recovery/OtaGuardController;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 96
    if-eqz p2, :cond_4

    :goto_1
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 98
    :cond_4
    return-void

    .line 94
    :catchall_2
    move-exception p0

    invoke-static {}, Lcom/jmgo/setting/recovery/OtaGuardController;->read()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/jmgo/setting/recovery/OtaGuardController;->observed:Ljava/lang/String;

    .line 95
    sget-object p1, Lcom/jmgo/setting/recovery/OtaGuardController;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 96
    if-eqz p2, :cond_5

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 97
    :cond_5
    throw p0
.end method

.method static synthetic lambda$observe$0()V
    .locals 3

    .line 18
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/OtaGuardController;->read()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/jmgo/setting/recovery/OtaGuardController;->observed:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v1, Lcom/jmgo/setting/recovery/OtaGuardController;->reading:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :catchall_0
    move-exception v1

    sget-object v2, Lcom/jmgo/setting/recovery/OtaGuardController;->reading:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v1
.end method

.method static observe()V
    .locals 3

    .line 17
    sget-object v0, Lcom/jmgo/setting/recovery/OtaGuardController;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/jmgo/setting/recovery/OtaGuardController;->reading:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 18
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/OtaGuardController;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/jmgo/setting/recovery/OtaGuardController$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/jmgo/setting/recovery/OtaGuardController$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 19
    return-void

    .line 17
    :cond_1
    :goto_0
    return-void
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 21
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    .line 22
    :cond_0
    const-string v0, "settingsplus_ota_guard"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static read()Ljava/lang/String;
    .locals 10

    .line 33
    const-string v0, ""

    const-string v1, "jmgo.update.ota.enable"

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_0
    const-string v4, "android.os.SystemProperties"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "get"

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    const/4 v9, 0x0

    aput-object v8, v7, v9

    aput-object v8, v7, v2

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v1, v5, v9

    aput-object v0, v5, v2

    .line 34
    invoke-virtual {v4, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    return-object v4

    .line 35
    :catchall_0
    move-exception v4

    .line 37
    nop

    .line 39
    :try_start_1
    new-instance v4, Ljava/lang/ProcessBuilder;

    const-string v5, "/system/bin/getprop"

    filled-new-array {v5, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 40
    :try_start_2
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x1

    invoke-virtual {v1, v4, v5, v2}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Ljava/lang/Process;->exitValue()I

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    .line 41
    :cond_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 42
    :try_start_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    .line 43
    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 44
    :goto_0
    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 46
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 43
    :cond_2
    return-object v0

    .line 41
    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v2

    :try_start_6
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 46
    :cond_3
    :goto_2
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 40
    :cond_4
    return-object v3

    .line 46
    :catchall_3
    move-exception v0

    move-object v3, v1

    goto :goto_3

    .line 45
    :catch_0
    move-exception v0

    goto :goto_4

    .line 46
    :catchall_4
    move-exception v0

    :goto_3
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    :cond_5
    throw v0

    .line 45
    :catch_1
    move-exception v0

    move-object v1, v3

    .line 46
    :goto_4
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 45
    :cond_6
    return-object v3
.end method

.method static requested(Landroid/content/Context;)Z
    .locals 2

    .line 24
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OtaGuardController;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "requested"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static supported(Landroid/content/Context;)Z
    .locals 2

    .line 27
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v1, "com.jmgo.update"

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 28
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static {v1, p0}, Lcom/jmgo/setting/recovery/OtaGuardPolicy;->supported(Ljava/lang/String;I)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 29
    :catch_0
    move-exception p0

    return v0
.end method

.method private static writeDirect(Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "set"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 51
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OtaGuardPolicy;->value(Z)Ljava/lang/String;

    move-result-object p0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "jmgo.update.ota.enable"

    aput-object v2, v1, v4

    aput-object p0, v1, v5

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    return-void
.end method

.method private static writeOem(Landroid/content/Context;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 55
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 56
    new-instance v2, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 57
    new-instance v3, Lcom/jmgo/setting/recovery/OtaGuardController$1;

    invoke-direct {v3, v2, v0}, Lcom/jmgo/setting/recovery/OtaGuardController$1;-><init>(Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/concurrent/CountDownLatch;)V

    .line 63
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    const-string v5, "com.jmgo.systemapi"

    const-string v6, "com.jmgo.systemapi.SettingService"

    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    .line 64
    invoke-virtual {p0, v4, v3, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 66
    :try_start_0
    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x3

    invoke-virtual {v0, v5, v6, v4}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 67
    const-string v0, "com.jmgo.systemapi.ISettings$Stub"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v4, "asInterface"

    new-array v5, v1, [Ljava/lang/Class;

    const-class v6, Landroid/os/IBinder;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    .line 68
    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    new-array v4, v1, [Ljava/lang/Object;

    aput-object v2, v4, v7

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 70
    const-string v2, "com.jmgo.systemapi.ISettings"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v4, "execCommand"

    new-array v5, v1, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v7

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/system/bin/setprop jmgo.update.ota.enable "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 71
    invoke-static {p1}, Lcom/jmgo/setting/recovery/OtaGuardPolicy;->value(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v7

    invoke-virtual {v2, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    :try_start_1
    invoke-virtual {p0, v3}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 73
    :goto_0
    return-void

    .line 66
    :cond_0
    :try_start_2
    new-instance p1, Ljava/util/concurrent/TimeoutException;

    const-string v0, "OEM service connection"

    invoke-direct {p1, v0}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 72
    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {p0, v3}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    :goto_1
    throw p1

    .line 64
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "OEM service unavailable"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
