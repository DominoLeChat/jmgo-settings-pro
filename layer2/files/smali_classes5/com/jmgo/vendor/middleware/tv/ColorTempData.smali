.class public Lcom/jmgo/vendor/middleware/tv/ColorTempData;
.super Ljava/lang/Object;
.source "ColorTempData.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/jmgo/vendor/middleware/tv/ColorTempData;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blueGain:I

.field private blueOffset:I

.field private greenGain:I

.field private greenOffset:I

.field private redGain:I

.field private redOffset:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/ColorTempData$1;

    invoke-direct {v0}, Lcom/jmgo/vendor/middleware/tv/ColorTempData$1;-><init>()V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0
    .param p1, "v1"    # I

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput p1, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->redGain:I

    .line 55
    iput p1, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->greenGain:I

    .line 56
    iput p1, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->blueGain:I

    .line 57
    iput p1, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->redOffset:I

    .line 58
    iput p1, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->greenOffset:I

    .line 59
    iput p1, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->blueOffset:I

    .line 60
    return-void
.end method

.method public constructor <init>(IIIIII)V
    .locals 0
    .param p1, "v1"    # I
    .param p2, "v2"    # I
    .param p3, "v3"    # I
    .param p4, "v4"    # I
    .param p5, "v5"    # I
    .param p6, "v6"    # I

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput p1, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->redGain:I

    .line 64
    iput p2, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->greenGain:I

    .line 65
    iput p3, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->blueGain:I

    .line 66
    iput p4, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->redOffset:I

    .line 67
    iput p5, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->greenOffset:I

    .line 68
    iput p6, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->blueOffset:I

    .line 69
    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1
    .param p1, "in"    # Landroid/os/Parcel;

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->redGain:I

    .line 19
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->greenGain:I

    .line 20
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->blueGain:I

    .line 21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->redOffset:I

    .line 22
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->greenOffset:I

    .line 23
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->blueOffset:I

    .line 24
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 38
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Lcom/jmgo/vendor/middleware/tv/ColorTempData;)Z
    .locals 5
    .param p1, "obj"    # Lcom/jmgo/vendor/middleware/tv/ColorTempData;

    .line 72
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 73
    return v0

    .line 75
    :cond_0
    const/4 v1, 0x1

    .line 76
    .local v1, "ret":Z
    iget v2, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->redGain:I

    iget v3, p1, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->redGain:I

    const/4 v4, 0x1

    if-ne v2, v3, :cond_1

    move v2, v4

    goto :goto_0

    :cond_1
    move v2, v0

    :goto_0
    and-int/2addr v1, v2

    .line 77
    iget v2, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->greenGain:I

    iget v3, p1, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->greenGain:I

    if-ne v2, v3, :cond_2

    move v2, v4

    goto :goto_1

    :cond_2
    move v2, v0

    :goto_1
    and-int/2addr v1, v2

    .line 78
    iget v2, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->blueGain:I

    iget v3, p1, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->blueGain:I

    if-ne v2, v3, :cond_3

    move v2, v4

    goto :goto_2

    :cond_3
    move v2, v0

    :goto_2
    and-int/2addr v1, v2

    .line 79
    iget v2, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->redOffset:I

    iget v3, p1, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->redOffset:I

    if-ne v2, v3, :cond_4

    move v2, v4

    goto :goto_3

    :cond_4
    move v2, v0

    :goto_3
    and-int/2addr v1, v2

    .line 80
    iget v2, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->greenOffset:I

    iget v3, p1, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->greenOffset:I

    if-ne v2, v3, :cond_5

    move v2, v4

    goto :goto_4

    :cond_5
    move v2, v0

    :goto_4
    and-int/2addr v1, v2

    .line 81
    iget v2, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->blueOffset:I

    iget v3, p1, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->blueOffset:I

    if-ne v2, v3, :cond_6

    move v0, v4

    :cond_6
    and-int/2addr v0, v1

    .line 82
    .end local v1    # "ret":Z
    .local v0, "ret":Z
    return v0
.end method

.method public getBlueGain()I
    .locals 1

    .line 93
    iget v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->blueGain:I

    return v0
.end method

.method public getBlueOffset()I
    .locals 1

    .line 102
    iget v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->blueOffset:I

    return v0
.end method

.method public getGreenGain()I
    .locals 1

    .line 89
    iget v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->greenGain:I

    return v0
.end method

.method public getGreenOffset()I
    .locals 1

    .line 99
    iget v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->greenOffset:I

    return v0
.end method

.method public getRedGain()I
    .locals 1

    .line 86
    iget v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->redGain:I

    return v0
.end method

.method public getRedOffset()I
    .locals 1

    .line 96
    iget v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->redOffset:I

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 28
    iget v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->redGain:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 29
    iget v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->greenGain:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 30
    iget v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->blueGain:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 31
    iget v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->redOffset:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 32
    iget v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->greenOffset:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 33
    iget v0, p0, Lcom/jmgo/vendor/middleware/tv/ColorTempData;->blueOffset:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 34
    return-void
.end method
