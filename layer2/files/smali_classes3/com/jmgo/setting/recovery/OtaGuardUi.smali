.class public final Lcom/jmgo/setting/recovery/OtaGuardUi;
.super Ljava/lang/Object;
.source "OtaGuardUi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static show(Landroid/content/Context;)V
    .locals 1

    .line 11
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->launch(Landroid/content/Context;Z)V

    return-void
.end method

.method static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 10
    invoke-static {}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->locale()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ru"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, p1

    :goto_0
    return-object p0
.end method
