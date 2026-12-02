.class public final Lcom/jmgo/setting/recovery/ScreensaverDialogs;
.super Ljava/lang/Object;
.source "ScreensaverDialogs.java"


# direct methods
.method public static showComponents(Landroid/content/Context;Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;)V
    .locals 10

    if-eqz p0, :cond_3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getDreamInfos(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_3

    new-array v2, v1, [Ljava/lang/CharSequence;

    invoke-static {p0}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getConfiguredDreamComponent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v1, :cond_1

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/jmgo/setting/recovery/ScreensaverHelper$DreamInfo;

    iget-object v7, v6, Lcom/jmgo/setting/recovery/ScreensaverHelper$DreamInfo;->label:Ljava/lang/String;

    aput-object v7, v2, v5

    iget-object v6, v6, Lcom/jmgo/setting/recovery/ScreensaverHelper$DreamInfo;->component:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v4, v5

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    const-string v3, "screensaver_select"

    const-string v5, "Choose screensaver"

    invoke-static {p0, v3, v5}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getLocalizedString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance v6, Lcom/jmgo/setting/recovery/ScreensaverComponentDialogListener;

    invoke-direct {v6, p0, p1, v0}, Lcom/jmgo/setting/recovery/ScreensaverComponentDialogListener;-><init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;Ljava/util/List;)V

    invoke-virtual {v5, v2, v4, v6}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v6

    if-eqz v6, :cond_2

    const/16 v7, 0x7f6

    invoke-virtual {v6, v7}, Landroid/view/Window;->setType(I)V

    :cond_2
    invoke-virtual {v5}, Landroid/app/Dialog;->show()V

    :cond_3
    return-void
.end method

.method public static showTimeout(Landroid/content/Context;Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;I)V
    .locals 11

    if-eqz p0, :cond_4

    if-nez p2, :cond_0

    const/4 v0, 0x7

    new-array v0, v0, [J

    const-wide/32 v1, 0xea60

    const/4 v3, 0x0

    aput-wide v1, v0, v3

    const-wide/32 v1, 0x2bf20

    const/4 v3, 0x1

    aput-wide v1, v0, v3

    const-wide/32 v1, 0x493e0

    const/4 v3, 0x2

    aput-wide v1, v0, v3

    const-wide/32 v1, 0x927c0

    const/4 v3, 0x3

    aput-wide v1, v0, v3

    const-wide/32 v1, 0xdbba0

    const/4 v3, 0x4

    aput-wide v1, v0, v3

    const-wide/32 v1, 0x1b7740

    const/4 v3, 0x5

    aput-wide v1, v0, v3

    const-wide/32 v1, 0x36ee80

    const/4 v3, 0x6

    aput-wide v1, v0, v3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getScreenOffTimeout(Landroid/content/Context;)J

    move-result-wide v1

    const-string v3, "screensaver_start_delay"

    const-string v4, "Start screensaver after"

    goto :goto_0

    :cond_0
    const/4 v0, 0x7

    new-array v0, v0, [J

    const-wide/16 v1, -0x1

    const/4 v3, 0x0

    aput-wide v1, v0, v3

    const-wide/32 v1, 0x1b7740

    const/4 v3, 0x1

    aput-wide v1, v0, v3

    const-wide/32 v1, 0x36ee80

    const/4 v3, 0x2

    aput-wide v1, v0, v3

    const-wide/32 v1, 0x6ddd00

    const/4 v3, 0x3

    aput-wide v1, v0, v3

    const-wide/32 v1, 0xdbba00

    const/4 v3, 0x4

    aput-wide v1, v0, v3

    const-wide/32 v1, 0x1b77400

    const/4 v3, 0x5

    aput-wide v1, v0, v3

    const-wide/32 v1, 0x5265c00

    const/4 v3, 0x6

    aput-wide v1, v0, v3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getSleepTimeout(Landroid/content/Context;)J

    move-result-wide v1

    const-string v3, "screensaver_sleep_timeout"

    const-string v4, "Sleep after inactivity"

    :goto_0
    array-length v5, v0

    new-array v6, v5, [Ljava/lang/CharSequence;

    const/4 v7, -0x1

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v5, :cond_2

    aget-wide v9, v0, v8

    invoke-static {p0, v9, v10}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->formatTimeout(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v6, v8

    aget-wide v9, v0, v8

    cmp-long v9, v9, v1

    if-nez v9, :cond_1

    move v7, v8

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_2
    invoke-static {p0, v3, v4}, Lcom/jmgo/setting/recovery/ScreensaverHelper;->getLocalizedString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance v3, Lcom/jmgo/setting/recovery/ScreensaverTimeoutDialogListener;

    invoke-direct {v3, p0, p1, v0, p2}, Lcom/jmgo/setting/recovery/ScreensaverTimeoutDialogListener;-><init>(Landroid/content/Context;Lcom/jmgo/setting/recovery/ScreensaverSettingsCfg;[JI)V

    invoke-virtual {v4, v6, v7, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    if-eqz v5, :cond_3

    const/16 v6, 0x7f6

    invoke-virtual {v5, v6}, Landroid/view/Window;->setType(I)V

    :cond_3
    invoke-virtual {v4}, Landroid/app/Dialog;->show()V

    :cond_4
    return-void
.end method
