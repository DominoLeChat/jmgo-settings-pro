.class public final Lcom/jmgo/setting/recovery/N3GithubUpdater;
.super Ljava/lang/Object;
.source "N3GithubUpdater.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;
    }
.end annotation


# static fields
.field private static final AUTHORITY:Ljava/lang/String; = "com.jmgo.setting.clone.n3updates"

.field private static final BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final FALLBACK:Ljava/lang/String; = "https://raw.githubusercontent.com/Adrena1ine-ai/JMGO-N5S-Ultra-Max-Remote/main/n5sum-update.json"

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX_BYTES:J = 0x55d4a80L

.field private static final PKG:Ljava/lang/String; = "com.jmgo.setting.clone"

.field private static final RELEASE_PREFIX:Ljava/lang/String; = "https://github.com/Adrena1ine-ai/JMGO-N5S-Ultra-Max-Remote/releases/download/"

.field private static final TAG:Ljava/lang/String; = "JMGO_N5SUM_UPDATER"

.field private static volatile pendingRelease:Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;

.field private static volatile readyApk:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 50
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->MAIN:Landroid/os/Handler;

    .line 51
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Landroid/view/View;)V
    .locals 7

    .line 117
    const-string v0, "JMGO_N5SUM_UPDATER"

    :try_start_0
    const-string v1, "n3_check_updates"

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 118
    if-nez v1, :cond_0

    .line 119
    const-string p0, "UPDATE_MENU_ITEM_NOT_FOUND"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    return-void

    .line 122
    :cond_0
    const-string v2, "kotlin.jvm.functions.Function1"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 123
    const-string v3, "kotlin.Unit"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "INSTANCE"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 124
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 125
    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v5

    new-instance v6, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda7;

    invoke-direct {v6, v1, p0, v3}, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda7;-><init>(Landroid/view/View;Landroid/content/Context;Ljava/lang/Object;)V

    invoke-static {v4, v5, v6}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    .line 147
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "setOnClickAction"

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    const-string p0, "UPDATER_ATTACHED_SYSTEM_ROOT"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 151
    goto :goto_0

    .line 149
    :catchall_0
    move-exception p0

    .line 150
    const-string v1, "UPDATER_ATTACH_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 152
    :goto_0
    return-void
.end method

.method public static attachSystemPage(Landroid/view/View;)V
    .locals 10

    .line 66
    const-string v0, "JMGO_N5SUM_UPDATER"

    :try_start_0
    instance-of v1, p0, Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    .line 67
    const-string p0, "UPDATER_SYSTEM_PAGE_ROOT_INVALID"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    return-void

    .line 70
    :cond_0
    move-object v1, p0

    check-cast v1, Landroid/widget/LinearLayout;

    .line 71
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 72
    const-string v2, "com.jmgo.setting.widget.ConfigItem"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 73
    const-string v3, "kotlin.jvm.functions.Function1"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 74
    const-string v4, "kotlin.Unit"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "INSTANCE"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 75
    const-class v6, Landroid/content/Context;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    .line 76
    const-string v7, "n3_check_updates"

    invoke-virtual {v6, v7}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 77
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v7

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v8

    new-instance v9, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda0;

    invoke-direct {v9, p0, v6, v4}, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Landroid/view/View;Ljava/lang/Object;)V

    invoke-static {v7, v8, v9}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    .line 89
    const-string v4, "buildButton"

    const-class v7, Ljava/lang/String;

    const-class v8, Ljava/lang/String;

    const-class v9, Ljava/lang/String;

    filled-new-array {v7, v8, v9, v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const-string v4, "button"

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s277:Ljava/lang/String;

    filled-new-array {v4, v7, v5, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 90
    invoke-virtual {v3, v6, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    const-string p0, "com.jmgo.setting.utils.ViewExtKt"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 92
    const-string v3, "addConfigItem"

    const-class v4, Landroid/widget/LinearLayout;

    filled-new-array {v4, v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    filled-new-array {v1, v6}, [Ljava/lang/Object;

    move-result-object v2

    .line 93
    invoke-virtual {p0, v5, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "UPDATER_SYSTEM_PAGE_ROW_ADDED at="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    goto :goto_0

    .line 96
    :catchall_0
    move-exception p0

    .line 97
    const-string v1, "UPDATER_SYSTEM_PAGE_INSERT_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 99
    :goto_0
    return-void
.end method

.method private static checkForUpdate(Landroid/content/Context;Landroid/view/View;)V
    .locals 3

    .line 167
    sget-object v0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 168
    :cond_0
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s278:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->status(Landroid/view/View;Ljava/lang/String;)V

    .line 169
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda6;-><init>(Landroid/content/Context;Landroid/view/View;)V

    const-string p0, "jmgo-update-check"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 196
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 197
    return-void
.end method

.method private static downloadAndInstall(Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;)V
    .locals 3

    .line 256
    sget-object v0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 257
    :cond_0
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s279:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->status(Landroid/view/View;Ljava/lang/String;)V

    .line 258
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p2, p1}, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda5;-><init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;Landroid/view/View;)V

    const-string p0, "jmgo-update-download"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 306
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 307
    return-void
.end method

.method private static fetchRelease()Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 215
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 216
    const-string v1, "KD11CN"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "JMGO_N5SUM_UPDATER"

    if-eqz v2, :cond_7

    .line 220
    new-instance v0, Lorg/json/JSONObject;

    new-instance v2, Ljava/net/URL;

    const-string v4, "https://raw.githubusercontent.com/Adrena1ine-ai/JMGO-N5S-Ultra-Max-Remote/main/n5sum-update.json"

    invoke-direct {v2, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    const v4, 0x1d4c0

    invoke-static {v2, v4}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->readText(Ljava/net/URL;I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 221
    const-string v2, "channel"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "n5sum"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 222
    const-string v2, "model"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 223
    const-string v1, "package"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.jmgo.setting.clone"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 227
    const-string v1, "tag"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 228
    nop

    .line 229
    const-string v1, "^n5sum-v[0-9]+(?:\\.[0-9]+)*-code([0-9]{4,8})$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 230
    invoke-virtual {v1, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 231
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 232
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 233
    const-string v1, "versionCode"

    const/4 v5, -0x1

    invoke-virtual {v0, v1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v3, :cond_4

    .line 235
    const-string v1, "download_url"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 236
    const-string v1, "sha256"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 237
    const-string v6, "size"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v7

    .line 238
    const-wide/32 v9, 0xf4240

    cmp-long v6, v7, v9

    if-ltz v6, :cond_3

    const-wide/32 v9, 0x55d4a80

    cmp-long v6, v7, v9

    if-gtz v6, :cond_3

    .line 240
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "https://github.com/Adrena1ine-ai/JMGO-N5S-Ultra-Max-Remote/releases/download/"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, "/"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 241
    const/16 v6, 0x2f

    invoke-virtual {v5, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    add-int/2addr v6, v2

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const-string v6, "JMGO_N5SUM_REMOTE_"

    invoke-virtual {v2, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 242
    const-string v2, ".apk"

    invoke-virtual {v5, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 245
    const-string v2, "^[a-fA-F0-9]{64}$"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 249
    const-string v2, "versionName"

    const-string v6, ""

    invoke-virtual {v0, v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 250
    const-string v2, "^JMGO Settings\\+ v1(?:\\.[0-9]{1,2})? beta$"

    invoke-virtual {v0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s280:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    goto :goto_0

    .line 250
    :cond_0
    move-object v9, v0

    .line 252
    :goto_0
    new-instance v0, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    return-object v0

    .line 246
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s281:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 243
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s282:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 239
    :cond_3
    new-instance v0, Ljava/lang/Exception;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s283:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 234
    :cond_4
    new-instance v0, Ljava/lang/Exception;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s284:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 231
    :cond_5
    new-instance v0, Ljava/lang/Exception;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s285:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 224
    :cond_6
    const-string v0, "N5SUM_RELEASE_MODEL_OR_PACKAGE_REJECT"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    new-instance v0, Ljava/lang/Exception;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s286:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 217
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "N5SUM_MODEL_REJECT actual="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    new-instance v0, Ljava/lang/Exception;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s287:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic lambda$attach$1(Landroid/view/View;Landroid/content/Context;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 127
    const-string v0, "invoke"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 129
    :try_start_0
    sget-object p3, Lcom/jmgo/setting/recovery/N3GithubUpdater;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p3

    if-eqz p3, :cond_0

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s288:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->status(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_0

    .line 130
    :cond_0
    sget-object p3, Lcom/jmgo/setting/recovery/N3GithubUpdater;->readyApk:Ljava/io/File;

    if-eqz p3, :cond_1

    sget-object p3, Lcom/jmgo/setting/recovery/N3GithubUpdater;->readyApk:Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->isFile()Z

    move-result p3

    if-eqz p3, :cond_1

    .line 131
    sget-object p3, Lcom/jmgo/setting/recovery/N3GithubUpdater;->readyApk:Ljava/io/File;

    invoke-static {p1, p0, p3}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->requestInstall(Landroid/content/Context;Landroid/view/View;Ljava/io/File;)V

    goto :goto_0

    .line 132
    :cond_1
    sget-object p3, Lcom/jmgo/setting/recovery/N3GithubUpdater;->pendingRelease:Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;

    if-eqz p3, :cond_2

    .line 133
    sget-object p3, Lcom/jmgo/setting/recovery/N3GithubUpdater;->pendingRelease:Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;

    invoke-static {p1, p0, p3}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->downloadAndInstall(Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;)V

    goto :goto_0

    .line 134
    :cond_2
    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->checkForUpdate(Landroid/content/Context;Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 138
    :goto_0
    goto :goto_1

    .line 135
    :catchall_0
    move-exception p1

    .line 136
    const-string p3, "JMGO_N5SUM_UPDATER"

    const-string p4, "UPDATER_CLICK_FAILED"

    invoke-static {p3, p4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 137
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s289:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->status(Landroid/view/View;Ljava/lang/String;)V

    .line 139
    :goto_1
    return-object p2

    .line 141
    :cond_3
    const-string p0, "hashCode"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 142
    invoke-static {p3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 143
    :cond_4
    const-string p0, "equals"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 144
    const/4 p0, 0x0

    if-eqz p5, :cond_5

    aget-object p1, p5, p0

    if-ne p3, p1, :cond_5

    const/4 p0, 0x1

    :cond_5
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 145
    :cond_6
    const-string p0, "JMGO GitHub updater"

    return-object p0
.end method

.method static synthetic lambda$attachSystemPage$0(Landroid/content/Context;Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 79
    const-string v0, "invoke"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 80
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->onUserClick(Landroid/content/Context;Landroid/view/View;)V

    .line 81
    return-object p2

    .line 83
    :cond_0
    const-string p0, "hashCode"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 84
    invoke-static {p3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 85
    :cond_1
    const-string p0, "equals"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 86
    const/4 p0, 0x0

    if-eqz p5, :cond_2

    aget-object p1, p5, p0

    if-ne p3, p1, :cond_2

    const/4 p0, 0x1

    :cond_2
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 87
    :cond_3
    const-string p0, "JMGO SystemPage GitHub updater"

    return-object p0
.end method

.method static synthetic lambda$checkForUpdate$2(Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;ILandroid/view/View;)V
    .locals 3

    .line 174
    const-string v0, "JMGO_N5SUM_UPDATER"

    sget-object v1, Lcom/jmgo/setting/recovery/N3GithubUpdater;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 176
    :try_start_0
    iget v1, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;->code:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, " remote="

    if-gt v1, p1, :cond_0

    .line 177
    const/4 v1, 0x0

    :try_start_1
    sput-object v1, Lcom/jmgo/setting/recovery/N3GithubUpdater;->pendingRelease:Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;

    .line 178
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s290:Ljava/lang/String;

    invoke-static {p2, v1}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->status(Landroid/view/View;Ljava/lang/String;)V

    .line 179
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UPDATER_UP_TO_DATE local="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p0, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;->code:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 181
    :cond_0
    sput-object p0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->pendingRelease:Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;

    .line 182
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s291:Ljava/lang/String;

    invoke-static {p2, v1}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->status(Landroid/view/View;Ljava/lang/String;)V

    .line 183
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UPDATER_NEW_RELEASE local="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p0, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;->code:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 187
    :goto_0
    goto :goto_1

    .line 185
    :catchall_0
    move-exception p0

    .line 186
    const-string p1, "UPDATER_UI_FAILED"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 188
    :goto_1
    return-void
.end method

.method static synthetic lambda$checkForUpdate$3(Landroid/view/View;Ljava/lang/Throwable;)V
    .locals 2

    .line 192
    sget-object v0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s292:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->safeMessage(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s293:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->status(Landroid/view/View;Ljava/lang/String;)V

    .line 194
    return-void
.end method

.method static synthetic lambda$checkForUpdate$4(Landroid/content/Context;Landroid/view/View;)V
    .locals 3

    .line 171
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->fetchRelease()Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;

    move-result-object v0

    .line 172
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v1, "com.jmgo.setting.clone"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    .line 173
    sget-object v1, Lcom/jmgo/setting/recovery/N3GithubUpdater;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0, p0, p1}, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda3;-><init>(Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;ILandroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 195
    goto :goto_0

    .line 189
    :catchall_0
    move-exception p0

    .line 190
    const-string v0, "JMGO_N5SUM_UPDATER"

    const-string v1, "UPDATER_CHECK_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 191
    sget-object v0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1, p0}, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda4;-><init>(Landroid/view/View;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 196
    :goto_0
    return-void
.end method

.method static synthetic lambda$downloadAndInstall$5(Ljava/io/File;Landroid/content/Context;Landroid/view/View;)V
    .locals 2

    .line 294
    sget-object v0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 295
    sput-object p0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->readyApk:Ljava/io/File;

    .line 296
    invoke-static {p1, p2, p0}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->requestInstall(Landroid/content/Context;Landroid/view/View;Ljava/io/File;)V

    .line 297
    return-void
.end method

.method static synthetic lambda$downloadAndInstall$6(Landroid/view/View;)V
    .locals 2

    .line 301
    sget-object v0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 302
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->pendingRelease:Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;

    .line 303
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s294:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->status(Landroid/view/View;Ljava/lang/String;)V

    .line 304
    return-void
.end method

.method static synthetic lambda$downloadAndInstall$7(Landroid/content/Context;Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;Landroid/view/View;)V
    .locals 13

    .line 260
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "n3-updates"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 261
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/Exception;

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s295:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 262
    :cond_1
    :goto_0
    new-instance v1, Ljava/io/File;

    const-string v2, "JMGO-update.apk"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 263
    new-instance v2, Ljava/io/File;

    const-string v3, "JMGO-update.part"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 264
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 265
    :cond_2
    new-instance p0, Ljava/lang/Exception;

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s296:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 266
    :cond_3
    :goto_1
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 267
    new-instance v3, Ljava/net/URL;

    iget-object v4, p1, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;->assetUrl:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->open(Ljava/net/URL;)Ljava/net/HttpURLConnection;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 268
    nop

    .line 269
    :try_start_1
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 270
    :try_start_2
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 271
    const/high16 v6, 0x10000

    :try_start_3
    new-array v6, v6, [B

    const-wide/16 v7, 0x0

    .line 272
    :goto_2
    invoke-virtual {v4, v6}, Ljava/io/InputStream;->read([B)I

    move-result v9

    const/4 v10, 0x0

    if-ltz v9, :cond_6

    .line 273
    if-nez v9, :cond_4

    goto :goto_2

    .line 274
    :cond_4
    int-to-long v11, v9

    add-long/2addr v7, v11

    .line 275
    iget-wide v11, p1, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;->size:J

    cmp-long v11, v7, v11

    if-gtz v11, :cond_5

    const-wide/32 v11, 0x55d4a80

    cmp-long v11, v7, v11

    if-gtz v11, :cond_5

    .line 277
    invoke-virtual {v0, v6, v10, v9}, Ljava/security/MessageDigest;->update([BII)V

    .line 278
    invoke-virtual {v5, v6, v10, v9}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_2

    .line 276
    :cond_5
    new-instance p0, Ljava/lang/Exception;

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s297:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 280
    :cond_6
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/FileDescriptor;->sync()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 281
    :try_start_4
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v4, :cond_7

    :try_start_5
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :cond_7
    :try_start_6
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 282
    iget-wide v3, p1, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;->size:J

    cmp-long v3, v7, v3

    if-nez v3, :cond_d

    .line 283
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 284
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    array-length v4, v0

    :goto_3
    if-ge v10, v4, :cond_8

    aget-byte v5, v0, v10

    .line 285
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v7, "%02x"

    and-int/lit16 v5, v5, 0xff

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v7, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 284
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 286
    :cond_8
    iget-object v0, p1, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;->digest:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 288
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_4

    .line 289
    :cond_9
    new-instance p0, Ljava/lang/Exception;

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s298:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 290
    :cond_a
    :goto_4
    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 292
    iget p1, p1, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;->code:I

    invoke-static {p0, v1, p1}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->verifyPackage(Landroid/content/Context;Ljava/io/File;I)V

    .line 293
    sget-object p1, Lcom/jmgo/setting/recovery/N3GithubUpdater;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda1;

    invoke-direct {v0, v1, p0, p2}, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda1;-><init>(Ljava/io/File;Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 305
    goto :goto_7

    .line 291
    :cond_b
    new-instance p0, Ljava/lang/Exception;

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s299:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 287
    :cond_c
    new-instance p0, Ljava/lang/Exception;

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s300:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 282
    :cond_d
    new-instance p0, Ljava/lang/Exception;

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s301:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 269
    :catchall_0
    move-exception p0

    :try_start_7
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception p1

    :try_start_8
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    move-exception p0

    if-eqz v4, :cond_e

    :try_start_9
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception p1

    :try_start_a
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e
    :goto_6
    throw p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 281
    :catchall_4
    move-exception p0

    :try_start_b
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 298
    :catchall_5
    move-exception p0

    .line 299
    const-string p1, "JMGO_N5SUM_UPDATER"

    const-string v0, "UPDATER_DOWNLOAD_FAILED"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 300
    sget-object p0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->MAIN:Landroid/os/Handler;

    new-instance p1, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda2;

    invoke-direct {p1, p2}, Lcom/jmgo/setting/recovery/N3GithubUpdater$$ExternalSyntheticLambda2;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 306
    :goto_7
    return-void
.end method

.method private static onUserClick(Landroid/content/Context;Landroid/view/View;)V
    .locals 2

    .line 103
    :try_start_0
    sget-object v0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s288:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->status(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_0

    .line 104
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->readyApk:Ljava/io/File;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->readyApk:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 105
    sget-object v0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->readyApk:Ljava/io/File;

    invoke-static {p0, p1, v0}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->requestInstall(Landroid/content/Context;Landroid/view/View;Ljava/io/File;)V

    goto :goto_0

    .line 106
    :cond_1
    sget-object v0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->pendingRelease:Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;

    if-eqz v0, :cond_2

    .line 107
    sget-object v0, Lcom/jmgo/setting/recovery/N3GithubUpdater;->pendingRelease:Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;

    invoke-static {p0, p1, v0}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->downloadAndInstall(Landroid/content/Context;Landroid/view/View;Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;)V

    goto :goto_0

    .line 108
    :cond_2
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->checkForUpdate(Landroid/content/Context;Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 112
    :goto_0
    goto :goto_1

    .line 109
    :catchall_0
    move-exception p0

    .line 110
    const-string v0, "JMGO_N5SUM_UPDATER"

    const-string v1, "UPDATER_CLICK_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 111
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s289:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->status(Landroid/view/View;Ljava/lang/String;)V

    .line 113
    :goto_1
    return-void
.end method

.method private static open(Ljava/net/URL;)Ljava/net/HttpURLConnection;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 361
    const-string v0, "https"

    invoke-virtual {p0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 363
    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 364
    const-string v1, "raw.githubusercontent.com"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 365
    const-string v1, "github.com"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 366
    const-string v1, "release-assets.githubusercontent.com"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 367
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s302:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 368
    :cond_1
    :goto_0
    invoke-virtual {p0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 369
    const/16 v0, 0x36b0

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x61a8

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 370
    const-string v0, "Accept"

    const-string v1, "application/vnd.github+json"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    const-string v0, "User-Agent"

    const-string v1, "JMGO-SettingsPlus-Updater"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 373
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_2

    .line 378
    return-object p0

    .line 374
    :cond_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 375
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 376
    new-instance p0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GitHub HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 361
    :cond_3
    new-instance p0, Ljava/lang/Exception;

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s303:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readText(Ljava/net/URL;I)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 348
    invoke-static {p0}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->open(Ljava/net/URL;)Ljava/net/HttpURLConnection;

    move-result-object p0

    .line 349
    :try_start_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 350
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 351
    const/16 v2, 0x1000

    :try_start_2
    new-array v2, v2, [B

    .line 352
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    .line 353
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    add-int/2addr v4, v3

    if-gt v4, p1, :cond_0

    .line 354
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 353
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s304:Ljava/lang/String;

    invoke-direct {p1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 356
    :cond_1
    const-string p1, "UTF-8"

    invoke-virtual {v1, p1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 357
    :try_start_3
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v0, :cond_2

    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :cond_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 356
    return-object p1

    .line 349
    :catchall_0
    move-exception p1

    :try_start_5
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz v0, :cond_3

    :try_start_7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    :try_start_8
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 357
    :catchall_4
    move-exception p1

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p1
.end method

.method private static requestInstall(Landroid/content/Context;Landroid/view/View;Ljava/io/File;)V
    .locals 6

    .line 329
    const-string v0, "JMGO_N5SUM_UPDATER"

    :try_start_0
    const-string v1, "androidx.core.content.FileProvider"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 330
    const-string v2, "getUriForFile"

    const-class v3, Landroid/content/Context;

    const-class v4, Ljava/lang/String;

    const-class v5, Ljava/io/File;

    filled-new-array {v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const-string v2, "com.jmgo.setting.clone.n3updates"

    filled-new-array {p0, v2, p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 331
    const/4 v2, 0x0

    invoke-virtual {v1, v2, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/Uri;

    .line 332
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 333
    const-string v2, "com.jmgo.PackageInstaller"

    const-string v3, "com.android.jmgo.PackageInstaller.InstallStaging"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 335
    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v1, p2, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 336
    const p2, 0x10000001

    invoke-virtual {v1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 338
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 339
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s305:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->status(Landroid/view/View;Ljava/lang/String;)V

    .line 340
    const-string p0, "UPDATER_OEM_JMGO_INSTALL_STAGING_STARTED"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 344
    goto :goto_0

    .line 341
    :catchall_0
    move-exception p0

    .line 342
    const-string p2, "UPDATER_OEM_JMGO_INSTALL_STAGING_FAILED"

    invoke-static {v0, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 343
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s306:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/N3GithubUpdater;->status(Landroid/view/View;Ljava/lang/String;)V

    .line 345
    :goto_0
    return-void
.end method

.method private static safeMessage(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 1

    .line 382
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method private static status(Landroid/view/View;Ljava/lang/String;)V
    .locals 3

    .line 158
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 159
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setMTitleString"

    const-class v2, Ljava/lang/CharSequence;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 160
    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 163
    goto :goto_0

    .line 161
    :catchall_0
    move-exception p0

    .line 162
    const-string p1, "JMGO_N5SUM_UPDATER"

    const-string v0, "UPDATER_STATUS_FAILED"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 164
    :goto_0
    return-void
.end method

.method private static verifyPackage(Landroid/content/Context;Ljava/io/File;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 311
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 312
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x40

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 313
    const-string v1, "com.jmgo.setting.clone"

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 314
    if-eqz p1, :cond_2

    iget-object v0, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p1, Landroid/content/pm/PackageInfo;->versionCode:I

    if-ne v0, p2, :cond_2

    .line 316
    iget p2, p1, Landroid/content/pm/PackageInfo;->versionCode:I

    iget v0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    if-le p2, v0, :cond_1

    .line 318
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    .line 319
    if-eqz p1, :cond_0

    if-eqz p0, :cond_0

    array-length p2, p1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    array-length p2, p0

    if-ne p2, v0, :cond_0

    const/4 p2, 0x0

    aget-object p1, p1, p2

    aget-object p0, p0, p2

    invoke-virtual {p1, p0}, Landroid/content/pm/Signature;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 321
    return-void

    .line 320
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s307:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 317
    :cond_1
    new-instance p0, Ljava/lang/Exception;

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s308:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 315
    :cond_2
    new-instance p0, Ljava/lang/Exception;

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s309:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method
