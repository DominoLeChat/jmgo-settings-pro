.class public final Lcom/jmgo/setting/data/PortraitModeData;
.super Lcom/jmgo/setting/base/BaseLiveData;
.source "PortraitModeData.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/data/PortraitModeData$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/jmgo/setting/base/BaseLiveData<",
        "Lcom/jmgo/setting/data/PortraitData;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0018\u0000 \u000c2\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u000cB\u000f\u0008\u0012\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ\u0006\u0010\n\u001a\u00020\u000b\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/jmgo/setting/data/PortraitModeData;",
        "Lcom/jmgo/setting/base/BaseLiveData;",
        "Lcom/jmgo/setting/data/PortraitData;",
        "application",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "changeAllowGoPortrait",
        "",
        "value",
        "",
        "isPortraitMode",
        "",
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
.field public static final Companion:Lcom/jmgo/setting/data/PortraitModeData$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static volatile instance:Lcom/jmgo/setting/data/PortraitModeData;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/data/PortraitModeData$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/data/PortraitModeData$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/data/PortraitModeData;->Companion:Lcom/jmgo/setting/data/PortraitModeData$Companion;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Lcom/jmgo/setting/base/BaseLiveData;-><init>()V

    .line 2
    new-instance v0, Lcom/jmgo/setting/data/PortraitData;

    invoke-static {p1}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/projector/ApiDlpManager;

    move-result-object v1

    const-string v2, "getInstance(application)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p1, v1}, Lcom/jmgo/setting/data/PortraitData;-><init>(Landroid/content/Context;Lcom/jmgo/systemlibrary/projector/ApiDlpManager;)V

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/base/BaseLiveData;->setData(Ljava/lang/Object;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/jmgo/setting/data/PortraitModeData;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lcom/jmgo/setting/data/PortraitModeData;
    .locals 1

    sget-object v0, Lcom/jmgo/setting/data/PortraitModeData;->instance:Lcom/jmgo/setting/data/PortraitModeData;

    return-object v0
.end method

.method public static final synthetic access$setInstance$cp(Lcom/jmgo/setting/data/PortraitModeData;)V
    .locals 0

    sput-object p0, Lcom/jmgo/setting/data/PortraitModeData;->instance:Lcom/jmgo/setting/data/PortraitModeData;

    return-void
.end method


# virtual methods
.method public final changeAllowGoPortrait(I)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/data/PortraitData;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/PortraitData;->setAllowGoPortrait(I)V

    .line 2
    :goto_0
    invoke-virtual {p0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/lifecycle/LiveData;->postValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final isPortraitMode()Z
    .locals 4

    invoke-virtual {p0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/data/PortraitData;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/PortraitData;->getPortraitMode()I

    move-result v0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/data/PortraitData;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/jmgo/setting/data/PortraitData;->getPortraitMode()I

    move-result v0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :cond_3
    :goto_2
    return v1
.end method
