.class public final Lcom/jmgo/setting/recovery/ImaxSettingsController;
.super Ljava/lang/Object;
.source "ImaxSettingsController.java"


# direct methods
.method public static apply(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;Lcom/jmgo/setting/module/ModuleView;I)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    :try_start_0
    const/16 v1, 0x183

    invoke-static {v1, p3}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->set(II)Z

    move-result v2

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/ImaxSettingsController;->refresh(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;)I

    move-result v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Requested IMAX="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " accepted="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " readback="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JMGOImax"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-ne v3, p3, :cond_1

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/jmgo/setting/module/ModuleView;->onBack()V

    :cond_0
    const/4 v0, 0x1

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v1

    const-string v2, "JMGOImax"

    const-string v3, "OEM IMAX DLP request failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/ImaxSettingsController;->refresh(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;)I

    invoke-static {p0}, Lcom/jmgo/setting/recovery/ImaxSettingsController;->showFailure(Landroid/content/Context;)V

    return v0
.end method

.method public static read(Landroid/content/Context;)I
    .locals 1

    const/16 v0, 0x183

    invoke-static {v0}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->get(I)I

    move-result v0

    return v0
.end method

.method private static refresh(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;)I
    .locals 3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/ImaxSettingsController;->read(Landroid/content/Context;)I

    move-result v0

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1, v1}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    :cond_1
    if-eqz p0, :cond_2

    :try_start_0
    sget-object v1, Lcom/jmgo/setting/data/projection/PtzData;->Companion:Lcom/jmgo/setting/data/projection/PtzData$Companion;

    invoke-virtual {v1, p0}, Lcom/jmgo/setting/data/projection/PtzData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/projection/PtzData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jmgo/setting/data/projection/PtzData;->refreshData()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    return v0
.end method

.method private static showFailure(Landroid/content/Context;)V
    .locals 7

    if-eqz p0, :cond_1

    const-string v0, "Unable to apply IMAX mode."

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "imax_apply_failed"

    const-string v4, "string"

    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_1
    return-void
.end method
