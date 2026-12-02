.class public Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;
.super Ljava/lang/Object;
.source "JmGOUserEventData.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public eventCode:I

.field public eventName:Ljava/lang/String;

.field public time:I

.field public uiChannel:Ljava/lang/String;

.field public uid:I

.field public userType:Ljava/lang/String;

.field public vint1:J

.field public vint2:J

.field public vint3:J

.field public vint4:J

.field public vint5:J

.field public vstr1:Ljava/lang/String;

.field public vstr2:Ljava/lang/String;

.field public vstr3:Ljava/lang/String;

.field public vstr4:Ljava/lang/String;

.field public vstr5:Ljava/lang/String;

.field public vstr6:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    new-instance v0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData$1;

    invoke-direct {v0}, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData$1;-><init>()V

    sput-object v0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const/4 v0, 0x0

    iput v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->eventCode:I

    .line 9
    const-string v1, ""

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->eventName:Ljava/lang/String;

    .line 10
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->uiChannel:Ljava/lang/String;

    .line 11
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->userType:Ljava/lang/String;

    .line 12
    iput v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->uid:I

    .line 13
    iput v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->time:I

    .line 14
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr1:Ljava/lang/String;

    .line 15
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr2:Ljava/lang/String;

    .line 16
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr3:Ljava/lang/String;

    .line 17
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr4:Ljava/lang/String;

    .line 18
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr5:Ljava/lang/String;

    .line 19
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr6:Ljava/lang/String;

    .line 20
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint1:J

    .line 21
    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint2:J

    .line 22
    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint3:J

    .line 23
    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint4:J

    .line 24
    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint5:J

    .line 28
    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2
    .param p1, "in"    # Landroid/os/Parcel;

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const/4 v0, 0x0

    iput v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->eventCode:I

    .line 9
    const-string v1, ""

    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->eventName:Ljava/lang/String;

    .line 10
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->uiChannel:Ljava/lang/String;

    .line 11
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->userType:Ljava/lang/String;

    .line 12
    iput v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->uid:I

    .line 13
    iput v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->time:I

    .line 14
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr1:Ljava/lang/String;

    .line 15
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr2:Ljava/lang/String;

    .line 16
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr3:Ljava/lang/String;

    .line 17
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr4:Ljava/lang/String;

    .line 18
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr5:Ljava/lang/String;

    .line 19
    iput-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr6:Ljava/lang/String;

    .line 20
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint1:J

    .line 21
    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint2:J

    .line 22
    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint3:J

    .line 23
    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint4:J

    .line 24
    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint5:J

    .line 31
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->eventCode:I

    .line 32
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->eventName:Ljava/lang/String;

    .line 33
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->uiChannel:Ljava/lang/String;

    .line 34
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->userType:Ljava/lang/String;

    .line 35
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->uid:I

    .line 36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->time:I

    .line 37
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr1:Ljava/lang/String;

    .line 38
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr2:Ljava/lang/String;

    .line 39
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr3:Ljava/lang/String;

    .line 40
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr4:Ljava/lang/String;

    .line 41
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr5:Ljava/lang/String;

    .line 42
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr6:Ljava/lang/String;

    .line 43
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint1:J

    .line 44
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint2:J

    .line 45
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint3:J

    .line 46
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint4:J

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint5:J

    .line 48
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 64
    const/4 v0, 0x0

    return v0
.end method

.method public readFromBundle(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 89
    const-string v0, "eventCode"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->eventCode:I

    .line 90
    const-string v0, "eventName"

    const-string v2, ""

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->eventName:Ljava/lang/String;

    .line 91
    const-string v0, "uiChannel"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->uiChannel:Ljava/lang/String;

    .line 92
    const-string v0, "userType"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->userType:Ljava/lang/String;

    .line 93
    const-string v0, "uid"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->uid:I

    .line 94
    const-string v0, "time"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->time:I

    .line 95
    const-string v0, "vstr1"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr1:Ljava/lang/String;

    .line 96
    const-string v0, "vstr2"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr2:Ljava/lang/String;

    .line 97
    const-string v0, "vstr3"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr3:Ljava/lang/String;

    .line 98
    const-string v0, "vstr4"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr4:Ljava/lang/String;

    .line 99
    const-string v0, "vstr5"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr5:Ljava/lang/String;

    .line 100
    const-string v0, "vstr6"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr6:Ljava/lang/String;

    .line 101
    const-string v0, "vint1"

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint1:J

    .line 102
    const-string v0, "vint2"

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint2:J

    .line 103
    const-string v0, "vint3"

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint3:J

    .line 104
    const-string v0, "vint4"

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint4:J

    .line 105
    const-string v0, "vint5"

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint5:J

    .line 106
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JmGOUserEventData{eventCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->eventCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", eventName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->eventName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", uiChannel=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->uiChannel:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", userType=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->userType:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", uid="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->uid:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", time="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->time:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", vstr1=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr1:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", vstr2=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr2:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", vstr3=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr3:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", vstr4=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr4:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", vstr5=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr5:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", vstr6=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr6:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", vint1="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint1:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", vint2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint2:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", vint3="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint3:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", vint4="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint4:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", vint5="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint5:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToBundle(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 109
    const-string v0, "eventCode"

    iget v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->eventCode:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 110
    const-string v0, "eventName"

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->eventName:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    const-string v0, "uiChannel"

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->uiChannel:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    const-string v0, "userType"

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->userType:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    const-string v0, "uid"

    iget v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->uid:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 114
    const-string v0, "time"

    iget v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->time:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 115
    const-string v0, "vstr1"

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr1:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    const-string v0, "vstr2"

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr2:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    const-string v0, "vstr3"

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr3:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    const-string v0, "vstr4"

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr4:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    const-string v0, "vstr5"

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr5:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    const-string v0, "vstr6"

    iget-object v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr6:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    const-string v0, "vint1"

    iget-wide v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint1:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 122
    const-string v0, "vint2"

    iget-wide v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint2:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 123
    const-string v0, "vint3"

    iget-wide v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint3:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 124
    const-string v0, "vint4"

    iget-wide v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint4:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 125
    const-string v0, "vint5"

    iget-wide v1, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint5:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 126
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 69
    iget v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->eventCode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 70
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->eventName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 71
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->uiChannel:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 72
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->userType:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 73
    iget v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->uid:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 74
    iget v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->time:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 75
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr1:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 76
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr2:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 77
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr3:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 78
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr4:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 79
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr5:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 80
    iget-object v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vstr6:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 81
    iget-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint1:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 82
    iget-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint2:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 83
    iget-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint3:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 84
    iget-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint4:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 85
    iget-wide v0, p0, Lcom/jmgo/vendor/middleware/event/JmGOUserEventData;->vint5:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 86
    return-void
.end method
