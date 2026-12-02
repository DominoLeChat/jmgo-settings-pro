.class public interface abstract Lcom/jmgo/projectionsync/IProjectionSyncCallback;
.super Ljava/lang/Object;
.source "IProjectionSyncCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/projectionsync/IProjectionSyncCallback$Stub;,
        Lcom/jmgo/projectionsync/IProjectionSyncCallback$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.jmgo.projectionsync.IProjectionSyncCallback"


# virtual methods
.method public abstract onConnectionStateChanged(Ljava/lang/String;)V
    .annotation build Landroid/annotation/RequiresNoPermission;
    .end annotation
.end method

.method public abstract onPayloadReceived(Ljava/lang/String;IJLjava/lang/String;J[B)V
    .annotation build Landroid/annotation/RequiresNoPermission;
    .end annotation
.end method

.method public abstract onSendResult(JJILjava/lang/String;)V
    .annotation build Landroid/annotation/RequiresNoPermission;
    .end annotation
.end method
