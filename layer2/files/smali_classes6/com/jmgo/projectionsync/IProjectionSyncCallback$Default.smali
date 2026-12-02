.class public Lcom/jmgo/projectionsync/IProjectionSyncCallback$Default;
.super Ljava/lang/Object;
.source "IProjectionSyncCallback.java"

# interfaces
.implements Lcom/jmgo/projectionsync/IProjectionSyncCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/projectionsync/IProjectionSyncCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public onConnectionStateChanged(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onPayloadReceived(Ljava/lang/String;IJLjava/lang/String;J[B)V
    .locals 0

    return-void
.end method

.method public onSendResult(JJILjava/lang/String;)V
    .locals 0

    return-void
.end method
