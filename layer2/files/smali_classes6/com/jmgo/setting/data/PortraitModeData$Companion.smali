.class public final Lcom/jmgo/setting/data/PortraitModeData$Companion;
.super Ljava/lang/Object;
.source "PortraitModeData.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/data/PortraitModeData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0005\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\nR\u001c\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/jmgo/setting/data/PortraitModeData$Companion;",
        "",
        "()V",
        "instance",
        "Lcom/jmgo/setting/data/PortraitModeData;",
        "getInstance",
        "()Lcom/jmgo/setting/data/PortraitModeData;",
        "setInstance",
        "(Lcom/jmgo/setting/data/PortraitModeData;)V",
        "context",
        "Landroid/content/Context;",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x7,
        0x1
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/jmgo/setting/data/PortraitModeData$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getInstance()Lcom/jmgo/setting/data/PortraitModeData;
    .locals 1
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 1
    invoke-static {}, Lcom/jmgo/setting/data/PortraitModeData;->access$getInstance$cp()Lcom/jmgo/setting/data/PortraitModeData;

    move-result-object v0

    return-object v0
.end method

.method public final getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/PortraitModeData;
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/data/PortraitModeData$Companion;->getInstance()Lcom/jmgo/setting/data/PortraitModeData;

    move-result-object v0

    if-nez v0, :cond_1

    monitor-enter p0

    .line 3
    :try_start_0
    sget-object v0, Lcom/jmgo/setting/data/PortraitModeData;->Companion:Lcom/jmgo/setting/data/PortraitModeData$Companion;

    invoke-virtual {v0}, Lcom/jmgo/setting/data/PortraitModeData$Companion;->getInstance()Lcom/jmgo/setting/data/PortraitModeData;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Lcom/jmgo/setting/data/PortraitModeData;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/jmgo/setting/data/PortraitModeData;-><init>(Landroid/content/Context;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/PortraitModeData$Companion;->setInstance(Lcom/jmgo/setting/data/PortraitModeData;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    move-object v0, v1

    .line 4
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    :cond_1
    :goto_0
    return-object v0
.end method

.method public final setInstance(Lcom/jmgo/setting/data/PortraitModeData;)V
    .locals 0
    .param p1    # Lcom/jmgo/setting/data/PortraitModeData;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    invoke-static {p1}, Lcom/jmgo/setting/data/PortraitModeData;->access$setInstance$cp(Lcom/jmgo/setting/data/PortraitModeData;)V

    return-void
.end method
