.class public final Lcom/jmgo/setting/data/projection/AiLocationData$Companion;
.super Ljava/lang/Object;
.source "AiLocationData.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/data/projection/AiLocationData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u0007R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/jmgo/setting/data/projection/AiLocationData$Companion;",
        "",
        "()V",
        "instance",
        "Lcom/jmgo/setting/data/projection/AiLocationData;",
        "getInstance",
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

    invoke-direct {p0}, Lcom/jmgo/setting/data/projection/AiLocationData$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/projection/AiLocationData;
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-static {}, Lcom/jmgo/setting/data/projection/AiLocationData;->access$getInstance$cp()Lcom/jmgo/setting/data/projection/AiLocationData;

    move-result-object v0

    if-nez v0, :cond_1

    monitor-enter p0

    .line 2
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/data/projection/AiLocationData;->access$getInstance$cp()Lcom/jmgo/setting/data/projection/AiLocationData;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/jmgo/setting/data/projection/AiLocationData;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/jmgo/setting/data/projection/AiLocationData;-><init>(Landroid/content/Context;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sget-object p1, Lcom/jmgo/setting/data/projection/AiLocationData;->Companion:Lcom/jmgo/setting/data/projection/AiLocationData$Companion;

    invoke-static {v0}, Lcom/jmgo/setting/data/projection/AiLocationData;->access$setInstance$cp(Lcom/jmgo/setting/data/projection/AiLocationData;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    :cond_0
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
