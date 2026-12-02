.class final Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;
.super Landroid/widget/LinearLayout;
.source "RegionGuardUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/RegionGuardUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Panel"
.end annotation


# instance fields
.field final status:Landroid/widget/TextView;

.field final tick:Ljava/lang/Runnable;

.field final toggle:Landroid/widget/Switch;

.field updating:Z


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 20
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 18
    new-instance v0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel$1;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel$1;-><init>(Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->tick:Ljava/lang/Runnable;

    .line 20
    const-string v0, "region_guard_panel"

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->setOrientation(I)V

    const/16 v1, 0x10

    const/16 v2, 0xc

    invoke-virtual {p0, v1, v2, v1, v2}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->setPadding(IIII)V

    .line 21
    new-instance v1, Landroid/widget/Switch;

    invoke-direct {v1, p1}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->toggle:Landroid/widget/Switch;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->toggle:Landroid/widget/Switch;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s548:Ljava/lang/String;

    const-string v3, "Network filter (Region Guard)"

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/RegionGuardUi;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 22
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->toggle:Landroid/widget/Switch;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setTextColor(I)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->toggle:Landroid/widget/Switch;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setTextSize(F)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->toggle:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setFocusable(Z)V

    .line 23
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->status:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->status:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->status:Landroid/widget/TextView;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 24
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s549:Ljava/lang/String;

    const-string v4, "Always-on VPN settings"

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/RegionGuardUi;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setFocusable(Z)V

    .line 25
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->toggle:Landroid/widget/Switch;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v3}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->status:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v3}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v0}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 26
    new-instance v0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 27
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->toggle:Landroid/widget/Switch;

    new-instance v1, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 45
    return-void
.end method

.method static synthetic lambda$new$0(Landroid/content/Context;Landroid/view/View;)V
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RegionGuardUi;->access$100(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$new$1$com-jmgo-setting-recovery-RegionGuardUi$Panel(Landroid/content/Context;Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 28
    iget-boolean p2, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->updating:Z

    if-eqz p2, :cond_0

    return-void

    .line 29
    :cond_0
    const-string p2, "toggle_requested"

    invoke-static {p3}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v1, p2, v0}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->event(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;)V

    .line 30
    if-eqz p3, :cond_1

    .line 32
    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-class p3, Lcom/jmgo/setting/recovery/RegionGuardConsentActivity;

    invoke-direct {p2, p1, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 p3, 0x10000000

    invoke-virtual {p2, p3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    goto :goto_0

    :catch_0
    move-exception p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    sput-object p3, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->error:Ljava/lang/String;

    const-string p3, "consent_launch"

    invoke-static {p1, v1, p3, p2}, Lcom/jmgo/setting/recovery/ProtectionSettingsActivity;->failure(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 35
    :cond_1
    invoke-static {p1}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->alwaysOn(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 36
    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s550:Ljava/lang/String;

    const-string p3, "Disable always-on VPN in Android settings first"

    invoke-static {p2, p3}, Lcom/jmgo/setting/recovery/RegionGuardUi;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x1

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 37
    invoke-static {p1}, Lcom/jmgo/setting/recovery/RegionGuardUi;->access$100(Landroid/content/Context;)V

    goto :goto_0

    .line 39
    :cond_2
    invoke-static {p1, v1}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->enable(Landroid/content/Context;Z)V

    .line 40
    new-instance p2, Landroid/content/Intent;

    const-class p3, Lcom/jmgo/setting/recovery/RegionGuardVpnService;

    invoke-direct {p2, p1, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, p2}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    .line 43
    :goto_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->refresh()V

    .line 44
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 59
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    return-void
.end method

.method refresh()V
    .locals 7

    .line 47
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->updating:Z

    .line 48
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->toggle:Landroid/widget/Switch;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->enabled(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setChecked(Z)V

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->updating:Z

    .line 49
    invoke-static {v0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->alwaysOn(Landroid/content/Context;)Z

    move-result v1

    .line 50
    invoke-static {v0}, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->lockdown(Landroid/content/Context;)Z

    move-result v0

    .line 51
    iget-object v2, p0, Lcom/jmgo/setting/recovery/RegionGuardUi$Panel;->status:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-boolean v4, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->active:Z

    if-eqz v4, :cond_0

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s551:Ljava/lang/String;

    const-string v5, "Filter active"

    goto :goto_0

    :cond_0
    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s552:Ljava/lang/String;

    const-string v5, "Filter inactive"

    :goto_0
    invoke-static {v4, v5}, Lcom/jmgo/setting/recovery/RegionGuardUi;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 52
    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s553:Ljava/lang/String;

    const-string v6, "Intercepted DNS queries: "

    invoke-static {v5, v6}, Lcom/jmgo/setting/recovery/RegionGuardUi;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v5, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->blocked:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 53
    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s554:Ljava/lang/String;

    const-string v6, "Local region-check responses: "

    invoke-static {v5, v6}, Lcom/jmgo/setting/recovery/RegionGuardUi;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v5, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->answered:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 54
    if-eqz v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s555:Ljava/lang/String;

    const-string v5, "Always-on VPN: enabled"

    goto :goto_1

    :cond_1
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s556:Ljava/lang/String;

    const-string v5, "Consider enabling always-on VPN"

    :goto_1
    invoke-static {v1, v5}, Lcom/jmgo/setting/recovery/RegionGuardUi;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 55
    const-string v3, ""

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s557:Ljava/lang/String;

    const-string v6, "Lockdown is incompatible with split routing"

    invoke-static {v5, v6}, Lcom/jmgo/setting/recovery/RegionGuardUi;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_2
    move-object v0, v3

    :goto_2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 56
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s558:Ljava/lang/String;

    const-string v5, "Experimental recovery on next check. Unlock is not guaranteed. Cloud functions may be unavailable."

    invoke-static {v1, v5}, Lcom/jmgo/setting/recovery/RegionGuardUi;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 57
    sget-object v1, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->error:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_3

    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lcom/jmgo/setting/recovery/RegionGuardVpnService;->error:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_3
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 51
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 58
    return-void
.end method
