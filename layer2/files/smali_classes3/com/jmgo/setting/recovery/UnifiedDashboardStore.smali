.class public final Lcom/jmgo/setting/recovery/UnifiedDashboardStore;
.super Ljava/lang/Object;
.source "UnifiedDashboardStore.java"


# static fields
.field private static final FIXED_STATE:Ljava/lang/String; = "layout_fixed_v2"

.field private static final LEGACY:Ljava/lang/String; = "jmgo_dashboard_native_v2"

.field private static final PREF:Ljava/lang/String; = "jmgo_dashboard_unified_v1"

.field private static final STATE:Ljava/lang/String; = "layout"

.field private static final TAG:Ljava/lang/String; = "JMGO_UNIFIED_GRID"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static commit(Landroid/content/Context;Lcom/jmgo/setting/recovery/UnifiedDashboardModel;)Z
    .locals 2

    .line 61
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "jmgo_dashboard_unified_v1"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 62
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "layout"

    invoke-static {p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardCodec;->encode(Lcom/jmgo/setting/recovery/UnifiedDashboardModel;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    return p0

    .line 63
    :catch_0
    move-exception p0

    .line 64
    const-string p1, "JMGO_UNIFIED_GRID"

    const-string v1, "UNIFIED_LAYOUT_WRITE_FAILED"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 65
    return v0
.end method

.method public static commitFixed(Landroid/content/Context;Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;)Z
    .locals 2

    .line 32
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "jmgo_dashboard_unified_v1"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "layout_fixed_v2"

    .line 33
    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->serialize()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    return p0

    .line 34
    :catch_0
    move-exception p0

    .line 35
    const-string p1, "JMGO_UNIFIED_GRID"

    const-string v1, "FIXED_GRID_SAVE_FAILED"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 36
    return v0
.end method

.method public static load(Landroid/content/Context;)Lcom/jmgo/setting/recovery/UnifiedDashboardModel;
    .locals 9

    .line 41
    const-string v0, "jmgo_dashboard_unified_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 42
    const-string v2, "layout"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 43
    const-string v2, "JMGO_UNIFIED_GRID"

    if-eqz v0, :cond_0

    .line 44
    :try_start_0
    invoke-static {v0}, Lcom/jmgo/setting/recovery/UnifiedDashboardCodec;->decode(Ljava/lang/String;)Lcom/jmgo/setting/recovery/UnifiedDashboardModel;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 45
    :catch_0
    move-exception v0

    .line 47
    const-string v3, "UNIFIED_LAYOUT_INVALID_READ_LEGACY"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 50
    :cond_0
    const-string v0, "jmgo_dashboard_native_v2"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 51
    const/16 v0, 0x8

    new-array v3, v0, [Ljava/lang/String;

    const/4 v4, 0x6

    new-array v5, v4, [Ljava/lang/String;

    .line 52
    move v6, v1

    :goto_0
    if-ge v6, v0, :cond_1

    .line 53
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "a_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->DEFAULT_TOP:[Ljava/lang/String;

    aget-object v8, v8, v6

    invoke-interface {p0, v7, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v3, v6

    .line 52
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 54
    :cond_1
    nop

    :goto_1
    if-ge v1, v4, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "b_"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "metric:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p0, v0, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 55
    :cond_2
    invoke-static {v3, v5}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->fromLegacy([Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/UnifiedDashboardModel;

    move-result-object p0

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LEGACY_LAYOUT_LOADED_READ_ONLY count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/UnifiedDashboardModel;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    return-object p0
.end method

.method public static loadFixed(Landroid/content/Context;)Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;
    .locals 3

    .line 18
    const-string v0, "jmgo_dashboard_unified_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 19
    const-string v1, "layout_fixed_v2"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 20
    const-string v1, "JMGO_UNIFIED_GRID"

    if-eqz v0, :cond_0

    .line 21
    :try_start_0
    invoke-static {v0}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->decode(Ljava/lang/String;)Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 22
    :catch_0
    move-exception v0

    .line 23
    const-string v2, "FIXED_LAYOUT_BAD_FALLBACK_LEGACY"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 26
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/UnifiedDashboardStore;->load(Landroid/content/Context;)Lcom/jmgo/setting/recovery/UnifiedDashboardModel;

    move-result-object p0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;->fromModel(Lcom/jmgo/setting/recovery/UnifiedDashboardModel;)Lcom/jmgo/setting/recovery/UnifiedDashboardBoard;

    move-result-object p0

    .line 27
    const-string v0, "FIXED_GRID_MIGRATION_MOUNTED cells=24"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    return-object p0
.end method
