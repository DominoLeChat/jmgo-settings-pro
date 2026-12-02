.class final Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;
.super Landroid/widget/LinearLayout;
.source "OtaGuardUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/OtaGuardUi;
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
    .locals 4

    .line 16
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 14
    new-instance v0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel$1;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel$1;-><init>(Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->tick:Ljava/lang/Runnable;

    .line 16
    const-string v0, "settingsplus_ota_guard_panel"

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->setOrientation(I)V

    const/16 v1, 0x10

    const/16 v2, 0xc

    invoke-virtual {p0, v1, v2, v1, v2}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->setPadding(IIII)V

    .line 17
    new-instance v1, Landroid/widget/Switch;

    invoke-direct {v1, p1}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->toggle:Landroid/widget/Switch;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->toggle:Landroid/widget/Switch;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s461:Ljava/lang/String;

    const-string v3, "Block firmware updates (beta)"

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/OtaGuardUi;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 18
    iget-object v1, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->toggle:Landroid/widget/Switch;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setTextColor(I)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->toggle:Landroid/widget/Switch;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setTextSize(F)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->toggle:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setFocusable(Z)V

    .line 19
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->status:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->status:Landroid/widget/TextView;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 20
    iget-object v0, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->toggle:Landroid/widget/Switch;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->status:Landroid/widget/TextView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 21
    iget-object v0, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->toggle:Landroid/widget/Switch;

    new-instance v1, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 32
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$com-jmgo-setting-recovery-OtaGuardUi$Panel(Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 28
    const/4 p2, 0x0

    const/4 p3, 0x0

    const/4 v0, 0x1

    invoke-static {p1, v0, p2, p3}, Lcom/jmgo/setting/recovery/OtaGuardController;->apply(Landroid/content/Context;ZZLjava/lang/Runnable;)Z

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->refresh()V

    return-void
.end method

.method synthetic lambda$new$1$com-jmgo-setting-recovery-OtaGuardUi$Panel(Landroid/content/Context;Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 22
    iget-boolean p2, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->updating:Z

    if-eqz p2, :cond_0

    return-void

    .line 23
    :cond_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->refresh()V

    .line 24
    const/4 p2, 0x0

    if-eqz p3, :cond_1

    .line 25
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 26
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s462:Ljava/lang/String;

    const-string v1, "Disable OTA"

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OtaGuardUi;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    .line 27
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s463:Ljava/lang/String;

    const-string v1, "Experimental OEM OTA flag. Running updater may cache its previous value; boot ordering is not guaranteed. Do not use during an update. Does not cancel a downloaded or running update. Security updates may also be deferred."

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OtaGuardUi;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    new-instance v0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;Landroid/content/Context;)V

    .line 28
    const p1, 0x104000a

    invoke-virtual {p3, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 29
    const/high16 p3, 0x1040000

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_0

    .line 30
    :cond_1
    const/4 p3, 0x0

    invoke-static {p1, p3, p3, p2}, Lcom/jmgo/setting/recovery/OtaGuardController;->apply(Landroid/content/Context;ZZLjava/lang/Runnable;)Z

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->refresh()V

    .line 31
    :goto_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 46
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    return-void
.end method

.method refresh()V
    .locals 8

    .line 34
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/OtaGuardController;->supported(Landroid/content/Context;)Z

    move-result v1

    .line 35
    invoke-static {v0}, Lcom/jmgo/setting/recovery/OtaGuardController;->requested(Landroid/content/Context;)Z

    move-result v0

    sget-object v2, Lcom/jmgo/setting/recovery/OtaGuardController;->observed:Ljava/lang/String;

    invoke-static {v2}, Lcom/jmgo/setting/recovery/OtaGuardPolicy;->blocked(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {}, Lcom/jmgo/setting/recovery/OtaGuardController;->observe()V

    .line 36
    sget-object v3, Lcom/jmgo/setting/recovery/OtaGuardController;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    .line 37
    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->updating:Z

    iget-object v5, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->toggle:Landroid/widget/Switch;

    const/4 v6, 0x0

    if-nez v0, :cond_1

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v7, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v7, 0x1

    :goto_1
    invoke-virtual {v5, v7}, Landroid/widget/Switch;->setChecked(Z)V

    iget-object v5, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->toggle:Landroid/widget/Switch;

    if-eqz v1, :cond_2

    if-nez v3, :cond_2

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    invoke-virtual {v5, v4}, Landroid/widget/Switch;->setEnabled(Z)V

    iput-boolean v6, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->updating:Z

    .line 38
    if-nez v1, :cond_3

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s464:Ljava/lang/String;

    const-string v3, "Updater version not verified"

    invoke-static {v1, v3}, Lcom/jmgo/setting/recovery/OtaGuardUi;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    .line 39
    :cond_3
    if-eqz v3, :cond_4

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s465:Ljava/lang/String;

    const-string v3, "Checking OEM flag\u2026"

    invoke-static {v1, v3}, Lcom/jmgo/setting/recovery/OtaGuardUi;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    .line 40
    :cond_4
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s466:Ljava/lang/String;

    const-string v3, "OTA flag off; updater state unverified"

    invoke-static {v1, v3}, Lcom/jmgo/setting/recovery/OtaGuardUi;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    .line 41
    :cond_5
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s467:Ljava/lang/String;

    const-string v3, "OTA flag on"

    goto :goto_3

    :cond_6
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s468:Ljava/lang/String;

    const-string v3, "Flag unset or unavailable"

    :goto_3
    invoke-static {v1, v3}, Lcom/jmgo/setting/recovery/OtaGuardUi;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 42
    :goto_4
    const-string v3, "failed"

    sget-object v4, Lcom/jmgo/setting/recovery/OtaGuardController;->message:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "\n"

    if-eqz v3, :cond_7

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s469:Ljava/lang/String;

    const-string v5, "Change not confirmed"

    invoke-static {v3, v5}, Lcom/jmgo/setting/recovery/OtaGuardUi;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 43
    :cond_7
    if-eqz v0, :cond_8

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s470:Ljava/lang/String;

    const-string v2, "Block requested but not confirmed"

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/OtaGuardUi;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 44
    :cond_8
    iget-object v0, p0, Lcom/jmgo/setting/recovery/OtaGuardUi$Panel;->status:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s471:Ljava/lang/String;

    const-string v3, "Reapplied at boot. No OTA blocking guarantee. Independent of Settings+ updates."

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/OtaGuardUi;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    return-void
.end method
