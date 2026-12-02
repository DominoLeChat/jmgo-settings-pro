.class public interface abstract Lcom/jmgo/projectionsync/IProjectionSettingsSyncCallback;
.super Ljava/lang/Object;
.source "IProjectionSettingsSyncCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/projectionsync/IProjectionSettingsSyncCallback$Stub;,
        Lcom/jmgo/projectionsync/IProjectionSettingsSyncCallback$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.jmgo.projectionsync.IProjectionSettingsSyncCallback"


# virtual methods
.method public abstract onSettingsSyncResult(JJILjava/lang/String;)V
    .annotation build Landroid/annotation/RequiresNoPermission;
    .end annotation
.end method
