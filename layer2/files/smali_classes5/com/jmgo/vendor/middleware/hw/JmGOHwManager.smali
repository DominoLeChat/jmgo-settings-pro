.class public Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;
.super Ljava/lang/Object;
.source "JmGOHwManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "JmGOHwManager"

.field public static final debug:Z

.field private static mInstance:Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;


# instance fields
.field private IService:Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 25
    const-string v0, "persist.hippo.debug.hw"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    sput-boolean v1, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    return-void
.end method

.method protected constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->IService:Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    .line 30
    return-void
.end method

.method public static getInstance()Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 34
    const-class v0, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;

    monitor-enter v0

    .line 35
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->mInstance:Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;

    if-nez v1, :cond_0

    .line 36
    new-instance v1, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;

    invoke-direct {v1}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;-><init>()V

    sput-object v1, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->mInstance:Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;

    .line 38
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    sget-object v0, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->mInstance:Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;

    return-object v0

    .line 38
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method


# virtual methods
.method public amp_channel_switch(I)I
    .locals 5
    .param p1, "val"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 575
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 576
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->amp_channel_switch(I)I

    move-result v2

    .line 577
    .local v2, "ret":I
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "amp_channel_switch: val"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 578
    :cond_0
    return v2

    .line 579
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":I
    :catch_0
    move-exception v1

    .line 580
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 582
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, -0x1

    return v0
.end method

.method public amp_getEq()Ljava/lang/String;
    .locals 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 641
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 642
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->amp_getEq()Ljava/lang/String;

    move-result-object v2

    .line 643
    .local v2, "ret":Ljava/lang/String;
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "amp_getEq  ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 644
    :cond_0
    return-object v2

    .line 645
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 646
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 648
    .end local v1    # "e":Ljava/lang/Exception;
    const-string v0, ""

    return-object v0
.end method

.method public amp_setEq(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 628
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 629
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->amp_setEq(Ljava/lang/String;)Z

    move-result v2

    .line 630
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "amp_setEq: val"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 631
    :cond_0
    return v2

    .line 632
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 633
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 635
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public amp_setInit(I)I
    .locals 5
    .param p1, "val"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 405
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 406
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->amp_setInit(I)I

    move-result v2

    .line 407
    .local v2, "ret":I
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "amp_setInit: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 408
    :cond_0
    return v2

    .line 409
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":I
    :catch_0
    move-exception v1

    .line 410
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public color_getChdata()Ljava/lang/String;
    .locals 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 615
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 616
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->color_getChdata()Ljava/lang/String;

    move-result-object v2

    .line 617
    .local v2, "ret":Ljava/lang/String;
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "color_getChdata:  ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 618
    :cond_0
    return-object v2

    .line 619
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 620
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 622
    .end local v1    # "e":Ljava/lang/Exception;
    const-string v0, ""

    return-object v0
.end method

.method public color_setAgain(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 602
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 603
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->color_setAgain(Ljava/lang/String;)Z

    move-result v2

    .line 604
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setActuatorEnable: val"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 605
    :cond_0
    return v2

    .line 606
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 607
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 609
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public color_setAtime(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 589
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 590
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setActuatorEnable(Ljava/lang/String;)Z

    move-result v2

    .line 591
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setActuatorEnable: val"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 592
    :cond_0
    return v2

    .line 593
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 594
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 596
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public controlFocus(II)V
    .locals 5
    .param p1, "val"    # I
    .param p2, "step"    # I

    .line 432
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 433
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1, p2}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->motor_setControl(II)Z

    move-result v2

    .line 434
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "controlFocus: val"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " step:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 437
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :cond_0
    goto :goto_0

    .line 435
    :catch_0
    move-exception v1

    .line 436
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method public dlp_getBrightness()Ljava/lang/String;
    .locals 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 73
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 74
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_getBrightness()Ljava/lang/String;

    move-result-object v2

    .line 75
    .local v2, "ret":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_getBrightness: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    return-object v2

    .line 77
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 78
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public dlp_getDlpVersion()Ljava/lang/String;
    .locals 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 261
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 262
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_getDlpVersion()Ljava/lang/String;

    move-result-object v2

    .line 263
    .local v2, "ret":Ljava/lang/String;
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_getDlpVersion: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 264
    :cond_0
    return-object v2

    .line 265
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 266
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public dlp_getImageFreeze()Ljava/lang/String;
    .locals 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 287
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 288
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_getImageFreeze()Ljava/lang/String;

    move-result-object v2

    .line 289
    .local v2, "ret":Ljava/lang/String;
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_getImageFreeze: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 290
    :cond_0
    return-object v2

    .line 291
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 292
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public dlp_getLook()Ljava/lang/String;
    .locals 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 300
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 301
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_getLook()Ljava/lang/String;

    move-result-object v2

    .line 302
    .local v2, "ret":Ljava/lang/String;
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_getLook: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 303
    :cond_0
    return-object v2

    .line 304
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 305
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public dlp_getSnNumber()Ljava/lang/String;
    .locals 5

    .line 274
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 275
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_getSnNumber()Ljava/lang/String;

    move-result-object v2

    .line 276
    .local v2, "ret":Ljava/lang/String;
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_getSnNumber: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 277
    :cond_0
    return-object v2

    .line 278
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 279
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 281
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public dlp_set3DEnable(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 562
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 563
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_set3DEnable(Ljava/lang/String;)Z

    move-result v2

    .line 564
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_set3DEnable: val"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 565
    :cond_0
    return v2

    .line 566
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 567
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 569
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlp_setActuatorEnable(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 549
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 550
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setActuatorEnable(Ljava/lang/String;)Z

    move-result v2

    .line 551
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setActuatorEnable: val"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 552
    :cond_0
    return v2

    .line 553
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 554
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlp_setBrightness(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 86
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 87
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setBrightness(Ljava/lang/String;)Z

    move-result v2

    .line 88
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setBrightness: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    :cond_0
    return v2

    .line 90
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 91
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlp_setCurtain(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;

    .line 164
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 165
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setCurtain(Ljava/lang/String;)Z

    move-result v2

    .line 166
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setCurtain: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 167
    :cond_0
    return v2

    .line 168
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 169
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlp_setDisplaySize(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 177
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 178
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setDisplaySize(Ljava/lang/String;)Z

    move-result v2

    .line 179
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setDisplaySize: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 180
    :cond_0
    return v2

    .line 181
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 182
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlp_setDlpEnable(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 221
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 222
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setDlpEnable(Ljava/lang/String;)Z

    move-result v2

    .line 223
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setDlpEnable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 224
    :cond_0
    return v2

    .line 225
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 226
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlp_setDutyCycles(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;

    .line 195
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 196
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setDutyCycles(Ljava/lang/String;)Z

    move-result v2

    .line 197
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setDutyCycles: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 198
    :cond_0
    return v2

    .line 199
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 200
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlp_setFlip(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 99
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 100
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setFlip(Ljava/lang/String;)Z

    move-result v2

    .line 101
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setFlip: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 102
    :cond_0
    return v2

    .line 103
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 104
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlp_setFreeze(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 151
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 152
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setFreeze(Ljava/lang/String;)Z

    move-result v2

    .line 153
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setFreeze: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 154
    :cond_0
    return v2

    .line 155
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 156
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlp_setGalvanometerEnable(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 235
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 236
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setGalvanometerEnable(Ljava/lang/String;)Z

    move-result v2

    .line 237
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setGalvanometerEnable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 238
    :cond_0
    return v2

    .line 239
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 240
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlp_setGalvanometerPatten(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 248
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 249
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setGalvanometerPatten(Ljava/lang/String;)Z

    move-result v2

    .line 250
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setGalvanometerPatten: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 251
    :cond_0
    return v2

    .line 252
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 253
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlp_setKeyStone(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 112
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 113
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setKeyStone(Ljava/lang/String;)Z

    move-result v2

    .line 114
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setKeyStone: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 115
    :cond_0
    return v2

    .line 116
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 117
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlp_setLook(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 125
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 126
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setLook(Ljava/lang/String;)Z

    move-result v2

    .line 127
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setLook: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 128
    :cond_0
    return v2

    .line 129
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 130
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlp_setResolution(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 59
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 60
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setResolution(Ljava/lang/String;)Z

    move-result v2

    .line 61
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setResolution: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 62
    :cond_0
    return v2

    .line 63
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 64
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlp_setSnNumber(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;

    .line 208
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 209
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setSnNumber(Ljava/lang/String;)Z

    move-result v2

    .line 210
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setSnNumber: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 211
    :cond_0
    return v2

    .line 212
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 213
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlp_setSource(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 138
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 139
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setSource(Ljava/lang/String;)Z

    move-result v2

    .line 140
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setSource: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 141
    :cond_0
    return v2

    .line 142
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 143
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public dlpinit()V
    .locals 0

    .line 654
    return-void
.end method

.method public fan_getTachometer()Ljava/lang/String;
    .locals 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 484
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 485
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->fan_getTachometer()Ljava/lang/String;

    move-result-object v2

    .line 486
    .local v2, "ret":Ljava/lang/String;
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "fan_getTachometer: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 487
    :cond_0
    return-object v2

    .line 488
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 489
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 491
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public fan_setDuty(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 445
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 446
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->fan_setDuty(Ljava/lang/String;)Z

    move-result v2

    .line 447
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "fan_setDuty: val"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 448
    :cond_0
    return v2

    .line 449
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 450
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 452
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public fan_setPower(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 458
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 459
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->fan_setPower(Ljava/lang/String;)Z

    move-result v2

    .line 460
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "fan_setPower: val"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 461
    :cond_0
    return v2

    .line 462
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 463
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 465
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public fan_setReset(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;

    .line 471
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 472
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->fan_setReset(Ljava/lang/String;)Z

    move-result v2

    .line 473
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "fan_setReset: val"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 474
    :cond_0
    return v2

    .line 475
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 476
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 478
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .locals 3

    .line 43
    invoke-static {}, Lcom/jmgo/vendor/middleware/utils/CheckCallerPermission;->hasSysSignature()Z

    .line 44
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->IService:Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    if-nez v0, :cond_0

    .line 46
    const/4 v0, 0x1

    :try_start_0
    invoke-static {v0}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->getService(Z)Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->IService:Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 50
    goto :goto_0

    .line 47
    :catch_0
    move-exception v0

    .line 48
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "E:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOHwManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->IService:Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    return-object v0
.end method

.method public getIIOData(Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;)Ljava/util/ArrayList;
    .locals 3
    .param p1, "type"    # Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 674
    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v0

    invoke-virtual {p1}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;->ordinal()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->get_iio_data(I)Ljava/util/ArrayList;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 675
    .local v0, "a":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Float;>;"
    return-object v0

    .line 676
    .end local v0    # "a":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Float;>;"
    :catch_0
    move-exception v0

    .line 677
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JmGOHwManager"

    invoke-static {v2, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 679
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public led_getEnable()Ljava/lang/String;
    .locals 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 524
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 525
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->led_getEnable()Ljava/lang/String;

    move-result-object v2

    .line 526
    .local v2, "ret":Ljava/lang/String;
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "led_setEnable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 527
    :cond_0
    return-object v2

    .line 528
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 529
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 531
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public led_setEnable(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 511
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 512
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->led_setEnable(Ljava/lang/String;)Z

    move-result v2

    .line 513
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "led_setEnable: val"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 514
    :cond_0
    return v2

    .line 515
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 516
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 518
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public led_setMode(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;

    .line 498
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 499
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->led_setMode(Ljava/lang/String;)Z

    move-result v2

    .line 500
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "led_setMode: val"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 501
    :cond_0
    return v2

    .line 502
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 503
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 505
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public motor_setControl(II)Z
    .locals 5
    .param p1, "cmd"    # I
    .param p2, "step"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 420
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 421
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1, p2}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->motor_setControl(II)Z

    move-result v2

    .line 422
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "motor_setControl@: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 423
    :cond_0
    return v2

    .line 424
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 425
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 427
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public native_dlp_setFreeze(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;

    .line 536
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 537
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->dlp_setFreeze(Ljava/lang/String;)Z

    move-result v2

    .line 538
    .local v2, "ret":Z
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlp_setFreeze: val"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 539
    return v2

    .line 540
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 541
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public readSysfs(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 663
    invoke-static {p1}, Lcom/jmgo/vendor/middleware/utils/Utility;->readSysfs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public thermal_getCommonTemperature(III)F
    .locals 5
    .param p1, "ch"    # I
    .param p2, "RValue"    # I
    .param p3, "BValue"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 391
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 392
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1, p2, p3}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->thermal_getCommonTemperature(III)F

    move-result v2

    .line 393
    .local v2, "ret":F
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "thermal_getCommonTemperature: ch:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", RValue:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", BValue"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 395
    :cond_0
    return v2

    .line 396
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":F
    :catch_0
    move-exception v1

    .line 397
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 399
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public thermal_getTemperature(I)I
    .locals 5
    .param p1, "ch"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 378
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 379
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->thermal_getTemperature(I)I

    move-result v2

    .line 380
    .local v2, "ret":I
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "thermal_getTemperature: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 381
    :cond_0
    return v2

    .line 382
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":I
    :catch_0
    move-exception v1

    .line 383
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public tof_getDelay()Ljava/lang/String;
    .locals 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 313
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 314
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->tof_getDelay()Ljava/lang/String;

    move-result-object v2

    .line 315
    .local v2, "ret":Ljava/lang/String;
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tof_getDelay: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 316
    :cond_0
    return-object v2

    .line 317
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 318
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public tof_getEnable()Ljava/lang/String;
    .locals 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 326
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 327
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->tof_getEnable()Ljava/lang/String;

    move-result-object v2

    .line 328
    .local v2, "ret":Ljava/lang/String;
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tof_getEnable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 329
    :cond_0
    return-object v2

    .line 330
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 331
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public tof_getResult()Ljava/lang/String;
    .locals 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 365
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 366
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->tof_getResult()Ljava/lang/String;

    move-result-object v2

    .line 367
    .local v2, "ret":Ljava/lang/String;
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tof_getResult: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 368
    :cond_0
    return-object v2

    .line 369
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 370
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public tof_setDelay(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 352
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 353
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->tof_setDelay(Ljava/lang/String;)Z

    move-result v2

    .line 354
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tof_setDelay: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 355
    :cond_0
    return v2

    .line 356
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 357
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public tof_setEnable(Ljava/lang/String;)Z
    .locals 5
    .param p1, "val"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 339
    const-string v0, "JmGOHwManager"

    :try_start_0
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getHwService()Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;

    move-result-object v1

    .line 340
    .local v1, "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    invoke-interface {v1, p1}, Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;->tof_setEnable(Ljava/lang/String;)Z

    move-result v2

    .line 341
    .local v2, "ret":Z
    sget-boolean v3, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->debug:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tof_setEnable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 342
    :cond_0
    return v2

    .line 343
    .end local v1    # "service":Landroid/hardware/jmgohardwaremanager/V1_0/IJmgohardwaremanager;
    .end local v2    # "ret":Z
    :catch_0
    move-exception v1

    .line 344
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "E:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public writeLowPowerMode(Ljava/lang/String;)Z
    .locals 1
    .param p1, "val"    # Ljava/lang/String;

    .line 189
    const/4 v0, 0x0

    return v0
.end method

.method public writeSysfs(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 658
    invoke-static {p1, p2}, Lcom/jmgo/vendor/middleware/utils/Utility;->writeSysfs(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
