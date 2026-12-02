.class final Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;
.super Landroid/widget/LinearLayout;
.source "HdrScreenControls.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/HdrScreenControls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Panel"
.end annotation


# instance fields
.field busy:Z

.field final keys:[Landroid/widget/Button;

.field pendingRefresh:Z

.field final state:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 8

    .line 90
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 87
    const/4 v0, 0x4

    new-array v1, v0, [Landroid/widget/Button;

    iput-object v1, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->keys:[Landroid/widget/Button;

    .line 88
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->busy:Z

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->pendingRefresh:Z

    .line 91
    invoke-virtual {p0, v1}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->setOrientation(I)V

    const/16 v2, 0x11

    invoke-virtual {p0, v2}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->setGravity(I)V

    .line 92
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->state:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->state:Landroid/widget/TextView;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 93
    iget-object v2, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->state:Landroid/widget/TextView;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v2, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->state:Landroid/widget/TextView;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s182:Ljava/lang/String;

    const-string v5, "HDR: reading\u2026"

    invoke-static {v4, v5}, Lcom/jmgo/setting/recovery/HdrScreenControls;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    iget-object v2, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->state:Landroid/widget/TextView;

    const/16 v4, 0xc

    invoke-virtual {v2, v4, v1, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 95
    iget-object v2, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->state:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2, v4}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s183:Ljava/lang/String;

    const-string v4, "Size \u2212"

    invoke-static {v2, v4}, Lcom/jmgo/setting/recovery/HdrScreenControls;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s184:Ljava/lang/String;

    const-string v6, "Size +"

    invoke-static {v4, v6}, Lcom/jmgo/setting/recovery/HdrScreenControls;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 97
    const-string v6, "Gain \u2212"

    invoke-static {v6, v6}, Lcom/jmgo/setting/recovery/HdrScreenControls;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "Gain +"

    invoke-static {v7, v7}, Lcom/jmgo/setting/recovery/HdrScreenControls;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v2, v4, v6, v7}, [Ljava/lang/String;

    move-result-object v2

    .line 98
    move v4, v1

    :goto_0
    if-ge v4, v0, :cond_0

    .line 99
    nop

    .line 100
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    aget-object v7, v2, v4

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v6, v3}, Landroid/widget/Button;->setTextSize(F)V

    .line 101
    invoke-virtual {v6, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setFocusable(Z)V

    .line 102
    invoke-virtual {v6, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 103
    new-instance v7, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda1;

    invoke-direct {v7, p0, v4}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;I)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    iget-object v7, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->keys:[Landroid/widget/Button;

    aput-object v6, v7, v4

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v6, v7}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 106
    :cond_0
    return-void
.end method


# virtual methods
.method change(ZI)V
    .locals 2

    .line 137
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->busy:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/jmgo/setting/recovery/HdrScreenControls;->access$200()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 138
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->busy:Z

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->enable(Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;)V

    .line 139
    invoke-static {}, Lcom/jmgo/setting/recovery/HdrScreenControls;->access$100()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda4;-><init>(Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;ZI)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 158
    return-void

    .line 137
    :cond_1
    :goto_0
    return-void
.end method

.method enable(Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;)V
    .locals 5

    .line 108
    iget-object v0, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->keys:[Landroid/widget/Button;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-boolean v2, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->busy:Z

    const/4 v3, 0x1

    if-nez v2, :cond_0

    if-eqz p1, :cond_0

    iget v2, p1, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->size:I

    const/16 v4, 0x3c

    if-le v2, v4, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 109
    iget-object v0, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->keys:[Landroid/widget/Button;

    aget-object v0, v0, v3

    iget-boolean v2, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->busy:Z

    if-nez v2, :cond_1

    if-eqz p1, :cond_1

    iget v2, p1, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->size:I

    const/16 v4, 0x12c

    if-ge v2, v4, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 110
    iget-object v0, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->keys:[Landroid/widget/Button;

    const/4 v2, 0x2

    aget-object v0, v0, v2

    iget-boolean v2, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->busy:Z

    if-nez v2, :cond_2

    if-eqz p1, :cond_2

    iget v2, p1, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->gain:I

    const/4 v4, 0x5

    if-le v2, v4, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    move v2, v1

    :goto_2
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 111
    iget-object v0, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->keys:[Landroid/widget/Button;

    const/4 v2, 0x3

    aget-object v0, v0, v2

    iget-boolean v2, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->busy:Z

    if-nez v2, :cond_3

    if-eqz p1, :cond_3

    iget p1, p1, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->gain:I

    const/16 v2, 0x14

    if-ge p1, v2, :cond_3

    move v1, v3

    :cond_3
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 112
    return-void
.end method

.method finish(Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;Ljava/lang/String;)V
    .locals 2

    .line 132
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->busy:Z

    .line 133
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->show(Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;Ljava/lang/String;)V

    .line 134
    :cond_0
    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->pendingRefresh:Z

    if-eqz p1, :cond_1

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->pendingRefresh:Z

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->refresh()V

    .line 135
    :cond_1
    return-void
.end method

.method synthetic lambda$change$3$com-jmgo-setting-recovery-HdrScreenControls$Panel(Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;Ljava/lang/String;)V
    .locals 0

    .line 156
    invoke-virtual {p0, p1, p2}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->finish(Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$change$4$com-jmgo-setting-recovery-HdrScreenControls$Panel(ZI)V
    .locals 5

    .line 140
    nop

    .line 141
    nop

    .line 143
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Lcom/jmgo/setting/recovery/HdrScreenControls$BinderBackend;

    invoke-direct {v2, v0}, Lcom/jmgo/setting/recovery/HdrScreenControls$BinderBackend;-><init>(Lcom/jmgo/setting/recovery/HdrScreenControls$1;)V

    .line 144
    invoke-static {v2, p1, p2}, Lcom/jmgo/setting/recovery/HdrScreenParams;->request(Lcom/jmgo/setting/recovery/HdrScreenParams$Backend;ZI)Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;

    move-result-object p1

    .line 146
    move p2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge p2, v3, :cond_3

    .line 147
    if-lez p2, :cond_0

    const-wide/16 v3, 0xc8

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 148
    :cond_0
    invoke-static {v2}, Lcom/jmgo/setting/recovery/HdrScreenParams;->readDynamic(Lcom/jmgo/setting/recovery/HdrScreenParams$Backend;)Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;

    move-result-object v0

    .line 149
    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/HdrScreenParams;->confirmed(Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_1

    const/4 p1, 0x1

    move v1, p1

    goto :goto_1

    .line 150
    :cond_1
    if-nez p1, :cond_2

    goto :goto_1

    .line 146
    :cond_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 152
    :cond_3
    :goto_1
    goto :goto_2

    :catch_0
    move-exception p1

    const-string p2, "JMGO_HDR_SCREEN_3826"

    const-string v2, "HDR screen change not confirmed"

    invoke-static {p2, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 153
    :goto_2
    nop

    .line 154
    if-eqz v1, :cond_4

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s185:Ljava/lang/String;

    const-string p2, "Applied"

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/HdrScreenControls;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    .line 155
    :cond_4
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s186:Ljava/lang/String;

    const-string p2, "Not confirmed"

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/HdrScreenControls;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 156
    :goto_3
    new-instance p2, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0, v0, p1}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda2;-><init>(Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->post(Ljava/lang/Runnable;)Z

    .line 157
    return-void
.end method

.method synthetic lambda$new$0$com-jmgo-setting-recovery-HdrScreenControls$Panel(ILandroid/view/View;)V
    .locals 2

    .line 103
    const/4 p2, 0x1

    const/4 v0, 0x2

    if-ge p1, v0, :cond_0

    move v1, p2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    rem-int/2addr p1, v0

    if-nez p1, :cond_1

    const/4 p2, -0x1

    :cond_1
    invoke-virtual {p0, v1, p2}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->change(ZI)V

    return-void
.end method

.method synthetic lambda$refresh$1$com-jmgo-setting-recovery-HdrScreenControls$Panel(Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;)V
    .locals 1

    .line 128
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->finish(Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$refresh$2$com-jmgo-setting-recovery-HdrScreenControls$Panel()V
    .locals 4

    .line 124
    nop

    .line 125
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lcom/jmgo/setting/recovery/HdrScreenControls$BinderBackend;

    invoke-direct {v1, v0}, Lcom/jmgo/setting/recovery/HdrScreenControls$BinderBackend;-><init>(Lcom/jmgo/setting/recovery/HdrScreenControls$1;)V

    invoke-static {v1}, Lcom/jmgo/setting/recovery/HdrScreenParams;->readDynamic(Lcom/jmgo/setting/recovery/HdrScreenParams$Backend;)Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 126
    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "JMGO_HDR_SCREEN_3826"

    const-string v3, "read HDR screen"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 127
    :goto_0
    nop

    .line 128
    new-instance v1, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;)V

    invoke-virtual {p0, v1}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->post(Ljava/lang/Runnable;)Z

    .line 129
    return-void
.end method

.method refresh()V
    .locals 2

    .line 120
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 121
    :cond_0
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->busy:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->pendingRefresh:Z

    return-void

    .line 122
    :cond_1
    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->busy:Z

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->enable(Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;)V

    .line 123
    invoke-static {}, Lcom/jmgo/setting/recovery/HdrScreenControls;->access$100()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel$$ExternalSyntheticLambda3;-><init>(Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 130
    return-void
.end method

.method show(Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;Ljava/lang/String;)V
    .locals 6

    .line 114
    if-nez p1, :cond_0

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s187:Ljava/lang/String;

    const-string v1, "HDR: select Dynamic / data unavailable"

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/HdrScreenControls;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 116
    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v1, p1, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->size:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p1, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->gain:I

    int-to-double v2, v2

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "HDR  %d\u2033  \u00b7  Gain %.1f"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 117
    :goto_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->state:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p2, :cond_1

    const-string p2, ""

    goto :goto_1

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "  \u00b7  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_1
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->enable(Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;)V

    .line 118
    return-void
.end method
