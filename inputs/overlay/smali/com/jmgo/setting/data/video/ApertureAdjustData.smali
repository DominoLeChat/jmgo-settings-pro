.class public final Lcom/jmgo/setting/data/video/ApertureAdjustData;
.super Landroidx/lifecycle/LiveData;
.source "ApertureAdjustData.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/lifecycle/LiveData<",
        "Lcom/jmgo/setting/data/video/ApertureAdjustBean;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\u0018\u0000 \u00132\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0013B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005J\u0008\u0010\u000b\u001a\u00020\u000cH\u0014J\u000e\u0010\r\u001a\u00020\u000c2\u0006\u0010\u000e\u001a\u00020\u000fJ\u000e\u0010\u0010\u001a\u00020\u000c2\u0006\u0010\u0011\u001a\u00020\u000fJ\u0006\u0010\u0012\u001a\u00020\u000cR\u0011\u0010\u0006\u001a\u00020\u0002\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\n\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/jmgo/setting/data/video/ApertureAdjustData;",
        "Landroidx/lifecycle/LiveData;",
        "Lcom/jmgo/setting/data/video/ApertureAdjustBean;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "apertureAdjust",
        "getApertureAdjust",
        "()Lcom/jmgo/setting/data/video/ApertureAdjustBean;",
        "getContext",
        "()Landroid/content/Context;",
        "onActive",
        "",
        "setApertureGear",
        "apertureGear",
        "",
        "setDAper",
        "dAper",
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
.field public static final Companion:Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static volatile instance:Lcom/jmgo/setting/data/video/ApertureAdjustData;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# instance fields
.field private final apertureAdjust:Lcom/jmgo/setting/data/video/ApertureAdjustBean;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final context:Landroid/content/Context;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/data/video/ApertureAdjustData;->Companion:Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Landroidx/lifecycle/LiveData;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/data/video/ApertureAdjustData;->context:Landroid/content/Context;

    .line 2
    invoke-static {p1}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/projector/ApiDlpManager;

    move-result-object p1

    .line 3
    new-instance v0, Lcom/jmgo/setting/data/video/ApertureAdjustBean;

    const-string v1, "apiDlpManager"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p1}, Lcom/jmgo/setting/data/video/ApertureAdjustBean;-><init>(Lcom/jmgo/systemlibrary/projector/ApiDlpManager;)V

    iput-object v0, p0, Lcom/jmgo/setting/data/video/ApertureAdjustData;->apertureAdjust:Lcom/jmgo/setting/data/video/ApertureAdjustBean;

    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lcom/jmgo/setting/data/video/ApertureAdjustData;
    .locals 1

    sget-object v0, Lcom/jmgo/setting/data/video/ApertureAdjustData;->instance:Lcom/jmgo/setting/data/video/ApertureAdjustData;

    return-object v0
.end method

.method public static final synthetic access$setInstance$cp(Lcom/jmgo/setting/data/video/ApertureAdjustData;)V
    .locals 0

    sput-object p0, Lcom/jmgo/setting/data/video/ApertureAdjustData;->instance:Lcom/jmgo/setting/data/video/ApertureAdjustData;

    return-void
.end method


# virtual methods
.method public final getApertureAdjust()Lcom/jmgo/setting/data/video/ApertureAdjustBean;
    .locals 1
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    iget-object v0, p0, Lcom/jmgo/setting/data/video/ApertureAdjustData;->apertureAdjust:Lcom/jmgo/setting/data/video/ApertureAdjustBean;

    return-object v0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 1
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    iget-object v0, p0, Lcom/jmgo/setting/data/video/ApertureAdjustData;->context:Landroid/content/Context;

    return-object v0
.end method

.method protected onActive()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroidx/lifecycle/LiveData;->onActive()V

    .line 2
    iget-object v0, p0, Lcom/jmgo/setting/data/video/ApertureAdjustData;->apertureAdjust:Lcom/jmgo/setting/data/video/ApertureAdjustBean;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/LiveData;->postValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final setApertureGear(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/ApertureAdjustData;->apertureAdjust:Lcom/jmgo/setting/data/video/ApertureAdjustBean;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/ApertureAdjustBean;->setApertureGear(I)V

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/data/video/ApertureAdjustData;->updateUI()V

    return-void
.end method

.method public final setDAper(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/video/ApertureAdjustData;->apertureAdjust:Lcom/jmgo/setting/data/video/ApertureAdjustBean;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/ApertureAdjustBean;->setDAper(I)V

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/data/video/ApertureAdjustData;->updateUI()V

    return-void
.end method

.method public final updateUI()V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/data/video/ApertureAdjustData;->apertureAdjust:Lcom/jmgo/setting/data/video/ApertureAdjustBean;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/LiveData;->postValue(Ljava/lang/Object;)V

    return-void
.end method
