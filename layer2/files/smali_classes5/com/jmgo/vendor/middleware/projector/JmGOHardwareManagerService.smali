.class public Lcom/jmgo/vendor/middleware/projector/JmGOHardwareManagerService;
.super Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;
.source "JmGOHardwareManagerService.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "JmGOHardwareManagerService"

.field private static mInstance:Lcom/jmgo/vendor/middleware/projector/JmGOHardwareManagerService;


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;-><init>()V

    .line 16
    return-void
.end method

.method public static getInstance()Lcom/jmgo/vendor/middleware/projector/JmGOHardwareManagerService;
    .locals 2

    .line 19
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOHardwareManagerService;

    monitor-enter v0

    .line 20
    :try_start_0
    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOHardwareManagerService;->mInstance:Lcom/jmgo/vendor/middleware/projector/JmGOHardwareManagerService;

    if-nez v1, :cond_0

    .line 21
    new-instance v1, Lcom/jmgo/vendor/middleware/projector/JmGOHardwareManagerService;

    invoke-direct {v1}, Lcom/jmgo/vendor/middleware/projector/JmGOHardwareManagerService;-><init>()V

    sput-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOHardwareManagerService;->mInstance:Lcom/jmgo/vendor/middleware/projector/JmGOHardwareManagerService;

    .line 23
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOHardwareManagerService;->mInstance:Lcom/jmgo/vendor/middleware/projector/JmGOHardwareManagerService;

    return-object v0

    .line 23
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method


# virtual methods
.method public color_getChdata()Ljava/lang/String;
    .locals 1

    .line 29
    invoke-super {p0}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->color_getChdata()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public dlp_setActuatorEnable(Ljava/lang/String;)Z
    .locals 1
    .param p1, "val"    # Ljava/lang/String;

    .line 49
    invoke-super {p0, p1}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->dlp_setActuatorEnable(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public fan_setDuty(Ljava/lang/String;)Z
    .locals 1
    .param p1, "val"    # Ljava/lang/String;

    .line 44
    invoke-super {p0, p1}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->fan_setDuty(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public getIIOData(Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;)Ljava/util/ArrayList;
    .locals 1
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

    .line 39
    invoke-super {p0, p1}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->getIIOData(Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public writeSysfs(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 34
    invoke-super {p0, p1, p2}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;->writeSysfs(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
