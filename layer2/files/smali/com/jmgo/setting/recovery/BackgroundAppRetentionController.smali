.class public final Lcom/jmgo/setting/recovery/BackgroundAppRetentionController;
.super Ljava/lang/Object;
.source "BackgroundAppRetentionController.java"


# static fields
.field private static final PROPERTY:Ljava/lang/String; = "persist.hippo.debug.bpm"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;Z)V
    .locals 4

    :try_start_0
    const-string v0, "persist.hippo.debug.bpm"

    if-eqz p2, :cond_0

    const-string v1, "0"

    goto :goto_0

    :cond_0
    const-string v1, "1"

    :goto_0
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/jmgo/setting/recovery/BackgroundAppRetentionController;->isEnabled()Z

    move-result v2

    if-ne v2, p2, :cond_1

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    const-string v0, "background_app_retention_restart"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/BackgroundAppRetentionController;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    const-string v0, "background_app_retention_unavailable"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/BackgroundAppRetentionController;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/jmgo/setting/recovery/BackgroundAppRetentionController;->isEnabled()Z

    move-result v1

    invoke-virtual {p1, v1}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    const-string v1, "JMGOBackgroundApps"

    const-string v2, "Unable to change Hippo background process policy"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v0, "background_app_retention_unavailable"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/BackgroundAppRetentionController;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static bindToggle(Landroid/view/View;)V
    .locals 6

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "background_app_retention"

    const-string v3, "id"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz v2, :cond_0

    check-cast v1, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-static {}, Lcom/jmgo/setting/recovery/BackgroundAppRetentionController;->isEnabled()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    new-instance v2, Lcom/jmgo/setting/recovery/BackgroundAppRetentionListener;

    invoke-direct {v2, v0}, Lcom/jmgo/setting/recovery/BackgroundAppRetentionListener;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setOnToggleChanged(Lkotlin/jvm/functions/Function2;)V

    :cond_0
    return-void
.end method

.method public static isEnabled()Z
    .locals 2

    const-string v0, "persist.hippo.debug.bpm"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static showMessage(Landroid/content/Context;Ljava/lang/String;)V
    .locals 5

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method
