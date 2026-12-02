.class public final Lcom/jmgo/setting/event/setter/DuvAdjustKt;
.super Ljava/lang/Object;
.source "DuvAdjust.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u001a&\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u0008\u0012\u0004\u0012\u00020\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0004\u00a8\u0006\u0006"
    }
    d2 = {
        "param",
        "Lcom/jmgo/setting/event/data/EventData;",
        "Lcom/jmgo/setting/event/UserEvent$DuvAdjust;",
        "colorTemp",
        "",
        "duv",
        "app_release"
    }
    k = 0x2
    mv = {
        0x1,
        0x7,
        0x1
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final param(Lcom/jmgo/setting/event/data/EventData;Ljava/lang/String;Ljava/lang/String;)Lcom/jmgo/setting/event/data/EventData;
    .locals 1
    .param p0    # Lcom/jmgo/setting/event/data/EventData;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/jmgo/setting/event/data/EventData<",
            "Lcom/jmgo/setting/event/UserEvent$DuvAdjust;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/jmgo/setting/event/data/EventData<",
            "Lcom/jmgo/setting/event/UserEvent$DuvAdjust;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "colorTemp"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "duv"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/jmgo/setting/event/data/EventData;->getUserData()Lcom/jmgo/setting/event/data/EventData$DataWrapper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/event/data/EventData$DataWrapper;->setVStr1(Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/event/data/EventData;->getUserData()Lcom/jmgo/setting/event/data/EventData$DataWrapper;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/event/data/EventData$DataWrapper;->setVStr2(Ljava/lang/String;)V

    return-object p0
.end method
