.class final Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$1;
.super Lkotlin/jvm/internal/Lambda;
.source "AiLocationCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;->onViewCreated(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/jmgo/setting/widget/ConfigItem;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Lcom/jmgo/setting/widget/ConfigItem;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x7,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$1;->invoke(Lcom/jmgo/setting/widget/ConfigItem;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 2
    .param p1    # Lcom/jmgo/setting/widget/ConfigItem;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseAIAlign()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f1102a5

    invoke-static {p1, v0}, Lcom/jmgo/setting/ConfigParseKt;->showToast(Landroid/content/Context;I)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$1$1;

    iget-object v1, p0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$1$1;-><init>(Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;)V

    invoke-static {p1, v0}, Lcom/jmgo/setting/utils/ServicesExtKt;->checkLowLatencySupport(Landroid/content/Context;Lkotlin/jvm/functions/Function0;)V

    :goto_0
    return-void
.end method
