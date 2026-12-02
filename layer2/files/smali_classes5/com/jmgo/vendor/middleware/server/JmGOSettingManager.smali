.class public Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;
.super Ljava/lang/Object;
.source "JmGOSettingManager.java"


# static fields
.field public static final AUTHORITY:Ljava/lang/String; = "com.jmgo.middleware.provider"

.field public static final SETTINGS_CONTENT_URI:Landroid/net/Uri;

.field public static final SETTING_CONTENT_URI:Landroid/net/Uri;

.field public static final TAG:Ljava/lang/String; = "JmGOSettingManager"

.field private static mContextReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private static mInstance:Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    const-string v0, "content://com.jmgo.middleware.provider/settings"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;->SETTINGS_CONTENT_URI:Landroid/net/Uri;

    .line 19
    const-string v0, "content://com.jmgo.middleware.provider/setting"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;->SETTING_CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 24
    const-string v0, "JmGOSettingManager"

    const-string v1, "JmGOSettingManager getInstance!!"

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;->mContextReference:Ljava/lang/ref/WeakReference;

    .line 26
    const-class v0, Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;

    monitor-enter v0

    .line 27
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;->mInstance:Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;

    if-nez v1, :cond_0

    .line 28
    new-instance v1, Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;

    invoke-direct {v1}, Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;-><init>()V

    sput-object v1, Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;->mInstance:Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;

    .line 30
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    sget-object v0, Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;->mInstance:Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;

    return-object v0

    .line 30
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method


# virtual methods
.method public queryKeyValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p1, "key"    # Ljava/lang/String;

    .line 37
    sget-object v0, Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;->mContextReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 38
    .local v0, "resolver":Landroid/content/ContentResolver;
    sget-object v2, Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;->SETTINGS_CONTENT_URI:Landroid/net/Uri;

    const-string v1, "name"

    const-string v3, "value"

    filled-new-array {v1, v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "name = ?"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    move-object v1, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 40
    .local v1, "cursor":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 41
    const/4 v2, 0x1

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 42
    .local v2, "value":Ljava/lang/String;
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 43
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 44
    return-object v2

    .line 46
    .end local v2    # "value":Ljava/lang/String;
    :cond_0
    const/4 v2, 0x0

    return-object v2
.end method

.method public setKeyValue(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "setValue"    # Ljava/lang/String;

    .line 52
    sget-object v0, Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;->mContextReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 53
    .local v0, "resolver":Landroid/content/ContentResolver;
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    move-object v7, v1

    .line 54
    .local v7, "cv":Landroid/content/ContentValues;
    const-string v1, "name"

    invoke-virtual {v7, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    const-string v2, "value"

    invoke-virtual {v7, v2, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    sget-object v8, Lcom/jmgo/vendor/middleware/server/JmGOSettingManager;->SETTINGS_CONTENT_URI:Landroid/net/Uri;

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "name = ?"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    move-object v1, v0

    move-object v2, v8

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 58
    .local v1, "cursor":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 59
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 60
    const-string v2, "name = ?"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v8, v7, v2, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    .line 62
    :cond_0
    invoke-virtual {v0, v8, v7}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 64
    :goto_0
    return-void
.end method
