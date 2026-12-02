.class public final Lcom/jmgo/setting/CloneNavigationState;
.super Ljava/lang/Object;
.source "CloneNavigationState.java"


# static fields
.field private static restoreCompact:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static consumeRestoreCompact()Z
    .locals 2

    sget-boolean v0, Lcom/jmgo/setting/CloneNavigationState;->restoreCompact:Z

    const/4 v1, 0x0

    sput-boolean v1, Lcom/jmgo/setting/CloneNavigationState;->restoreCompact:Z

    return v0
.end method

.method public static setRestoreCompact(Z)V
    .locals 0

    sput-boolean p0, Lcom/jmgo/setting/CloneNavigationState;->restoreCompact:Z

    return-void
.end method
