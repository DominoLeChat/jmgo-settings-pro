.class public abstract Lcom/jmgo/projectionsync/IProjectionSyncCallback$Stub;
.super Landroid/os/Binder;
.source "IProjectionSyncCallback.java"

# interfaces
.implements Lcom/jmgo/projectionsync/IProjectionSyncCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/projectionsync/IProjectionSyncCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/projectionsync/IProjectionSyncCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_onConnectionStateChanged:I = 0x1

.field static final TRANSACTION_onPayloadReceived:I = 0x2

.field static final TRANSACTION_onSendResult:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.jmgo.projectionsync.IProjectionSyncCallback"

    .line 2
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/jmgo/projectionsync/IProjectionSyncCallback;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "com.jmgo.projectionsync.IProjectionSyncCallback"

    .line 1
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2
    instance-of v1, v0, Lcom/jmgo/projectionsync/IProjectionSyncCallback;

    if-eqz v1, :cond_1

    .line 3
    check-cast v0, Lcom/jmgo/projectionsync/IProjectionSyncCallback;

    return-object v0

    .line 4
    :cond_1
    new-instance v0, Lcom/jmgo/projectionsync/IProjectionSyncCallback$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/jmgo/projectionsync/IProjectionSyncCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 18

    move/from16 v0, p1

    const/4 v1, 0x1

    const-string v2, "com.jmgo.projectionsync.IProjectionSyncCallback"

    if-lt v0, v1, :cond_0

    const v3, 0xffffff

    if-gt v0, v3, :cond_0

    move-object/from16 v3, p2

    .line 1
    invoke-virtual {v3, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object/from16 v3, p2

    :goto_0
    const v4, 0x5f4e5446

    if-eq v0, v4, :cond_4

    if-eq v0, v1, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    .line 2
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 3
    :cond_1
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    .line 4
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v6

    .line 5
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v2, p0

    move-wide v3, v4

    move-wide v5, v6

    move v7, v0

    .line 7
    invoke-interface/range {v2 .. v8}, Lcom/jmgo/projectionsync/IProjectionSyncCallback;->onSendResult(JJILjava/lang/String;)V

    goto :goto_1

    .line 8
    :cond_2
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v10

    .line 9
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v11

    .line 10
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v12

    .line 11
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v14

    .line 12
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v15

    .line 13
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v17

    move-object/from16 v9, p0

    .line 14
    invoke-interface/range {v9 .. v17}, Lcom/jmgo/projectionsync/IProjectionSyncCallback;->onPayloadReceived(Ljava/lang/String;IJLjava/lang/String;J[B)V

    :goto_1
    move-object/from16 v3, p0

    goto :goto_2

    .line 15
    :cond_3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, p0

    .line 16
    invoke-interface {v3, v0}, Lcom/jmgo/projectionsync/IProjectionSyncCallback;->onConnectionStateChanged(Ljava/lang/String;)V

    :goto_2
    return v1

    :cond_4
    move-object/from16 v3, p0

    move-object/from16 v0, p3

    .line 17
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1
.end method
