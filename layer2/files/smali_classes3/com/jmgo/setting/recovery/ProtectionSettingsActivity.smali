.class public final Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;
.super Landroid/app/Activity;
.source "ProtectionSettingsActivity.java"


# static fields
.field private static final MODE:Ljava/lang/String; = "protection_mode"


# instance fields
.field private focusLogged:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static event(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 17
    :try_start_0
    const-string v0, "com.jmgo.setting.recovery.SettingsPlusDiagnostics"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "event"

    const/4 v2, 0x4

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const/4 v7, 0x2

    aput-object v4, v3, v7

    const/4 v8, 0x3

    aput-object v4, v3, v8

    .line 18
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 19
    invoke-static {p1}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->tag(Z)Ljava/lang/String;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    aput-object p1, v1, v6

    aput-object p2, v1, v7

    aput-object p3, v1, v8

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 20
    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "ProtectionSettings"

    const-string p2, "Diagnostic event unavailable"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 21
    :goto_0
    return-void
.end method

.method static failure(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/Throwable;)V
    .locals 9

    .line 23
    const-string v0, "ProtectionSettings"

    invoke-static {v0, p2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 24
    :try_start_0
    const-string v0, "com.jmgo.setting.recovery.SettingsPlusDiagnostics"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "failure"

    const/4 v2, 0x4

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const/4 v7, 0x2

    aput-object v4, v3, v7

    const-class v4, Ljava/lang/Throwable;

    const/4 v8, 0x3

    aput-object v4, v3, v8

    .line 25
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 26
    invoke-static {p1}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->tag(Z)Ljava/lang/String;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    aput-object p1, v1, v6

    aput-object p2, v1, v7

    aput-object p3, v1, v8

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 27
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 28
    return-void
.end method

.method public static launch(Landroid/content/Context;Z)V
    .locals 3

    .line 31
    :try_start_0
    const-string v0, "open_requested"

    const-string v1, "activity"

    invoke-static {p0, p1, v0, v1}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->event(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;)V

    .line 32
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "protection_mode"

    .line 33
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 32
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 37
    goto :goto_0

    .line 34
    :catch_0
    move-exception v0

    .line 35
    const-string v1, "activity_launch"

    invoke-static {p0, p1, v1, v0}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->failure(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/Throwable;)V

    .line 36
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438: "

    const-string v2, "Cannot open settings: "

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 38
    :goto_0
    return-void
.end method

.method private static tag(Z)Ljava/lang/String;
    .locals 0

    .line 15
    if-eqz p0, :cond_0

    const-string p0, "ota_guard"

    goto :goto_0

    :cond_0
    const-string p0, "region_guard"

    :goto_0
    return-object p0
.end method

.method private static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 14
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


# virtual methods
.method synthetic lambda$onCreate$0$com-jmgo-setting-recovery-ProtectionSettingsActivity(Landroid/view/View;)V
    .locals 0

    .line 61
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    .line 45
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 46
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "protection_mode"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    .line 48
    const/4 v0, 0x1

    :try_start_0
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 49
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 50
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41c00000    # 24.0f

    mul-float v2, v2, v3

    float-to-int v2, v2

    .line 51
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 52
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 53
    if-eqz p1, :cond_0

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s532:Ljava/lang/String;

    const-string v5, "Block firmware updates"

    goto :goto_0

    :cond_0
    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s533:Ljava/lang/String;

    const-string v5, "Region Guard"

    :goto_0
    invoke-static {v4, v5}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 54
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 55
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 57
    if-eqz p1, :cond_1

    new-instance v2, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;-><init>(Landroid/content/Context;)V

    iget-object v4, v2, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->toggle:Landroid/widget/Switch;

    goto :goto_1

    .line 58
    :cond_1
    new-instance v2, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;-><init>(Landroid/content/Context;)V

    iget-object v4, v2, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->toggle:Landroid/widget/Switch;

    .line 59
    :goto_1
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s141:Ljava/lang/String;

    const-string v7, "Close"

    invoke-static {v6, v7}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setFocusable(Z)V

    .line 61
    new-instance v6, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;)V

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 63
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v2}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->setContentView(Landroid/view/View;)V

    .line 64
    invoke-virtual {v4}, Landroid/widget/Switch;->requestFocus()Z

    .line 65
    const-string v1, "screen_created"

    const-string v2, "activity"

    invoke-static {p0, p1, v1, v2}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->event(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 70
    goto :goto_2

    .line 66
    :catch_0
    move-exception v1

    .line 67
    const-string v2, "screen_create"

    invoke-static {p0, p1, v2, v1}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->failure(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/Throwable;)V

    .line 68
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041e\u0448\u0438\u0431\u043a\u0430 \u043e\u0442\u043a\u0440\u044b\u0442\u0438\u044f: "

    const-string v3, "Open failed: "

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 69
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->finish()V

    .line 71
    :goto_2
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 2

    .line 41
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    .line 42
    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->focusLogged:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->focusLogged:Z

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "protection_mode"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    const-string v0, "window_focused"

    const-string v1, "true"

    invoke-static {p0, p1, v0, v1}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->event(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;)V

    .line 43
    :cond_0
    return-void
.end method
