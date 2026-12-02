.class final Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$2;
.super Lkotlin/jvm/internal/Lambda;
.source "AiLocationCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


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
        "Lkotlin/jvm/functions/Function2<",
        "Lcom/jmgo/setting/widget/ConfigItem;",
        "Ljava/lang/Boolean;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\n\u00a2\u0006\u0002\u0008\u0006"
    }
    d2 = {
        "<anonymous>",
        "",
        "item",
        "Lcom/jmgo/setting/widget/ConfigItem;",
        "b",
        "",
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

    iput-object p1, p0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$2;->invoke(Lcom/jmgo/setting/widget/ConfigItem;Z)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/jmgo/setting/widget/ConfigItem;Z)V
    .locals 1
    .param p1    # Lcom/jmgo/setting/widget/ConfigItem;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    sget-object p1, Lcom/jmgo/setting/data/projection/AiLocationData;->Companion:Lcom/jmgo/setting/data/projection/AiLocationData$Companion;

    iget-object v0, p0, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg$onViewCreated$2;->this$0:Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/projection/AiLocationData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/projection/AiLocationData;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/data/projection/AiLocationData;->changeAutoTrigger(I)V

    return-void
.end method
