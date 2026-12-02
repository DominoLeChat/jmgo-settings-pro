.class public final Lcom/jmgo/setting/recovery/ProtectionMenuEntry;
.super Ljava/lang/Object;

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field private final ota:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/ProtectionMenuEntry;->ota:Z

    return-void
.end method

.method private static add(Landroid/widget/LinearLayout;Z)V
    .locals 8

    :try_start_0
    if-eqz p1, :cond_0

    const-string v0, "settingsplus_ota_guard_native"

    goto :goto_0

    :cond_0
    const-string v0, "settingsplus_region_guard_native"

    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->locale()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ru"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz p1, :cond_2

    if-eqz v2, :cond_1

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s532:Ljava/lang/String;

    goto :goto_1

    :cond_1
    const-string v3, "Block firmware updates"

    goto :goto_1

    :cond_2
    if-eqz v2, :cond_3

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s533:Ljava/lang/String;

    goto :goto_1

    :cond_3
    const-string v3, "Region Guard"

    :goto_1
    new-instance v4, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-direct {v4, v1}, Lcom/jmgo/setting/widget/ConfigItem;-><init>(Landroid/content/Context;)V

    new-instance v5, Lcom/jmgo/setting/recovery/ProtectionMenuEntry;

    invoke-direct {v5, p1}, Lcom/jmgo/setting/recovery/ProtectionMenuEntry;-><init>(Z)V

    const-string v6, "button"

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v3, v7, v5}, Lcom/jmgo/setting/widget/ConfigItem;->buildButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v2, 0x1

    invoke-virtual {v4, v2}, Landroid/view/View;->setFocusable(Z)V

    invoke-static {p0, v4}, Lcom/jmgo/setting/utils/ViewExtKt;->addConfigItem(Landroid/widget/LinearLayout;Lcom/jmgo/setting/widget/ConfigItem;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    const-string v1, "ProtectionMenuEntry"

    const-string v2, "Cannot add native protection menu row"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_4
    :goto_2
    return-void
.end method

.method public static attach(Landroid/view/View;)V
    .locals 2

    instance-of v0, p0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/ProtectionMenuEntry;->add(Landroid/widget/LinearLayout;Z)V

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/ProtectionMenuEntry;->add(Landroid/widget/LinearLayout;Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/ProtectionMenuEntry;->ota:Z

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/OtaGuardUi;->show(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lcom/jmgo/setting/recovery/RegionGuardUi;->show(Landroid/content/Context;)V

    :goto_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
