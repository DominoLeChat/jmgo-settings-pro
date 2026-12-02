.class final Lcom/jmgo/setting/recovery/AirMouseSettings$Page;
.super Ljava/lang/Object;
.source "AirMouseSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/AirMouseSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Page"
.end annotation


# instance fields
.field final c:Landroid/content/Context;

.field calibrate:Landroid/view/View;

.field calibrating:Z

.field cancel:Landroid/view/View;

.field capture:Landroid/view/View;

.field final group:Landroid/widget/LinearLayout;

.field minus:Landroid/view/View;

.field plus:Landroid/view/View;

.field reset:Landroid/view/View;

.field step:I

.field stepInfo:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 1

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->calibrating:Z

    .line 145
    iput v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->step:I

    .line 146
    iput-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->c:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->group:Landroid/widget/LinearLayout;

    return-void
.end method

.method private begin()V
    .locals 4

    .line 167
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->calibrating:Z

    if-eqz v0, :cond_0

    return-void

    .line 168
    :cond_0
    new-instance v0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {v0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->startCalibration(Lcom/jmgo/setting/recovery/AirMouseIntegrated$CalibrationListener;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 169
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->calibrate:Landroid/view/View;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s17:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$300(Landroid/view/View;Ljava/lang/String;)V

    return-void

    .line 171
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->calibrating:Z

    const/4 v0, 0x0

    iput v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->step:I

    .line 173
    :try_start_0
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->clear()V

    .line 174
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->c:Landroid/content/Context;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s18:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s19:Ljava/lang/String;

    new-instance v3, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda5;-><init>(Lcom/jmgo/setting/recovery/AirMouseSettings$Page;)V

    invoke-static {v0, v1, v2, v3}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->stepInfo:Landroid/view/View;

    .line 175
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->c:Landroid/content/Context;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s20:Ljava/lang/String;

    const-string v2, "OK"

    new-instance v3, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda6;-><init>(Lcom/jmgo/setting/recovery/AirMouseSettings$Page;)V

    invoke-static {v0, v1, v2, v3}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->capture:Landroid/view/View;

    .line 176
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->c:Landroid/content/Context;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s21:Ljava/lang/String;

    const-string v2, ""

    new-instance v3, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda7;-><init>(Lcom/jmgo/setting/recovery/AirMouseSettings$Page;)V

    invoke-static {v0, v1, v2, v3}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->cancel:Landroid/view/View;

    .line 177
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->group:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->stepInfo:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$100(Landroid/widget/LinearLayout;Landroid/view/View;)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->group:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->capture:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$100(Landroid/widget/LinearLayout;Landroid/view/View;)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->group:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->cancel:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$100(Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 178
    new-instance v0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda8;-><init>(Lcom/jmgo/setting/recovery/AirMouseSettings$Page;)V

    invoke-static {v0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->setCalibrationListener(Lcom/jmgo/setting/recovery/AirMouseIntegrated$CalibrationListener;)V

    .line 200
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->stepInfo:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 201
    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "JMGO_V70_MOUSE_SETTINGS"

    const-string v2, "Calibration UI failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->stop()V

    .line 202
    :goto_0
    return-void
.end method

.method private capture()V
    .locals 2

    .line 203
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->calibrating:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->step:I

    const/4 v1, 0x2

    if-gt v0, v1, :cond_0

    .line 204
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->capture:Landroid/view/View;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s22:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$300(Landroid/view/View;Ljava/lang/String;)V

    iget v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->step:I

    invoke-static {v0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->captureCalibration(I)V

    .line 205
    :cond_0
    return-void
.end method

.method private clear()V
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->group:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    return-void
.end method

.method static synthetic lambda$begin$4(IZLjava/lang/String;)V
    .locals 0

    .line 168
    return-void
.end method

.method private stop()V
    .locals 3

    .line 207
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->calibrating:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->cancelCalibration()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->calibrating:Z

    .line 208
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->build()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "JMGO_V70_MOUSE_SETTINGS"

    const-string v2, "Restore rows failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 209
    :goto_0
    return-void
.end method


# virtual methods
.method build()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 149
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->calibrating:Z

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->clear()V

    .line 150
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->c:Landroid/content/Context;

    new-instance v1, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/AirMouseSettings$Page;)V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s23:Ljava/lang/String;

    const-string v3, "\u221210%"

    invoke-static {v0, v2, v3, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->minus:Landroid/view/View;

    .line 151
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->c:Landroid/content/Context;

    new-instance v1, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/AirMouseSettings$Page;)V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s24:Ljava/lang/String;

    const-string v3, "+10%"

    invoke-static {v0, v2, v3, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->plus:Landroid/view/View;

    .line 152
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->c:Landroid/content/Context;

    new-instance v1, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda2;-><init>(Lcom/jmgo/setting/recovery/AirMouseSettings$Page;)V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s25:Ljava/lang/String;

    const-string v3, "100%"

    invoke-static {v0, v2, v3, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->reset:Landroid/view/View;

    .line 153
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->c:Landroid/content/Context;

    new-instance v1, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page$$ExternalSyntheticLambda3;-><init>(Lcom/jmgo/setting/recovery/AirMouseSettings$Page;)V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s26:Ljava/lang/String;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s27:Ljava/lang/String;

    invoke-static {v0, v2, v3, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->calibrate:Landroid/view/View;

    .line 154
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->group:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->minus:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$100(Landroid/widget/LinearLayout;Landroid/view/View;)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->group:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->plus:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$100(Landroid/widget/LinearLayout;Landroid/view/View;)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->group:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->reset:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$100(Landroid/widget/LinearLayout;Landroid/view/View;)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->group:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->calibrate:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$100(Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 155
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->minus:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 156
    return-void
.end method

.method change(Z)V
    .locals 5

    .line 164
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->getGain(Landroid/content/Context;)D

    move-result-wide v1

    if-eqz p1, :cond_0

    const-wide v3, 0x3ff199999999999aL    # 1.1

    goto :goto_0

    :cond_0
    const-wide v3, 0x3fed1745d1745d17L    # 0.9090909090909091

    :goto_0
    mul-double/2addr v1, v3

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$400(Landroid/content/Context;D)V

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->refresh()V

    .line 165
    return-void
.end method

.method synthetic lambda$begin$5$com-jmgo-setting-recovery-AirMouseSettings$Page()V
    .locals 0

    .line 174
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->capture()V

    return-void
.end method

.method synthetic lambda$begin$6$com-jmgo-setting-recovery-AirMouseSettings$Page()V
    .locals 0

    .line 175
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->capture()V

    return-void
.end method

.method synthetic lambda$begin$7$com-jmgo-setting-recovery-AirMouseSettings$Page()V
    .locals 0

    .line 176
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->stop()V

    return-void
.end method

.method synthetic lambda$begin$8$com-jmgo-setting-recovery-AirMouseSettings$Page(IZLjava/lang/String;)V
    .locals 1

    .line 179
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->calibrating:Z

    if-nez v0, :cond_0

    return-void

    .line 180
    :cond_0
    if-nez p2, :cond_1

    .line 181
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->stepInfo:Landroid/view/View;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s28:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$300(Landroid/view/View;Ljava/lang/String;)V

    return-void

    .line 183
    :cond_1
    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->step:I

    .line 184
    iget p1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->step:I

    const/4 p3, 0x3

    if-ne p1, p3, :cond_2

    .line 186
    const/4 p1, 0x0

    :try_start_0
    iget-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->c:Landroid/content/Context;

    invoke-static {p2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->saveManual(Landroid/content/Context;)V

    .line 187
    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->calibrating:Z

    .line 188
    iget-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->stepInfo:Landroid/view/View;

    sget-object p3, Lcom/jmgo/setting/plus/Tr;->s29:Ljava/lang/String;

    invoke-static {p2, p3}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$300(Landroid/view/View;Ljava/lang/String;)V

    .line 189
    iget-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->capture:Landroid/view/View;

    sget-object p3, Lcom/jmgo/setting/plus/Tr;->s30:Ljava/lang/String;

    invoke-static {p2, p3}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$300(Landroid/view/View;Ljava/lang/String;)V

    .line 190
    const-string p2, "JMGO_V70_MOUSE_SETTINGS"

    const-string p3, "MANUAL_CAL_DONE"

    invoke-static {p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 191
    :catchall_0
    move-exception p2

    .line 192
    iget-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->stepInfo:Landroid/view/View;

    sget-object p3, Lcom/jmgo/setting/plus/Tr;->s31:Ljava/lang/String;

    invoke-static {p2, p3}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$300(Landroid/view/View;Ljava/lang/String;)V

    invoke-static {}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->cancelCalibration()V

    .line 193
    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->calibrating:Z

    .line 194
    :goto_0
    goto :goto_2

    .line 196
    :cond_2
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->stepInfo:Landroid/view/View;

    iget p3, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->step:I

    if-ne p3, p2, :cond_3

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s32:Ljava/lang/String;

    goto :goto_1

    :cond_3
    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s33:Ljava/lang/String;

    :goto_1
    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$300(Landroid/view/View;Ljava/lang/String;)V

    .line 197
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->capture:Landroid/view/View;

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s34:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$300(Landroid/view/View;Ljava/lang/String;)V

    .line 199
    :goto_2
    return-void
.end method

.method synthetic lambda$build$0$com-jmgo-setting-recovery-AirMouseSettings$Page()V
    .locals 1

    .line 150
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->change(Z)V

    return-void
.end method

.method synthetic lambda$build$1$com-jmgo-setting-recovery-AirMouseSettings$Page()V
    .locals 1

    .line 151
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->change(Z)V

    return-void
.end method

.method synthetic lambda$build$2$com-jmgo-setting-recovery-AirMouseSettings$Page()V
    .locals 3

    .line 152
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->c:Landroid/content/Context;

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$400(Landroid/content/Context;D)V

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->refresh()V

    return-void
.end method

.method synthetic lambda$build$3$com-jmgo-setting-recovery-AirMouseSettings$Page()V
    .locals 0

    .line 153
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->begin()V

    return-void
.end method

.method refresh()V
    .locals 3

    .line 158
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->calibrating:Z

    if-eqz v0, :cond_0

    return-void

    .line 159
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->minus:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->minus:Landroid/view/View;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->c:Landroid/content/Context;

    invoke-static {v2}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$200(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 \u221210%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$300(Landroid/view/View;Ljava/lang/String;)V

    .line 160
    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->plus:Landroid/view/View;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->plus:Landroid/view/View;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->c:Landroid/content/Context;

    invoke-static {v2}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$200(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 +10%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$300(Landroid/view/View;Ljava/lang/String;)V

    .line 161
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NATIVE_GAIN "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseSettings$Page;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->access$200(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO_V70_MOUSE_SETTINGS"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    return-void
.end method
