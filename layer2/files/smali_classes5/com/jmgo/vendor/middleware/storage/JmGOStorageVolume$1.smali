.class Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume$1;
.super Ljava/lang/Object;
.source "JmGOStorageVolume.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;
    .locals 2
    .param p1, "in"    # Landroid/os/Parcel;

    .line 245
    new-instance v0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;-><init>(Landroid/os/Parcel;Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume$1;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 242
    invoke-virtual {p0, p1}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume$1;->createFromParcel(Landroid/os/Parcel;)Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;
    .locals 1
    .param p1, "size"    # I

    .line 250
    new-array v0, p1, [Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;

    return-object v0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 242
    invoke-virtual {p0, p1}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume$1;->newArray(I)[Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;

    move-result-object p1

    return-object p1
.end method
