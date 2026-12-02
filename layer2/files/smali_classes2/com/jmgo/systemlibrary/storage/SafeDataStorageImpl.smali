.class public Lcom/jmgo/systemlibrary/storage/SafeDataStorageImpl;
.super Ljava/lang/Object;
.source "SafeDataStorageImpl.java"

# interfaces
.implements Lcom/jmgo/systemlibrary/storage/IDataStorage;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public readDataStorage(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    invoke-static {p1, p2, p3}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->readDataStorage(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-object p2

    :cond_0
    return-object v0
.end method

.method public writeDataStorage(Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 1

    invoke-static {p1, p2, p3}, Lcom/jmgo/setting/recovery/OemDlpBinderClient;->writeDataStorage(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method
