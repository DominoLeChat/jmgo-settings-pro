.class public final Lcom/jmgo/setting/data/video/PictureModeLivedata;
.super Landroidx/lifecycle/LiveData;
.source "PictureModeLivedata.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/lifecycle/LiveData<",
        "Lcom/jmgo/setting/data/video/PictureModeBean;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0006\u0018\u0000 $2\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001$B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005J\u000e\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eJ\u000e\u0010\u000f\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eJ\u000e\u0010\u0010\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eJ\u0006\u0010\u0011\u001a\u00020\u0012J\u0008\u0010\u0013\u001a\u00020\u000cH\u0014J\u000e\u0010\u0014\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eJ\u000e\u0010\u0015\u001a\u00020\u000c2\u0006\u0010\u0016\u001a\u00020\u000eJ\u001f\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u00182\u0006\u0010\r\u001a\u00020\u0019H\u0086@\u00f8\u0001\u0000\u00a2\u0006\u0002\u0010\u001aJ\u000e\u0010\u001b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u0019J\u000e\u0010\u001c\u001a\u00020\u000c2\u0006\u0010\u001d\u001a\u00020\u000eJ\u000e\u0010\u001e\u001a\u00020\u000c2\u0006\u0010\u0016\u001a\u00020\u001fJ\u000e\u0010 \u001a\u00020\u000c2\u0006\u0010!\u001a\u00020\u000eJ\u000e\u0010\"\u001a\u00020\u000c2\u0006\u0010\u0016\u001a\u00020\u001fJ\u0006\u0010#\u001a\u00020\u000cR\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0008\u001a\u00020\u0002\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\n\u0082\u0002\u0004\n\u0002\u0008\u0019\u00a8\u0006%"
    }
    d2 = {
        "Lcom/jmgo/setting/data/video/PictureModeLivedata;",
        "Landroidx/lifecycle/LiveData;",
        "Lcom/jmgo/setting/data/video/PictureModeBean;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "getContext",
        "()Landroid/content/Context;",
        "pictureModeBean",
        "getPictureModeBean",
        "()Lcom/jmgo/setting/data/video/PictureModeBean;",
        "changeAiFifa",
        "",
        "mode",
        "",
        "changeAiPictureEngine",
        "changeAntiRainbowMoire",
        "enterGameMode",
        "",
        "onActive",
        "resetPictureMode",
        "setGlobalDimming",
        "value",
        "setPictureAsync",
        "Lkotlinx/coroutines/Deferred;",
        "Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;",
        "(Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "setPictureMode",
        "setScreenGain",
        "enhancement",
        "setScreenGainNew",
        "",
        "setScreenSize",
        "size",
        "setScreenSizeNew",
        "updateUI",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static volatile instance:Lcom/jmgo/setting/data/video/PictureModeLivedata;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# instance fields
.field private final context:Landroid/content/Context;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final pictureModeBean:Lcom/jmgo/setting/data/video/PictureModeBean;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Landroidx/lifecycle/LiveData;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->context:Landroid/content/Context;

    .line 2
    invoke-static {p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    move-result-object v0

    .line 3
    invoke-static {p1}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/projector/ApiDlpManager;

    move-result-object p1

    .line 4
    new-instance v1, Lcom/jmgo/setting/data/video/PictureModeBean;

    const-string v2, "pictureManager"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "apiDlpManager"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v0, p1}, Lcom/jmgo/setting/data/video/PictureModeBean;-><init>(Lcom/jmgo/systemlibrary/tv/ApiPictureManager;Lcom/jmgo/systemlibrary/projector/ApiDlpManager;)V

    iput-object v1, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->pictureModeBean:Lcom/jmgo/setting/data/video/PictureModeBean;

    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lcom/jmgo/setting/data/video/PictureModeLivedata;
    .locals 1

    sget-object v0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->instance:Lcom/jmgo/setting/data/video/PictureModeLivedata;

    return-object v0
.end method

.method public static final synthetic access$setInstance$cp(Lcom/jmgo/setting/data/video/PictureModeLivedata;)V
    .locals 0

    sput-object p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->instance:Lcom/jmgo/setting/data/video/PictureModeLivedata;

    return-void
.end method


# virtual methods
.method public final changeAiFifa(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->pictureModeBean:Lcom/jmgo/setting/data/video/PictureModeBean;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->setAiFIFA(I)V

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->updateUI()V

    return-void
.end method

.method public final changeAiPictureEngine(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->pictureModeBean:Lcom/jmgo/setting/data/video/PictureModeBean;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->setAiPictureEngine(I)V

    .line 2
    sget-object p1, Lcom/jmgo/setting/data/ImageOverlayData;->Companion:Lcom/jmgo/setting/data/ImageOverlayData$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->context:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/ImageOverlayData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/ImageOverlayData;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/ImageOverlayData;->setImageOverlayDataChange(Z)V

    .line 3
    invoke-virtual {p0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->updateUI()V

    return-void
.end method

.method public final changeAntiRainbowMoire(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->pictureModeBean:Lcom/jmgo/setting/data/video/PictureModeBean;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->setAntiRainbowMoire(I)V

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->updateUI()V

    return-void
.end method

.method public final enterGameMode()Z
    .locals 2

    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->showGameAppMenu(I)Z

    move-result v0

    return v0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 1
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->context:Landroid/content/Context;

    return-object v0
.end method

.method public final getPictureModeBean()Lcom/jmgo/setting/data/video/PictureModeBean;
    .locals 1
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->pictureModeBean:Lcom/jmgo/setting/data/video/PictureModeBean;

    return-object v0
.end method

.method protected onActive()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroidx/lifecycle/LiveData;->onActive()V

    .line 2
    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->pictureModeBean:Lcom/jmgo/setting/data/video/PictureModeBean;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/LiveData;->postValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final resetPictureMode(I)V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/tv/ApiPictureManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager;->resetCurrentPictureModeConfig(I)Z

    return-void
.end method

.method public final setGlobalDimming(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->pictureModeBean:Lcom/jmgo/setting/data/video/PictureModeBean;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->setGlobalDimming(I)V

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->updateUI()V

    return-void
.end method

.method public final setPictureAsync(Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1    # Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Lkotlin/coroutines/Continuation;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlinx/coroutines/Deferred<",
            "Ljava/lang/Boolean;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    new-instance v1, Lcom/jmgo/setting/data/video/PictureModeLivedata$setPictureAsync$2;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p0, v2}, Lcom/jmgo/setting/data/video/PictureModeLivedata$setPictureAsync$2;-><init>(Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;Lcom/jmgo/setting/data/video/PictureModeLivedata;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final setPictureMode(Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;)V
    .locals 9
    .param p1    # Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "mode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->pictureModeBean:Lcom/jmgo/setting/data/video/PictureModeBean;

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/PictureModeBean;->getPictureMode()Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    move-result-object v0

    if-eq p1, v0, :cond_0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 2
    new-instance v6, Lcom/jmgo/setting/data/video/PictureModeLivedata$setPictureMode$1;

    invoke-direct {v6, p0, p1}, Lcom/jmgo/setting/data/video/PictureModeLivedata$setPictureMode$1;-><init>(Lcom/jmgo/setting/data/video/PictureModeLivedata;Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;)V

    const/16 v7, 0x1e

    const/4 v8, 0x0

    invoke-static/range {v1 .. v8}, Lkotlin/concurrent/ThreadsKt;->thread$default(ZZLjava/lang/ClassLoader;Ljava/lang/String;ILkotlin/jvm/functions/Function0;ILjava/lang/Object;)Ljava/lang/Thread;

    :cond_0
    return-void
.end method

.method public final setScreenGain(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->pictureModeBean:Lcom/jmgo/setting/data/video/PictureModeBean;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->setScreenGain(I)V

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->updateUI()V

    return-void
.end method

.method public final setScreenGainNew(Ljava/lang/String;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "value"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->pictureModeBean:Lcom/jmgo/setting/data/video/PictureModeBean;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->setScreenGainNew(Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->updateUI()V

    return-void
.end method

.method public final setScreenSize(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->pictureModeBean:Lcom/jmgo/setting/data/video/PictureModeBean;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->setScreenSize(I)V

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->updateUI()V

    return-void
.end method

.method public final setScreenSizeNew(Ljava/lang/String;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "value"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->pictureModeBean:Lcom/jmgo/setting/data/video/PictureModeBean;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->setScreenSizeNew(Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->updateUI()V

    return-void
.end method

.method public final updateUI()V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->pictureModeBean:Lcom/jmgo/setting/data/video/PictureModeBean;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/LiveData;->postValue(Ljava/lang/Object;)V

    return-void
.end method
