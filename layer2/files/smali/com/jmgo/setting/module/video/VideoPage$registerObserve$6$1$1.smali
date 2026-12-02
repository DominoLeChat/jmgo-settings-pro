.class final Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VideoPage.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Ljava/lang/String;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {}
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0010\u0003\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001*\u00020\u0000H\u008a@"
    }
    d2 = {
        "Lkotlinx/coroutines/CoroutineScope;",
        "",
        "kotlin.jvm.PlatformType",
        "<anonymous>"
    }
    k = 0x3
    mv = {
        0x1,
        0x7,
        0x1
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.jmgo.setting.module.video.VideoPage$registerObserve$6$1$1"
    f = "VideoPage.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $it:Lcom/jmgo/setting/data/video/ThreeDBean;

.field label:I

.field final synthetic this$0:Lcom/jmgo/setting/module/video/VideoPage;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/data/video/ThreeDBean;Lcom/jmgo/setting/module/video/VideoPage;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/jmgo/setting/data/video/ThreeDBean;",
            "Lcom/jmgo/setting/module/video/VideoPage;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;->$it:Lcom/jmgo/setting/data/video/ThreeDBean;

    iput-object p2, p0, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;->this$0:Lcom/jmgo/setting/module/video/VideoPage;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
    .param p1    # Ljava/lang/Object;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .param p2    # Lkotlin/coroutines/Continuation;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    new-instance p1, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;->$it:Lcom/jmgo/setting/data/video/ThreeDBean;

    iget-object v1, p0, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;->this$0:Lcom/jmgo/setting/module/video/VideoPage;

    invoke-direct {p1, v0, v1, p2}, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;-><init>(Lcom/jmgo/setting/data/video/ThreeDBean;Lcom/jmgo/setting/module/video/VideoPage;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .param p1    # Lkotlinx/coroutines/CoroutineScope;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Lkotlin/coroutines/Continuation;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1    # Ljava/lang/Object;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    iget v0, p0, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;->label:I

    if-nez v0, :cond_4

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;->$it:Lcom/jmgo/setting/data/video/ThreeDBean;

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/ThreeDBean;->getThreeDimensionType()Lcom/jmgo/systemlibrary/tv/ApiTVManager$SYS_ENUM_3D_MODE;

    move-result-object p1

    sget-object v0, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    const v1, 0x7f1106a3

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    .line 3
    iget-object p1, p0, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;->this$0:Lcom/jmgo/setting/module/video/VideoPage;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;->this$0:Lcom/jmgo/setting/module/video/VideoPage;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f1106a1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 5
    :cond_1
    iget-object p1, p0, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;->this$0:Lcom/jmgo/setting/module/video/VideoPage;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f1106c4

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 6
    :cond_2
    iget-object p1, p0, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;->this$0:Lcom/jmgo/setting/module/video/VideoPage;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f1106ad

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 7
    :cond_3
    iget-object p1, p0, Lcom/jmgo/setting/module/video/VideoPage$registerObserve$6$1$1;->this$0:Lcom/jmgo/setting/module/video/VideoPage;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1

    .line 8
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
