.class public interface abstract Lcom/jmgo/projectionsync/IProjectionDisplayControlCallback;
.super Ljava/lang/Object;
.source "IProjectionDisplayControlCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/projectionsync/IProjectionDisplayControlCallback$Stub;,
        Lcom/jmgo/projectionsync/IProjectionDisplayControlCallback$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.jmgo.projectionsync.IProjectionDisplayControlCallback"


# virtual methods
.method public abstract onPeerDisplayControlResult(JZILjava/lang/String;)V
    .annotation build Landroid/annotation/RequiresNoPermission;
    .end annotation
.end method
