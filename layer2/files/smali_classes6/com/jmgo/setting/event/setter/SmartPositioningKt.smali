.class public final Lcom/jmgo/setting/event/setter/SmartPositioningKt;
.super Ljava/lang/Object;
.source "SmartPositioning.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u001a\u001e\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u0008\u0012\u0004\u0012\u00020\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "data",
        "Lcom/jmgo/setting/event/data/EventData;",
        "Lcom/jmgo/setting/event/UserEvent$AutoSmartPositioning;",
        "status",
        "",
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
.method public static final data(Lcom/jmgo/setting/event/data/EventData;I)Lcom/jmgo/setting/event/data/EventData;
    .locals 1
    .param p0    # Lcom/jmgo/setting/event/data/EventData;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/jmgo/setting/event/data/EventData<",
            "Lcom/jmgo/setting/event/UserEvent$AutoSmartPositioning;",
            ">;I)",
            "Lcom/jmgo/setting/event/data/EventData<",
            "Lcom/jmgo/setting/event/UserEvent$AutoSmartPositioning;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jmgo/setting/event/data/EventData;->getUserData()Lcom/jmgo/setting/event/data/EventData$DataWrapper;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/event/data/EventData$DataWrapper;->setVInt1(Ljava/lang/Number;)V

    return-object p0
.end method
