.class public final Lcom/jmgo/setting/data/ImageOverlay;
.super Ljava/lang/Object;
.source "ImageOverlayData.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/data/ImageOverlay$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\n\u0018\u0000 \u00112\u00020\u0001:\u0001\u0011B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R$\u0010\t\u001a\u00020\u00082\u0006\u0010\u0007\u001a\u00020\u00088F@FX\u0086\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\n\u0010\u000b\"\u0004\u0008\u000c\u0010\rR\u001c\u0010\u000e\u001a\u00020\u00088FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000b\"\u0004\u0008\u000f\u0010\rR\u000e\u0010\u0010\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/jmgo/setting/data/ImageOverlay;",
        "",
        "context",
        "Landroid/content/Context;",
        "dlpManager",
        "Lcom/jmgo/systemlibrary/projector/ApiDlpManager;",
        "(Landroid/content/Context;Lcom/jmgo/systemlibrary/projector/ApiDlpManager;)V",
        "value",
        "",
        "imageOverlayDataChange",
        "getImageOverlayDataChange",
        "()Z",
        "setImageOverlayDataChange",
        "(Z)V",
        "isSync",
        "setSync",
        "mImageOverlayDataChange",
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
.field public static final Companion:Lcom/jmgo/setting/data/ImageOverlay$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static final ID_PORTRAIT_SUPPORT:I = 0x430

.field public static final TAG:Ljava/lang/String; = "ImageOverlay"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# instance fields
.field private final context:Landroid/content/Context;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final dlpManager:Lcom/jmgo/systemlibrary/projector/ApiDlpManager;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private isSync:Z

.field private mImageOverlayDataChange:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/data/ImageOverlay$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/data/ImageOverlay$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/data/ImageOverlay;->Companion:Lcom/jmgo/setting/data/ImageOverlay$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/jmgo/systemlibrary/projector/ApiDlpManager;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Lcom/jmgo/systemlibrary/projector/ApiDlpManager;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dlpManager"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/data/ImageOverlay;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/data/ImageOverlay;->dlpManager:Lcom/jmgo/systemlibrary/projector/ApiDlpManager;

    return-void
.end method


# virtual methods
.method public final getImageOverlayDataChange()Z
    .locals 1

    iget-boolean v0, p0, Lcom/jmgo/setting/data/ImageOverlay;->mImageOverlayDataChange:Z

    return v0
.end method

.method public final isSync()Z
    .locals 3

    iget-object v0, p0, Lcom/jmgo/setting/data/ImageOverlay;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "jmgo_projection_sync_enabled"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method public final setImageOverlayDataChange(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/jmgo/setting/data/ImageOverlay;->mImageOverlayDataChange:Z

    return-void
.end method

.method public final setSync(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/jmgo/setting/data/ImageOverlay;->isSync:Z

    return-void
.end method
