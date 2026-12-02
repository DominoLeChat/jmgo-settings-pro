.class public final Lcom/jmgo/setting/recovery/SoundProfilesRepository;
.super Ljava/lang/Object;
.source "SoundProfilesRepository.java"


# static fields
.field private static final KEY_DATA:Ljava/lang/String; = "profiles"

.field private static final KEY_RECOVERY:Ljava/lang/String; = "profiles_unparsed_20261104"

.field private static final PREF:Ljava/lang/String; = "jmgo_eq_profiles_v1"

.field private static final TAG:Ljava/lang/String; = "JMGO_EQ_PROFILES"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static commit(Landroid/content/Context;Lcom/jmgo/setting/recovery/SoundProfileCatalog;)Z
    .locals 4

    .line 43
    const-string v0, "JMGO_EQ_PROFILES"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return v1

    .line 46
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundProfilesRepository;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v2, "profiles"

    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->serialize()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    .line 47
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PROFILE_WRITE persisted="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " entries="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 48
    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->list()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 47
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 49
    return p0

    .line 50
    :catch_0
    move-exception p0

    .line 51
    const-string p1, "PROFILE_WRITE_FAILED"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 52
    return v1
.end method

.method public static load(Landroid/content/Context;)Lcom/jmgo/setting/recovery/SoundProfileCatalog;
    .locals 6

    .line 20
    invoke-static {p0}, Lcom/jmgo/setting/recovery/SoundProfilesRepository;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 21
    const-string v0, ""

    const-string v1, "profiles"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 22
    :try_start_0
    invoke-static {v0}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->parse(Ljava/lang/String;)Lcom/jmgo/setting/recovery/SoundProfileCatalog;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 23
    :catch_0
    move-exception v2

    .line 27
    invoke-static {v0}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->isUnstructuredOrphanTail(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "JMGO_EQ_PROFILES"

    if-eqz v3, :cond_2

    .line 28
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 29
    const-string v5, "profiles_unparsed_20261104"

    invoke-interface {p0, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 30
    invoke-interface {v3, v5, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 31
    :cond_0
    const-string p0, "SP1\n"

    invoke-interface {v3, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    .line 32
    if-eqz p0, :cond_1

    .line 33
    const-string p0, "PROFILE_ORPHAN_RECOVERED backupRetained=true"

    invoke-static {v4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    new-instance p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;-><init>()V

    return-object p0

    .line 36
    :cond_1
    const-string p0, "PROFILE_ORPHAN_REPAIR_COMMIT_FAILED"

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    :cond_2
    const-string p0, "PROFILE_LOAD_CORRUPT_FAIL_CLOSED"

    invoke-static {v4, p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 39
    const/4 p0, 0x0

    return-object p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 17
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "jmgo_eq_profiles_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
