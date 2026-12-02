.class public final Lcom/jmgo/setting/data/projection/AiLocationData;
.super Lcom/jmgo/setting/base/BaseLiveData;
.source "AiLocationData.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/data/projection/AiLocationData$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/jmgo/setting/base/BaseLiveData<",
        "Lcom/jmgo/setting/data/projection/AiLocationBean;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0018\u0000 \r2\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\rB\u000f\u0008\u0002\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ\u000e\u0010\n\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u000bJ\u000e\u0010\u000c\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u000b\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/jmgo/setting/data/projection/AiLocationData;",
        "Lcom/jmgo/setting/base/BaseLiveData;",
        "Lcom/jmgo/setting/data/projection/AiLocationBean;",
        "application",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "changeAutoTrigger",
        "",
        "value",
        "",
        "setAlign",
        "",
        "setChanged",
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
.field public static final Companion:Lcom/jmgo/setting/data/projection/AiLocationData$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static volatile instance:Lcom/jmgo/setting/data/projection/AiLocationData;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/data/projection/AiLocationData$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/data/projection/AiLocationData$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/data/projection/AiLocationData;->Companion:Lcom/jmgo/setting/data/projection/AiLocationData$Companion;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Lcom/jmgo/setting/base/BaseLiveData;-><init>()V

    .line 2
    new-instance v0, Lcom/jmgo/setting/data/projection/AiLocationBean;

    invoke-static {p1}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/projector/ApiDlpManager;

    move-result-object p1

    const-string v1, "getInstance(application)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p1}, Lcom/jmgo/setting/data/projection/AiLocationBean;-><init>(Lcom/jmgo/systemlibrary/projector/ApiDlpManager;)V

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/base/BaseLiveData;->setData(Ljava/lang/Object;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/jmgo/setting/data/projection/AiLocationData;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lcom/jmgo/setting/data/projection/AiLocationData;
    .locals 1

    sget-object v0, Lcom/jmgo/setting/data/projection/AiLocationData;->instance:Lcom/jmgo/setting/data/projection/AiLocationData;

    return-object v0
.end method

.method public static final synthetic access$setInstance$cp(Lcom/jmgo/setting/data/projection/AiLocationData;)V
    .locals 0

    sput-object p0, Lcom/jmgo/setting/data/projection/AiLocationData;->instance:Lcom/jmgo/setting/data/projection/AiLocationData;

    return-void
.end method


# virtual methods
.method public final changeAutoTrigger(I)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/data/projection/AiLocationBean;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/projection/AiLocationBean;->setAutoTrigger(I)V

    .line 2
    :goto_0
    sget-object v0, Lcom/jmgo/setting/event/UserEvent$AutoSmartPositioning;->INSTANCE:Lcom/jmgo/setting/event/UserEvent$AutoSmartPositioning;

    invoke-static {v0}, Lcom/jmgo/setting/event/UserEventKt;->create(Lcom/jmgo/setting/event/UserEvent;)Lcom/jmgo/setting/event/data/EventData;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/jmgo/setting/event/setter/SmartPositioningKt;->data(Lcom/jmgo/setting/event/data/EventData;I)Lcom/jmgo/setting/event/data/EventData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/event/data/EventData;->sendEvent()Z

    .line 3
    invoke-virtual {p0}, Lcom/jmgo/setting/base/BaseLiveData;->updateUI()V

    return-void
.end method

.method public final setAlign(Z)V
    .locals 1

    invoke-virtual {p0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/data/projection/AiLocationBean;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/projection/AiLocationBean;->setAlign(Z)V

    :goto_0
    return-void
.end method

.method public final setChanged(Z)V
    .locals 1

    invoke-virtual {p0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/data/projection/AiLocationBean;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/projection/AiLocationBean;->setHasChange(Z)V

    :goto_0
    return-void
.end method
