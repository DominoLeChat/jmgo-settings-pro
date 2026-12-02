.class public interface abstract Lcom/jmgo/projectionsync/IProjectionSettingsObserver;
.super Ljava/lang/Object;
.source "IProjectionSettingsObserver.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/projectionsync/IProjectionSettingsObserver$Stub;,
        Lcom/jmgo/projectionsync/IProjectionSettingsObserver$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.jmgo.projectionsync.IProjectionSettingsObserver"


# virtual methods
.method public abstract onSettingsSnapshotApplied(JILjava/lang/String;Ljava/lang/String;JILjava/lang/String;Ljava/lang/String;)V
    .annotation build Landroid/annotation/RequiresNoPermission;
    .end annotation
.end method
