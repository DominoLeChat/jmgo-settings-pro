.class public Lcom/jmgo/vendor/middleware/hide/StorageManagerWrapper;
.super Ljava/lang/Object;
.source "StorageManagerWrapper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allowMassStorage(Landroid/os/storage/StorageVolume;)Z
    .locals 0

    .line 28
    invoke-virtual {p0}, Landroid/os/storage/StorageVolume;->allowMassStorage()Z

    move-result p0

    return p0
.end method

.method public static getMaxFileSize(Landroid/os/storage/StorageVolume;)J
    .locals 2

    .line 32
    invoke-virtual {p0}, Landroid/os/storage/StorageVolume;->getMaxFileSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getOwner(Landroid/os/storage/StorageVolume;)Landroid/os/UserHandle;
    .locals 0

    .line 36
    invoke-virtual {p0}, Landroid/os/storage/StorageVolume;->getOwner()Landroid/os/UserHandle;

    move-result-object p0

    return-object p0
.end method

.method public static getPathFile(Landroid/os/storage/StorageVolume;)Ljava/io/File;
    .locals 0

    .line 24
    invoke-virtual {p0}, Landroid/os/storage/StorageVolume;->getPathFile()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static getUserLabel(Landroid/os/storage/StorageVolume;)Ljava/lang/String;
    .locals 0

    .line 20
    invoke-virtual {p0}, Landroid/os/storage/StorageVolume;->getUserLabel()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getVolumeList(Landroid/os/storage/StorageManager;)[Landroid/os/storage/StorageVolume;
    .locals 0

    .line 16
    invoke-virtual {p0}, Landroid/os/storage/StorageManager;->getVolumeList()[Landroid/os/storage/StorageVolume;

    move-result-object p0

    return-object p0
.end method

.method public static getVolumeState(Landroid/os/storage/StorageManager;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 12
    invoke-virtual {p0, p1}, Landroid/os/storage/StorageManager;->getVolumeState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
