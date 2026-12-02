.class public Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;
.super Ljava/lang/Object;
.source "JmGONodesUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "JmGONodesUtils"

.field private static mInstance:Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;


# instance fields
.field private mIJmGOTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;->mIJmGOTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    .line 19
    return-void
.end method

.method public static getInstance()Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;
    .locals 2

    .line 22
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;->mInstance:Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;

    if-nez v0, :cond_0

    .line 23
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;

    monitor-enter v0

    .line 24
    :try_start_0
    new-instance v1, Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;

    invoke-direct {v1}, Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;-><init>()V

    sput-object v1, Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;->mInstance:Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;

    .line 25
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 27
    :cond_0
    :goto_0
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;->mInstance:Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;

    return-object v0
.end method

.method public static openCameraResolution(II)I
    .locals 2
    .param p0, "w"    # I
    .param p1, "h"    # I

    .line 87
    const-string v0, "JmGONodesUtils"

    const-string v1, "openCameraResolutio THIS METHOD NOT IMPL"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    const/4 v0, -0x1

    return v0
.end method


# virtual methods
.method public controlMotor(II)Z
    .locals 2
    .param p1, "cmd"    # I
    .param p2, "step"    # I

    .line 106
    const-string v0, "JmGONodesUtils"

    const-string v1, "controlMotor THIS METHOD NOT IMPL"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    const/4 v0, 0x0

    return v0
.end method

.method public getCameraData()[B
    .locals 2

    .line 92
    const-string v0, "JmGONodesUtils"

    const-string v1, "getCameraData THIS METHOD NOT IMPL"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    const/4 v0, 0x0

    return-object v0
.end method

.method public getGpioStatus(I)I
    .locals 2
    .param p1, "gpioId"    # I

    .line 101
    const-string v0, "JmGONodesUtils"

    const-string v1, "getGpioStatus THIS METHOD NOT IMPL"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    const/4 v0, -0x1

    return v0
.end method

.method public getSarAdcLevel(I)I
    .locals 2
    .param p1, "value"    # I

    .line 73
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;->mIJmGOTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    if-nez v0, :cond_0

    .line 74
    invoke-static {}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getInstance()Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/vendor/middleware/server/JmGOServiceManager;->getFactoryService()Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;->mIJmGOTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    .line 78
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;->mIJmGOTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    invoke-interface {v0, p1}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;->getSarAdcLevel(I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 80
    :catch_0
    move-exception v0

    .line 81
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;->mIJmGOTvFactoryService:Lcom/jmgo/vendor/middleware/tv/IJmGOTvFactoryService;

    .line 83
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public openCamera()I
    .locals 2

    .line 111
    const-string v0, "JmGONodesUtils"

    const-string v1, "openCamera THIS METHOD NOT IMPL"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    const/4 v0, -0x1

    return v0
.end method

.method public readSysfs(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p1, "path"    # Ljava/lang/String;

    .line 46
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "JmGONodesUtils"

    if-nez v0, :cond_0

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "File not found: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    return-object v1

    .line 52
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 54
    .local v0, "value":Ljava/lang/StringBuilder;
    :try_start_0
    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, p1}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 55
    .local v3, "fr":Ljava/io/FileReader;
    :try_start_1
    new-instance v4, Ljava/io/BufferedReader;

    invoke-direct {v4, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 56
    .local v4, "br":Ljava/io/BufferedReader;
    :cond_1
    :goto_0
    :try_start_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    move-object v6, v5

    .local v6, "str":Ljava/lang/String;
    if-eqz v5, :cond_2

    .line 57
    if-eqz v6, :cond_1

    .line 58
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 60
    :cond_2
    nop

    .line 61
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 66
    :try_start_3
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 61
    return-object v5

    .line 54
    .end local v6    # "str":Ljava/lang/String;
    :catchall_0
    move-exception v5

    :try_start_5
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v6

    :try_start_6
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "value":Ljava/lang/StringBuilder;
    .end local v3    # "fr":Ljava/io/FileReader;
    .end local p0    # "this":Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;
    .end local p1    # "path":Ljava/lang/String;
    :goto_1
    throw v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .end local v4    # "br":Ljava/io/BufferedReader;
    .restart local v0    # "value":Ljava/lang/StringBuilder;
    .restart local v3    # "fr":Ljava/io/FileReader;
    .restart local p0    # "this":Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;
    .restart local p1    # "path":Ljava/lang/String;
    :catchall_2
    move-exception v4

    :try_start_7
    invoke-virtual {v3}, Ljava/io/FileReader;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v5

    :try_start_8
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "value":Ljava/lang/StringBuilder;
    .end local p0    # "this":Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;
    .end local p1    # "path":Ljava/lang/String;
    :goto_2
    throw v4
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 66
    .end local v3    # "fr":Ljava/io/FileReader;
    .restart local v0    # "value":Ljava/lang/StringBuilder;
    .restart local p0    # "this":Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;
    .restart local p1    # "path":Ljava/lang/String;
    :catch_0
    move-exception v3

    .line 67
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "IO Exception when write: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 68
    return-object v1
.end method

.method public releaseCamera()V
    .locals 2

    .line 97
    const-string v0, "JmGONodesUtils"

    const-string v1, "releaseCamera THIS METHOD NOT IMPL"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    return-void
.end method

.method public writeSysfs(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 31
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "JmGONodesUtils"

    if-nez v0, :cond_0

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "File not found: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    return v1

    .line 36
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v3, Ljava/io/FileWriter;

    invoke-direct {v3, p1}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x40

    invoke-direct {v0, v3, v4}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 37
    .local v0, "writer":Ljava/io/BufferedWriter;
    :try_start_1
    invoke-virtual {v0, p2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 38
    nop

    .line 39
    :try_start_2
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 38
    const/4 v1, 0x1

    return v1

    .line 36
    :catchall_0
    move-exception v3

    :try_start_3
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v4

    :try_start_4
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;
    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "value":Ljava/lang/String;
    :goto_0
    throw v3
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 39
    .end local v0    # "writer":Ljava/io/BufferedWriter;
    .restart local p0    # "this":Lcom/jmgo/vendor/middleware/projector/JmGONodesUtils;
    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "value":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 40
    .local v0, "e":Ljava/io/IOException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IO Exception when write: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 41
    return v1
.end method
