.class public final Lcom/jmgo/setting/recovery/FirstRunBootstrap;
.super Ljava/lang/Object;
.source "FirstRunBootstrap.java"


# static fields
.field private static final ACK:Ljava/lang/String; = "ack_v3803"

.field private static final CLONE_A11Y:Ljava/lang/String; = "com.jmgo.setting.clone/com.jmgo.setting.recovery.SettingsButtonAccessibilityService"

.field private static final PREF:Ljava/lang/String; = "jmgo_portability_first_run"

.field private static final TAG:Ljava/lang/String; = "JMGO_FIRST_RUN_3803"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a11y(Landroid/content/Context;)Z
    .locals 5

    .line 60
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "enabled_accessibility_services"

    invoke-static {p0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 62
    if-eqz p0, :cond_1

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    const-string v4, "com.jmgo.setting.clone/com.jmgo.setting.recovery.SettingsButtonAccessibilityService"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 63
    :catchall_0
    move-exception p0

    :cond_1
    nop

    .line 64
    return v0
.end method

.method private static button(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;
    .locals 2

    .line 104
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 105
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 106
    const/high16 p2, 0x41500000    # 13.0f

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextSize(F)V

    .line 107
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 108
    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setFocusable(Z)V

    .line 109
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x2f

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result p0

    const/4 v1, -0x1

    invoke-direct {p2, v1, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    new-instance p0, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda8;

    invoke-direct {p0, p3}, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    return-object v0
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 49
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$button$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 1

    .line 110
    :try_start_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "JMGO_FIRST_RUN_3803"

    const-string v0, "ACTION_FAILED"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method static synthetic lambda$show$1(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 2

    .line 145
    const-string v0, "android.settings.ACCESSIBILITY_SETTINGS"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, p1}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->open(Landroid/app/Activity;Ljava/lang/String;Landroid/net/Uri;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic lambda$show$2(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 2

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "package:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 148
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 147
    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-static {p0, v1, v0, p1}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->open(Landroid/app/Activity;Ljava/lang/String;Landroid/net/Uri;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic lambda$show$3(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 2

    .line 150
    const-string v0, "android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, p1}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->open(Landroid/app/Activity;Ljava/lang/String;Landroid/net/Uri;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic lambda$show$4(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 2

    .line 152
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->approveFromUser(Landroid/content/Context;)Z

    move-result v0

    .line 153
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s152:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s153:Ljava/lang/String;

    :goto_0
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 154
    return-void
.end method

.method static synthetic lambda$show$5(Landroid/widget/TextView;Landroid/app/Activity;)V
    .locals 0

    .line 155
    invoke-static {p1}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$show$6(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 1

    .line 157
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->restoreFromUser(Landroid/content/Context;)V

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s154:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    return-void
.end method

.method static synthetic lambda$show$7(Landroid/app/Activity;Landroid/app/Dialog;)V
    .locals 3

    .line 161
    const-string v0, "jmgo_portability_first_run"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "ack_v3803"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 162
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 163
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->launchStock(Landroid/app/Activity;)V

    .line 164
    return-void
.end method

.method static synthetic lambda$show$8(Landroid/app/Activity;Landroid/content/DialogInterface;)V
    .locals 0

    .line 167
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method private static launchStock(Landroid/app/Activity;)V
    .locals 3

    .line 115
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 116
    if-nez v0, :cond_0

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 117
    :cond_0
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v1, "android.intent.action.MAIN"

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 118
    :cond_1
    const-string v1, "android.intent.action.LONG_PRESS_MENU_KEY"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 119
    :cond_2
    const-string v1, "com.jmgo.setting.clone"

    const-string v2, "com.jmgo.setting.SettingService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 120
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 121
    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "JMGO_FIRST_RUN_3803"

    const-string v2, "STOCK_LAUNCH_FAILED"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 122
    :goto_0
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 123
    return-void
.end method

.method public static maybeShow(Landroid/app/Activity;)Z
    .locals 5

    .line 36
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 37
    const/4 v2, 0x1

    if-eqz v1, :cond_0

    const-string v3, "jmgo_portability_check"

    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v0

    .line 38
    :goto_0
    if-eqz v1, :cond_1

    const-string v4, "android.intent.action.MAIN"

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v0

    .line 39
    :goto_1
    if-nez v1, :cond_2

    if-nez v3, :cond_2

    return v0

    .line 40
    :cond_2
    if-nez v3, :cond_3

    const-string v1, "jmgo_portability_first_run"

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v4, "ack_v3803"

    invoke-interface {v1, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3

    return v0

    .line 41
    :cond_3
    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->show(Landroid/app/Activity;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    return v2

    .line 43
    :catchall_0
    move-exception p0

    .line 44
    const-string v1, "JMGO_FIRST_RUN_3803"

    const-string v2, "SETUP_UI_FAILED"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 45
    return v0
.end method

.method private static notification(Landroid/content/Context;)Z
    .locals 4

    .line 68
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 69
    if-eqz v1, :cond_0

    new-instance v2, Landroid/content/ComponentName;

    const-class v3, Lcom/jmgo/setting/recovery/LaserIdleListenerService;

    invoke-direct {v2, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->isNotificationListenerAccessGranted(Landroid/content/ComponentName;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 70
    :catchall_0
    move-exception p0

    return v0
.end method

.method private static open(Landroid/app/Activity;Ljava/lang/String;Landroid/net/Uri;Landroid/widget/TextView;)V
    .locals 2

    .line 95
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 96
    if-eqz p2, :cond_0

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 97
    :cond_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    goto :goto_0

    .line 98
    :catchall_0
    move-exception p2

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SETTINGS_PAGE_UNAVAILABLE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO_FIRST_RUN_3803"

    invoke-static {v1, v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 100
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s155:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    :goto_0
    return-void
.end method

.method private static show(Landroid/app/Activity;Z)V
    .locals 10

    .line 125
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 126
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 127
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 128
    const v3, -0xdad4cf

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v3, 0x12

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 129
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result v3

    const v4, -0x9f928c

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 130
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 131
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 132
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 133
    const/16 v5, 0x14

    invoke-static {p0, v5}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result v6

    const/16 v7, 0xc

    invoke-static {p0, v7}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v5}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v9, 0x10

    invoke-static {p0, v9}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v4, v6, v8, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 134
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 135
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 136
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 137
    const/16 v2, 0x13

    const/4 v5, -0x1

    invoke-static {p0, v2, v5}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->text(Landroid/content/Context;II)Landroid/widget/TextView;

    move-result-object v2

    .line 138
    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s156:Ljava/lang/String;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    const v2, -0x2a1817

    invoke-static {p0, v7, v2}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->text(Landroid/content/Context;II)Landroid/widget/TextView;

    move-result-object v2

    .line 141
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    const/16 v5, 0xa

    invoke-static {p0, v5}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v7}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v5}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v7}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v2, v6, v8, v5, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 143
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    new-instance v5, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0, v2}, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s157:Ljava/lang/String;

    invoke-static {p0, v4, v6, v5}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->button(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 146
    new-instance v5, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0, v2}, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s158:Ljava/lang/String;

    invoke-static {p0, v4, v6, v5}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->button(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 149
    new-instance v5, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0, v2}, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s159:Ljava/lang/String;

    invoke-static {p0, v4, v6, v5}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->button(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 151
    new-instance v5, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0, v2}, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s160:Ljava/lang/String;

    invoke-static {p0, v4, v6, v5}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->button(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 155
    new-instance v5, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda4;

    invoke-direct {v5, v2, p0}, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda4;-><init>(Landroid/widget/TextView;Landroid/app/Activity;)V

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s161:Ljava/lang/String;

    invoke-static {p0, v4, v6, v5}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->button(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 156
    new-instance v5, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda5;

    invoke-direct {v5, p0, v2}, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s162:Ljava/lang/String;

    invoke-static {p0, v4, v2, v5}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->button(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 160
    new-instance v2, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v0}, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda6;-><init>(Landroid/app/Activity;Landroid/app/Dialog;)V

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s163:Ljava/lang/String;

    invoke-static {p0, v4, v5, v2}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->button(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 165
    invoke-virtual {v0, v3}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 166
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 167
    new-instance v1, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/FirstRunBootstrap$$ExternalSyntheticLambda7;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 168
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 169
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 170
    if-eqz v0, :cond_0

    .line 171
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 172
    const/16 v2, 0x226

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v4, 0x1c

    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 173
    const/16 v2, 0x1d6

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    const/16 v4, 0x18

    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result p0

    sub-int/2addr v3, p0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result p0

    iput p0, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 174
    const/16 p0, 0x11

    iput p0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 175
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 176
    const p0, 0x106000d

    invoke-virtual {v0, p0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 178
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "FIRST_RUN_SHOWN forced="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " verified="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 179
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->verifiedHardware()Z

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 178
    const-string p1, "JMGO_FIRST_RUN_3803"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    return-void
.end method

.method private static status(Landroid/content/Context;)Ljava/lang/String;
    .locals 8

    .line 73
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->verifiedHardware()Z

    move-result v0

    .line 74
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->a11y(Landroid/content/Context;)Z

    move-result v1

    .line 75
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v2

    .line 76
    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v3

    .line 77
    const-string v4, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {p0, v4}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 79
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 80
    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->summary()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s164:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz v1, :cond_1

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s165:Ljava/lang/String;

    goto :goto_1

    :cond_1
    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s166:Ljava/lang/String;

    :goto_1
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s167:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz v2, :cond_2

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s168:Ljava/lang/String;

    goto :goto_2

    :cond_2
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s169:Ljava/lang/String;

    :goto_2
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s170:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v4, :cond_3

    if-eqz v3, :cond_3

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s171:Ljava/lang/String;

    goto :goto_3

    :cond_3
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s172:Ljava/lang/String;

    :goto_3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s173:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p0}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->notification(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_4

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s174:Ljava/lang/String;

    goto :goto_4

    :cond_4
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s175:Ljava/lang/String;

    :goto_4
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    const-string v2, "\n"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->diagnostic(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    if-nez v0, :cond_5

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s176:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    :cond_5
    if-eqz v0, :cond_6

    invoke-static {}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->verifiedNotificationBinder()Z

    move-result v0

    if-nez v0, :cond_6

    .line 88
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->notification(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_6

    .line 89
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s177:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    :cond_6
    if-nez v1, :cond_7

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s178:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    :cond_7
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static text(Landroid/content/Context;II)Landroid/widget/TextView;
    .locals 3

    .line 52
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 53
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 54
    const/16 p1, 0x10

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 55
    const/16 p1, 0xa

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result p2

    const/4 v1, 0x3

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result p1

    const/4 v2, 0x4

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/FirstRunBootstrap;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p2, v1, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 56
    return-object v0
.end method
