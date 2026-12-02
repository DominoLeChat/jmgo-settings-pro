.class public final Lcom/jmgo/setting/mutex/GlobalDimmingMutex;
.super Ljava/lang/Object;
.source "GlobalDimmingMutex.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\tJ\u000e\u0010\n\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\tR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/jmgo/setting/mutex/GlobalDimmingMutex;",
        "",
        "()V",
        "TAG",
        "",
        "supportGlobalDimming",
        "",
        "checkMutex",
        "context",
        "Landroid/content/Context;",
        "checkMutexWithDolbyStatus",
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
.field public static final INSTANCE:Lcom/jmgo/setting/mutex/GlobalDimmingMutex;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "GlobalDimmingMutex"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final supportGlobalDimming:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/jmgo/setting/mutex/GlobalDimmingMutex;

    invoke-direct {v0}, Lcom/jmgo/setting/mutex/GlobalDimmingMutex;-><init>()V

    sput-object v0, Lcom/jmgo/setting/mutex/GlobalDimmingMutex;->INSTANCE:Lcom/jmgo/setting/mutex/GlobalDimmingMutex;

    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseSupportGlobalDimming()Z

    move-result v0

    sput-boolean v0, Lcom/jmgo/setting/mutex/GlobalDimmingMutex;->supportGlobalDimming:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final checkMutex(Landroid/content/Context;)Z
    .locals 5
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-boolean v0, Lcom/jmgo/setting/mutex/GlobalDimmingMutex;->supportGlobalDimming:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->getPictureModeBean()Lcom/jmgo/setting/data/video/PictureModeBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/PictureModeBean;->getGlobalDimming()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const v0, 0x7f110866

    .line 2
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-static {p1, v0, v1, v3, v4}, Lcom/jmgo/setting/utils/ToastSingleton;->show$default(Landroid/content/Context;Ljava/lang/String;IILjava/lang/Object;)V

    return v2

    :cond_0
    return v1
.end method

.method public final checkMutexWithDolbyStatus(Landroid/content/Context;)Z
    .locals 6
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->getPictureModeBean()Lcom/jmgo/setting/data/video/PictureModeBean;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/PictureModeBean;->getDolbyVisionStatus()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gtz v1, :cond_0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/PictureModeBean;->isDolbyVisionPictureMode()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 3
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "inNormalPictureMode = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "GlobalDimmingMutex"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v1, :cond_1

    .line 4
    sget-boolean v1, Lcom/jmgo/setting/mutex/GlobalDimmingMutex;->supportGlobalDimming:Z

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/PictureModeBean;->getGlobalDimming()I

    move-result v0

    if-ne v0, v2, :cond_1

    const v0, 0x7f110866

    .line 5
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    const/4 v4, 0x0

    invoke-static {p1, v0, v3, v1, v4}, Lcom/jmgo/setting/utils/ToastSingleton;->show$default(Landroid/content/Context;Ljava/lang/String;IILjava/lang/Object;)V

    return v2

    :cond_1
    return v3
.end method
