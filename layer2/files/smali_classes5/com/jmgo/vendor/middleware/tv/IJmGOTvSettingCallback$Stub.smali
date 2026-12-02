.class public abstract Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback$Stub;
.super Landroid/os/Binder;
.source "IJmGOTvSettingCallback.java"

# interfaces
.implements Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.jmgo.middleware.tv.IJmGOTvSettingCallback"

.field static final TRANSACTION_set:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 25
    const-string v0, "com.jmgo.middleware.tv.IJmGOTvSettingCallback"

    invoke-virtual {p0, p0, v0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 26
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 33
    if-nez p0, :cond_0

    .line 34
    const/4 v0, 0x0

    return-object v0

    .line 36
    :cond_0
    const-string v0, "com.jmgo.middleware.tv.IJmGOTvSettingCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 37
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;

    if-eqz v1, :cond_1

    .line 38
    move-object v1, v0

    check-cast v1, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;

    return-object v1

    .line 40
    :cond_1
    new-instance v1, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;
    .locals 1

    .line 128
    sget-object v0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;)Z
    .locals 2
    .param p0, "impl"    # Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;

    .line 118
    sget-object v0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;

    if-nez v0, :cond_1

    .line 121
    if-eqz p0, :cond_0

    .line 122
    sput-object p0, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback$Stub$Proxy;->sDefaultImpl:Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback;

    .line 123
    const/4 v0, 0x1

    return v0

    .line 125
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 119
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 44
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 5
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 48
    const-string v0, "com.jmgo.middleware.tv.IJmGOTvSettingCallback"

    .line 49
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    sparse-switch p1, :sswitch_data_0

    .line 71
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 53
    :sswitch_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 54
    return v1

    .line 58
    :sswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 60
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 62
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 64
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 65
    .local v4, "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v2, v3, v4}, Lcom/jmgo/vendor/middleware/tv/IJmGOTvSettingCallback$Stub;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 67
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_1
        0x5f4e5446 -> :sswitch_0
    .end sparse-switch
.end method
