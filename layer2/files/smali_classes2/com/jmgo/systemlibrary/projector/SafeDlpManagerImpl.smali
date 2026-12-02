.class public Lcom/jmgo/systemlibrary/projector/SafeDlpManagerImpl;
.super Ljava/lang/Object;
.source "SafeDlpManagerImpl.java"

# interfaces
.implements Lcom/jmgo/systemlibrary/projector/IDlpManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)I
    .locals 1

    invoke-static {p1}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->get(I)I

    move-result v0

    return v0
.end method

.method public getArray(I)[I
    .locals 2

    invoke-static {p1}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->getArray(I)[I

    move-result-object v0

    if-nez v0, :cond_0

    const/16 v1, 0x40

    new-array v0, v1, [I

    :cond_0
    return-object v0
.end method

.method public getByte(I[B)[B
    .locals 0

    return-object p2
.end method

.method public getProjectConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    return-object p3
.end method

.method public getString(I)Ljava/lang/String;
    .locals 1

    invoke-static {p1}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public registerEventListener(ILandroid/os/Handler;)V
    .locals 0

    return-void
.end method

.method public set(II)I
    .locals 1

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->set(II)Z

    const/4 v0, 0x0

    return v0
.end method

.method public setArray(I[I)I
    .locals 1

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->setArray(I[I)I

    move-result v0

    return v0
.end method

.method public setString(ILjava/lang/String;)I
    .locals 1

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->setString(ILjava/lang/String;)Z

    const/4 v0, 0x0

    return v0
.end method

.method public unregisterEventListener(ILandroid/os/Handler;)V
    .locals 0

    return-void
.end method
