.class public abstract Lcom/jmgo/projectionsync/IProjectionSettingsObserver$Stub;
.super Landroid/os/Binder;
.source "IProjectionSettingsObserver.java"

# interfaces
.implements Lcom/jmgo/projectionsync/IProjectionSettingsObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/projectionsync/IProjectionSettingsObserver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/projectionsync/IProjectionSettingsObserver$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_onSettingsSnapshotApplied:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.jmgo.projectionsync.IProjectionSettingsObserver"

    .line 2
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/jmgo/projectionsync/IProjectionSettingsObserver;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "com.jmgo.projectionsync.IProjectionSettingsObserver"

    .line 1
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2
    instance-of v1, v0, Lcom/jmgo/projectionsync/IProjectionSettingsObserver;

    if-eqz v1, :cond_1

    .line 3
    check-cast v0, Lcom/jmgo/projectionsync/IProjectionSettingsObserver;

    return-object v0

    .line 4
    :cond_1
    new-instance v0, Lcom/jmgo/projectionsync/IProjectionSettingsObserver$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/jmgo/projectionsync/IProjectionSettingsObserver$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 13

    move v0, p1

    const/4 v1, 0x1

    const-string v2, "com.jmgo.projectionsync.IProjectionSettingsObserver"

    if-lt v0, v1, :cond_0

    const v3, 0xffffff

    if-gt v0, v3, :cond_0

    move-object v3, p2

    .line 1
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v3, p2

    :goto_0
    const v4, 0x5f4e5446

    if-eq v0, v4, :cond_2

    if-eq v0, v1, :cond_1

    .line 2
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 3
    :cond_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    .line 4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 5
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 6
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    .line 7
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v8

    .line 8
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v10

    .line 9
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v11

    .line 10
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v12

    move-object v2, p0

    move-wide v3, v4

    move v5, v0

    .line 11
    invoke-interface/range {v2 .. v12}, Lcom/jmgo/projectionsync/IProjectionSettingsObserver;->onSettingsSnapshotApplied(JILjava/lang/String;Ljava/lang/String;JILjava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_2
    move-object/from16 v0, p3

    .line 12
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1
.end method
