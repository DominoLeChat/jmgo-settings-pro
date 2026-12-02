.class public Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;
.super Ljava/lang/Object;
.source "JmGOStorageManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "JmGOStorageManager"

.field private static sInstance:Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mLabelMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mStorageManager:Landroid/os/storage/StorageManager;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;->mContext:Landroid/content/Context;

    .line 38
    const-string v1, "storage"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageManager;

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;->mStorageManager:Landroid/os/storage/StorageManager;

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;->mLabelMap:Ljava/util/Map;

    .line 40
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .line 29
    sget-object v0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;->sInstance:Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;

    if-nez v0, :cond_0

    .line 30
    new-instance v0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;

    invoke-direct {v0, p0}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;->sInstance:Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;

    .line 32
    :cond_0
    sget-object v0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;->sInstance:Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;

    return-object v0
.end method


# virtual methods
.method public getVolumeLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "volumePath"    # Ljava/lang/String;

    .line 48
    const/4 v0, 0x0

    .line 62
    .local v0, "label":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;->getVolumeList()[Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;

    move-result-object v1

    .line 63
    .local v1, "volumes":[Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;
    if-eqz v1, :cond_1

    array-length v2, v1

    if-lez v2, :cond_1

    .line 64
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_1

    .line 65
    aget-object v3, v1, v2

    invoke-virtual {v3}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 66
    aget-object v3, v1, v2

    invoke-virtual {v3}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->getUserLabel()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 64
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 70
    .end local v2    # "i":I
    :cond_1
    const-string v2, ""

    return-object v2
.end method

.method public getVolumeList()[Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;
    .locals 30

    .line 115
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;->mStorageManager:Landroid/os/storage/StorageManager;

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/hide/StorageManagerWrapper;->getVolumeList(Landroid/os/storage/StorageManager;)[Landroid/os/storage/StorageVolume;

    move-result-object v2

    .line 116
    .local v2, "volumes":[Landroid/os/storage/StorageVolume;
    if-nez v2, :cond_0

    .line 117
    const-string v0, "JmGOStorageManager"

    const-string v3, "volumes is null"

    invoke-static {v0, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    const/4 v0, 0x0

    return-object v0

    .line 121
    :cond_0
    array-length v3, v2

    .line 122
    .local v3, "len":I
    new-array v4, v3, [Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;

    .line 124
    .local v4, "jmgoVolumes":[Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;
    const/4 v0, 0x0

    move v5, v0

    .local v5, "i":I
    :goto_0
    if-ge v5, v3, :cond_4

    .line 125
    const/4 v6, 0x0

    .line 126
    .local v6, "uuid":Ljava/lang/String;
    const/4 v7, 0x0

    .line 127
    .local v7, "userLabel":Ljava/lang/String;
    const/4 v8, 0x0

    .line 129
    .local v8, "state":Ljava/lang/String;
    :try_start_0
    aget-object v0, v2, v5

    invoke-virtual {v0}, Landroid/os/storage/StorageVolume;->getUuid()Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    .line 130
    aget-object v0, v2, v5

    invoke-static {v0}, Lcom/jmgo/vendor/middleware/hide/StorageManagerWrapper;->getUserLabel(Landroid/os/storage/StorageVolume;)Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    .line 131
    aget-object v0, v2, v5

    invoke-virtual {v0}, Landroid/os/storage/StorageVolume;->getState()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 137
    .end local v8    # "state":Ljava/lang/String;
    .local v0, "state":Ljava/lang/String;
    goto :goto_1

    .line 132
    .end local v0    # "state":Ljava/lang/String;
    .restart local v8    # "state":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 133
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 134
    const/4 v6, 0x0

    .line 135
    const/4 v7, 0x0

    .line 136
    const/4 v8, 0x0

    move-object v0, v8

    .line 139
    .end local v8    # "state":Ljava/lang/String;
    .local v0, "state":Ljava/lang/String;
    :goto_1
    aget-object v8, v2, v5

    invoke-static {v8}, Lcom/jmgo/vendor/middleware/hide/StorageManagerWrapper;->getPathFile(Landroid/os/storage/StorageVolume;)Ljava/io/File;

    move-result-object v8

    .line 140
    .local v8, "path":Ljava/io/File;
    aget-object v9, v2, v5

    invoke-static {v9}, Lcom/jmgo/vendor/middleware/hide/StorageManagerWrapper;->getUserLabel(Landroid/os/storage/StorageVolume;)Ljava/lang/String;

    move-result-object v20

    .line 141
    .local v20, "description":Ljava/lang/String;
    aget-object v9, v2, v5

    invoke-virtual {v9}, Landroid/os/storage/StorageVolume;->isPrimary()Z

    move-result v21

    .line 142
    .local v21, "primary":Z
    aget-object v9, v2, v5

    invoke-virtual {v9}, Landroid/os/storage/StorageVolume;->isRemovable()Z

    move-result v22

    .line 143
    .local v22, "removable":Z
    aget-object v9, v2, v5

    invoke-virtual {v9}, Landroid/os/storage/StorageVolume;->isEmulated()Z

    move-result v23

    .line 144
    .local v23, "emulated":Z
    const/16 v24, 0x0

    .line 145
    .local v24, "mtpReserveSpace":I
    aget-object v9, v2, v5

    invoke-static {v9}, Lcom/jmgo/vendor/middleware/hide/StorageManagerWrapper;->allowMassStorage(Landroid/os/storage/StorageVolume;)Z

    move-result v25

    .line 146
    .local v25, "allowMassStorage":Z
    aget-object v9, v2, v5

    invoke-static {v9}, Lcom/jmgo/vendor/middleware/hide/StorageManagerWrapper;->getMaxFileSize(Landroid/os/storage/StorageVolume;)J

    move-result-wide v26

    .line 147
    .local v26, "maxFileSize":J
    aget-object v9, v2, v5

    invoke-static {v9}, Lcom/jmgo/vendor/middleware/hide/StorageManagerWrapper;->getOwner(Landroid/os/storage/StorageVolume;)Landroid/os/UserHandle;

    move-result-object v28

    .line 149
    .local v28, "owner":Landroid/os/UserHandle;
    new-instance v29, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;

    move-object/from16 v9, v29

    move-object v10, v8

    move-object/from16 v11, v20

    move/from16 v12, v21

    move/from16 v13, v22

    move/from16 v14, v23

    move/from16 v15, v24

    move/from16 v16, v25

    move-wide/from16 v17, v26

    move-object/from16 v19, v28

    invoke-direct/range {v9 .. v19}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;-><init>(Ljava/io/File;Ljava/lang/String;ZZZIZJLandroid/os/UserHandle;)V

    .line 153
    .local v9, "item":Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;
    if-eqz v6, :cond_1

    .line 154
    invoke-virtual {v9, v6}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->setUuid(Ljava/lang/String;)V

    .line 155
    :cond_1
    if-eqz v7, :cond_2

    .line 156
    invoke-virtual {v9, v7}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->setUserLabel(Ljava/lang/String;)V

    .line 157
    :cond_2
    if-eqz v0, :cond_3

    .line 158
    invoke-virtual {v9, v0}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->setState(Ljava/lang/String;)V

    .line 160
    :cond_3
    aput-object v9, v4, v5

    .line 124
    .end local v0    # "state":Ljava/lang/String;
    .end local v6    # "uuid":Ljava/lang/String;
    .end local v7    # "userLabel":Ljava/lang/String;
    .end local v8    # "path":Ljava/io/File;
    .end local v9    # "item":Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;
    .end local v20    # "description":Ljava/lang/String;
    .end local v21    # "primary":Z
    .end local v22    # "removable":Z
    .end local v23    # "emulated":Z
    .end local v24    # "mtpReserveSpace":I
    .end local v25    # "allowMassStorage":Z
    .end local v26    # "maxFileSize":J
    .end local v28    # "owner":Landroid/os/UserHandle;
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 162
    .end local v5    # "i":I
    :cond_4
    return-object v4
.end method

.method public getVolumePaths()[Ljava/lang/String;
    .locals 7

    .line 79
    invoke-virtual {p0}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;->getVolumeList()[Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;

    move-result-object v0

    .line 80
    .local v0, "volumes":[Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;
    if-nez v0, :cond_0

    .line 81
    const/4 v1, 0x0

    return-object v1

    .line 82
    :cond_0
    array-length v1, v0

    .line 83
    .local v1, "count":I
    iget-object v2, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;->mLabelMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 84
    new-array v2, v1, [Ljava/lang/String;

    .line 85
    .local v2, "paths":[Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_2

    .line 86
    aget-object v4, v0, v3

    invoke-virtual {v4}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->getPath()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 87
    aget-object v4, v0, v3

    invoke-virtual {v4}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->getUserLabel()Ljava/lang/String;

    move-result-object v4

    .line 88
    .local v4, "userLabel":Ljava/lang/String;
    nop

    .line 91
    if-eqz v4, :cond_1

    .line 92
    aget-object v5, v0, v3

    invoke-virtual {v5, v4}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->setUserLabel(Ljava/lang/String;)V

    .line 93
    iget-object v5, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;->mLabelMap:Ljava/util/Map;

    aget-object v6, v0, v3

    invoke-virtual {v6}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    .end local v4    # "userLabel":Ljava/lang/String;
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 96
    .end local v3    # "i":I
    :cond_2
    return-object v2
.end method

.method public getVolumeState(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "mountPoint"    # Ljava/lang/String;

    .line 107
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageManager;->mStorageManager:Landroid/os/storage/StorageManager;

    invoke-static {v0, p1}, Lcom/jmgo/vendor/middleware/hide/StorageManagerWrapper;->getVolumeState(Landroid/os/storage/StorageManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
