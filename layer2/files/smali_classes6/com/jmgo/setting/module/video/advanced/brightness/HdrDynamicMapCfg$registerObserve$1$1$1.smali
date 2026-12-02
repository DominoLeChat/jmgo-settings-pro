.class final Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "HdrDynamicMapCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {}
    d1 = {
        "\u0000\n\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0002\u001a\u00020\u0001*\u00020\u0000H\u008a@"
    }
    d2 = {
        "Lkotlinx/coroutines/CoroutineScope;",
        "",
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
    c = "com.jmgo.setting.module.video.advanced.brightness.HdrDynamicMapCfg$registerObserve$1$1$1"
    f = "HdrDynamicMapCfg.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $it:Lcom/jmgo/setting/data/video/brightness/BrightnessBean;

.field label:I

.field final synthetic this$0:Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;Lcom/jmgo/setting/data/video/brightness/BrightnessBean;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;",
            "Lcom/jmgo/setting/data/video/brightness/BrightnessBean;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;->this$0:Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;

    iput-object p2, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;->$it:Lcom/jmgo/setting/data/video/brightness/BrightnessBean;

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

    new-instance p1, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;->this$0:Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;

    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;->$it:Lcom/jmgo/setting/data/video/brightness/BrightnessBean;

    invoke-direct {p1, v0, v1, p2}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;-><init>(Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;Lcom/jmgo/setting/data/video/brightness/BrightnessBean;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .param p1    # Ljava/lang/Object;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    iget v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;->label:I

    if-nez v0, :cond_2

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;->this$0:Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;->access$getScreenSize$p(Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;->$it:Lcom/jmgo/setting/data/video/brightness/BrightnessBean;

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getScreenSize()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    .line 3
    :goto_0
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;->this$0:Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;->access$getScreenGain$p(Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/jmgo/setting/module/video/advanced/brightness/HdrDynamicMapCfg$registerObserve$1$1$1;->$it:Lcom/jmgo/setting/data/video/brightness/BrightnessBean;

    invoke-virtual {v3}, Lcom/jmgo/setting/data/video/brightness/BrightnessBean;->getScreenGain()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x41200000    # 10.0f

    div-float/2addr v3, v4

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%.1f"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "format(this, *args)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    .line 4
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
