.class public Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;
.super Ljava/lang/Object;
.source "JmGOStorageVolume.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mAllowMassStorage:Z

.field private final mDescription:Ljava/lang/String;

.field private final mEmulated:Z

.field private final mMaxFileSize:J

.field private final mMtpReserveSpace:I

.field private final mOwner:Landroid/os/UserHandle;

.field private final mPath:Ljava/io/File;

.field private final mPrimary:Z

.field private final mRemovable:Z

.field private mState:Ljava/lang/String;

.field private mStorageId:I

.field private mUserLabel:Ljava/lang/String;

.field private mUuid:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 242
    new-instance v0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume$1;

    invoke-direct {v0}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume$1;-><init>()V

    sput-object v0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mStorageId:I

    .line 44
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mPath:Ljava/io/File;

    .line 45
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mDescription:Ljava/lang/String;

    .line 46
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iput-boolean v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mPrimary:Z

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    iput-boolean v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mRemovable:Z

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_2

    move v0, v1

    goto :goto_2

    :cond_2
    move v0, v2

    :goto_2
    iput-boolean v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mEmulated:Z

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mMtpReserveSpace:I

    .line 50
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_3

    :cond_3
    move v1, v2

    :goto_3
    iput-boolean v1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mAllowMassStorage:Z

    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mMaxFileSize:J

    .line 52
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/os/UserHandle;

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mOwner:Landroid/os/UserHandle;

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mUuid:Ljava/lang/String;

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mUserLabel:Ljava/lang/String;

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mState:Ljava/lang/String;

    .line 56
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume$1;)V
    .locals 0
    .param p1, "x0"    # Landroid/os/Parcel;
    .param p2, "x1"    # Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume$1;

    .line 9
    invoke-direct {p0, p1}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/lang/String;ZZZIZJLandroid/os/UserHandle;)V
    .locals 0
    .param p1, "path"    # Ljava/io/File;
    .param p2, "description"    # Ljava/lang/String;
    .param p3, "primary"    # Z
    .param p4, "removable"    # Z
    .param p5, "emulated"    # Z
    .param p6, "mtpReserveSpace"    # I
    .param p7, "allowMassStorage"    # Z
    .param p8, "maxFileSize"    # J
    .param p10, "owner"    # Landroid/os/UserHandle;

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mPath:Ljava/io/File;

    .line 32
    iput-object p2, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mDescription:Ljava/lang/String;

    .line 33
    iput-boolean p3, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mPrimary:Z

    .line 34
    iput-boolean p4, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mRemovable:Z

    .line 35
    iput-boolean p5, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mEmulated:Z

    .line 36
    iput p6, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mMtpReserveSpace:I

    .line 37
    iput-boolean p7, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mAllowMassStorage:Z

    .line 38
    iput-wide p8, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mMaxFileSize:J

    .line 39
    iput-object p10, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mOwner:Landroid/os/UserHandle;

    .line 40
    return-void
.end method

.method public static fromTemplate(Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;Ljava/io/File;Landroid/os/UserHandle;)Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;
    .locals 12
    .param p0, "template"    # Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;
    .param p1, "path"    # Ljava/io/File;
    .param p2, "owner"    # Landroid/os/UserHandle;

    .line 59
    new-instance v11, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;

    iget-object v2, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mDescription:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mPrimary:Z

    iget-boolean v4, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mRemovable:Z

    iget-boolean v5, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mEmulated:Z

    iget v6, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mMtpReserveSpace:I

    iget-boolean v7, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mAllowMassStorage:Z

    iget-wide v8, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mMaxFileSize:J

    move-object v0, v11

    move-object v1, p1

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;-><init>(Ljava/io/File;Ljava/lang/String;ZZZIZJLandroid/os/UserHandle;)V

    return-object v11
.end method


# virtual methods
.method public allowMassStorage()Z
    .locals 1

    .line 154
    iget-boolean v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mAllowMassStorage:Z

    return v0
.end method

.method public describeContents()I
    .locals 1

    .line 256
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3
    .param p1, "obj"    # Ljava/lang/Object;

    .line 211
    instance-of v0, p1, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mPath:Ljava/io/File;

    if-eqz v0, :cond_0

    .line 212
    move-object v1, p1

    check-cast v1, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;

    .line 213
    .local v1, "volume":Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;
    iget-object v2, v1, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mPath:Ljava/io/File;

    invoke-virtual {v0, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 215
    .end local v1    # "volume":Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getFatVolumeId()I
    .locals 4

    .line 183
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mUuid:Ljava/lang/String;

    const/4 v1, -0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x9

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 187
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mUuid:Ljava/lang/String;

    const-string v2, "-"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x10

    invoke-static {v0, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 188
    :catch_0
    move-exception v0

    .line 189
    .local v0, "e":Ljava/lang/NumberFormatException;
    return v1

    .line 184
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :cond_1
    :goto_0
    return v1
.end method

.method public getMaxFileSize()J
    .locals 2

    .line 163
    iget-wide v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mMaxFileSize:J

    return-wide v0
.end method

.method public getMtpReserveSpace()I
    .locals 1

    .line 145
    iget v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mMtpReserveSpace:I

    return v0
.end method

.method public getOwner()Landroid/os/UserHandle;
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mOwner:Landroid/os/UserHandle;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mPath:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPathFile()Ljava/io/File;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mPath:Ljava/io/File;

    return-object v0
.end method

.method public getState()Ljava/lang/String;
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mState:Ljava/lang/String;

    return-object v0
.end method

.method public getStorageId()I
    .locals 1

    .line 120
    iget v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mStorageId:I

    return v0
.end method

.method public getUserLabel()Ljava/lang/String;
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mUserLabel:Ljava/lang/String;

    return-object v0
.end method

.method public getUuid()Ljava/lang/String;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mUuid:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mPath:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->hashCode()I

    move-result v0

    return v0
.end method

.method public isEmulated()Z
    .locals 1

    .line 110
    iget-boolean v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mEmulated:Z

    return v0
.end method

.method public isRemovable()Z
    .locals 1

    .line 101
    iget-boolean v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mRemovable:Z

    return v0
.end method

.method public setState(Ljava/lang/String;)V
    .locals 0
    .param p1, "state"    # Ljava/lang/String;

    .line 202
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mState:Ljava/lang/String;

    .line 203
    return-void
.end method

.method public setStorageId(I)V
    .locals 1
    .param p1, "index"    # I

    .line 129
    add-int/lit8 v0, p1, 0x1

    shl-int/lit8 v0, v0, 0x10

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mStorageId:I

    .line 130
    return-void
.end method

.method public setUserLabel(Ljava/lang/String;)V
    .locals 0
    .param p1, "userLabel"    # Ljava/lang/String;

    .line 194
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mUserLabel:Ljava/lang/String;

    .line 195
    return-void
.end method

.method public setUuid(Ljava/lang/String;)V
    .locals 0
    .param p1, "uuid"    # Ljava/lang/String;

    .line 171
    iput-object p1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mUuid:Ljava/lang/String;

    .line 172
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 225
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JmGOStorageVolume:\nmStorageId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mStorageId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nmPath:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mPath:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nmDescription:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mDescription:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nmPrimary:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mPrimary:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nmRemovable:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mRemovable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nmEmulated:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mEmulated:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nmMtpReserveSpace:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mMtpReserveSpace:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nmAllowMassStorage:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mAllowMassStorage:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nmMaxFileSize:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mMaxFileSize:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nmOwner:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mOwner:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nmUuid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mUuid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nmUserLabel:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mUserLabel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nmState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2
    .param p1, "parcel"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 261
    iget v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mStorageId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 262
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mPath:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 263
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mDescription:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 264
    iget-boolean v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mPrimary:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 265
    iget-boolean v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mRemovable:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 266
    iget-boolean v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mEmulated:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 267
    iget v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mMtpReserveSpace:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 268
    iget-boolean v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mAllowMassStorage:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 269
    iget-wide v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mMaxFileSize:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 270
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mOwner:Landroid/os/UserHandle;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 271
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mUuid:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 272
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mUserLabel:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 273
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/storage/JmGOStorageVolume;->mState:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 274
    return-void
.end method
