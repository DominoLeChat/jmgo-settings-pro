.class public final Lcom/jmgo/setting/data/ImageOverlayData;
.super Lcom/jmgo/setting/base/BaseLiveData;
.source "ImageOverlayData.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/data/ImageOverlayData$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/jmgo/setting/base/BaseLiveData<",
        "Lcom/jmgo/setting/data/ImageOverlay;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0008\u0018\u0000 \u001b2\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u001bB\u000f\u0008\u0012\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005J\u0006\u0010\r\u001a\u00020\u000eJ\u0006\u0010\u000f\u001a\u00020\u0010J\u0006\u0010\u0011\u001a\u00020\u0010J\u000e\u0010\u0012\u001a\u00020\u00102\u0006\u0010\u0013\u001a\u00020\u0014J\u0006\u0010\u0015\u001a\u00020\u0010J\u000e\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u0017\u001a\u00020\u0010J\u0006\u0010\u0018\u001a\u00020\u000eJ\u000e\u0010\u0019\u001a\u00020\u000e2\u0006\u0010\u001a\u001a\u00020\u0010R\u000e\u0010\u0006\u001a\u00020\u0004X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/jmgo/setting/data/ImageOverlayData;",
        "Lcom/jmgo/setting/base/BaseLiveData;",
        "Lcom/jmgo/setting/data/ImageOverlay;",
        "application",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "context",
        "mDisplayControlCallback",
        "Lcom/jmgo/projectionsync/IProjectionDisplayControlCallback;",
        "mService",
        "Lcom/jmgo/projectionsync/IProjectionSyncService;",
        "mSettingsSyncCallback",
        "Lcom/jmgo/projectionsync/IProjectionSettingsSyncCallback;",
        "exitImageOverlay",
        "",
        "isImageOverlaping",
        "",
        "isImageOverlayDataChange",
        "isImageOverlayPeer",
        "address",
        "",
        "isSupportSync",
        "onSettingsHide",
        "dataChange",
        "onSettingsShow",
        "setImageOverlayDataChange",
        "value",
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
.field public static final Companion:Lcom/jmgo/setting/data/ImageOverlayData$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final PKG_SYNC_SERVICE:Ljava/lang/String; = "com.jmgo.projectionsync"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "ImageOverlayData"
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static volatile instance:Lcom/jmgo/setting/data/ImageOverlayData;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# instance fields
.field private context:Landroid/content/Context;

.field private final mDisplayControlCallback:Lcom/jmgo/projectionsync/IProjectionDisplayControlCallback;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private mService:Lcom/jmgo/projectionsync/IProjectionSyncService;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private final mSettingsSyncCallback:Lcom/jmgo/projectionsync/IProjectionSettingsSyncCallback;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/data/ImageOverlayData$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/data/ImageOverlayData$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/data/ImageOverlayData;->Companion:Lcom/jmgo/setting/data/ImageOverlayData$Companion;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 6

    .line 1
    invoke-direct {p0}, Lcom/jmgo/setting/base/BaseLiveData;-><init>()V

    .line 2
    new-instance v0, Lcom/jmgo/setting/data/ImageOverlayData$mSettingsSyncCallback$1;

    invoke-direct {v0}, Lcom/jmgo/setting/data/ImageOverlayData$mSettingsSyncCallback$1;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/data/ImageOverlayData;->mSettingsSyncCallback:Lcom/jmgo/projectionsync/IProjectionSettingsSyncCallback;

    .line 3
    new-instance v0, Lcom/jmgo/setting/data/ImageOverlayData$mDisplayControlCallback$1;

    invoke-direct {v0}, Lcom/jmgo/setting/data/ImageOverlayData$mDisplayControlCallback$1;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/data/ImageOverlayData;->mDisplayControlCallback:Lcom/jmgo/projectionsync/IProjectionDisplayControlCallback;

    .line 4
    iput-object p1, p0, Lcom/jmgo/setting/data/ImageOverlayData;->context:Landroid/content/Context;

    .line 5
    new-instance v0, Lcom/jmgo/setting/data/ImageOverlay;

    invoke-static {p1}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/projector/ApiDlpManager;

    move-result-object v1

    const-string v2, "getInstance(application)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p1, v1}, Lcom/jmgo/setting/data/ImageOverlay;-><init>(Landroid/content/Context;Lcom/jmgo/systemlibrary/projector/ApiDlpManager;)V

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/base/BaseLiveData;->setData(Ljava/lang/Object;)V

    .line 6
    sget-object v0, Lcom/jmgo/setting/utils/PackageHelper;->INSTANCE:Lcom/jmgo/setting/utils/PackageHelper;

    const-string v1, "com.jmgo.projectionsync"

    invoke-virtual {v0, p1, v1}, Lcom/jmgo/setting/utils/PackageHelper;->isAppInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 7
    :try_start_0
    sget-object v0, Lkotlinx/coroutines/GlobalScope;->INSTANCE:Lkotlinx/coroutines/GlobalScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    const/4 v2, 0x0

    new-instance v3, Lcom/jmgo/setting/data/ImageOverlayData$1;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lcom/jmgo/setting/data/ImageOverlayData$1;-><init>(Lcom/jmgo/setting/data/ImageOverlayData;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "e = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ImageOverlayData"

    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/jmgo/setting/data/ImageOverlayData;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lcom/jmgo/setting/data/ImageOverlayData;
    .locals 1

    sget-object v0, Lcom/jmgo/setting/data/ImageOverlayData;->instance:Lcom/jmgo/setting/data/ImageOverlayData;

    return-object v0
.end method

.method public static final synthetic access$setInstance$cp(Lcom/jmgo/setting/data/ImageOverlayData;)V
    .locals 0

    sput-object p0, Lcom/jmgo/setting/data/ImageOverlayData;->instance:Lcom/jmgo/setting/data/ImageOverlayData;

    return-void
.end method

.method public static final synthetic access$setMService$p(Lcom/jmgo/setting/data/ImageOverlayData;Lcom/jmgo/projectionsync/IProjectionSyncService;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/data/ImageOverlayData;->mService:Lcom/jmgo/projectionsync/IProjectionSyncService;

    return-void
.end method


# virtual methods
.method public final exitImageOverlay()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/data/ImageOverlayData;->mService:Lcom/jmgo/projectionsync/IProjectionSyncService;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/jmgo/projectionsync/IProjectionSyncService;->exitImageOverlayMode()I

    goto :goto_0

    :cond_0
    const-string v0, "ImageOverlayData"

    const-string v1, "mService == null , exitProjectionMode error"

    .line 2
    invoke-static {v0, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final isImageOverlaping()Z
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/data/ImageOverlayData;->mService:Lcom/jmgo/projectionsync/IProjectionSyncService;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/jmgo/projectionsync/IProjectionSyncService;->isImageOverlayEnabled()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final isImageOverlayDataChange()Z
    .locals 3

    invoke-virtual {p0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/data/ImageOverlay;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/ImageOverlay;->getImageOverlayDataChange()Z

    move-result v0

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final isImageOverlayPeer(Ljava/lang/String;)Z
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "address"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jmgo/setting/data/ImageOverlayData;->mService:Lcom/jmgo/projectionsync/IProjectionSyncService;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->isImageOverlayPeer(Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final isSupportSync()Z
    .locals 3

    .line 1
    sget-object v0, Lcom/jmgo/setting/utils/PackageHelper;->INSTANCE:Lcom/jmgo/setting/utils/PackageHelper;

    iget-object v1, p0, Lcom/jmgo/setting/data/ImageOverlayData;->context:Landroid/content/Context;

    if-nez v1, :cond_0

    const-string v1, "context"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_0
    const-string v2, "com.jmgo.projectionsync"

    invoke-virtual {v0, v1, v2}, Lcom/jmgo/setting/utils/PackageHelper;->isAppInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "supportSync = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ImageOverlayData"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final onSettingsHide(Z)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/jmgo/setting/data/ImageOverlayData;->isImageOverlaping()Z

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSettingsHide isImageOverlaping = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ImageOverlayData"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 3
    invoke-virtual {p0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jmgo/setting/data/ImageOverlay;

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/jmgo/setting/data/ImageOverlay;->isSync()Z

    move-result p1

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    const-string p1, "image overlap sync data"

    .line 4
    invoke-static {v2, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    iget-object p1, p0, Lcom/jmgo/setting/data/ImageOverlayData;->mService:Lcom/jmgo/projectionsync/IProjectionSyncService;

    if-eqz p1, :cond_1

    iget-object v1, p0, Lcom/jmgo/setting/data/ImageOverlayData;->mSettingsSyncCallback:Lcom/jmgo/projectionsync/IProjectionSettingsSyncCallback;

    invoke-interface {p1, v1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->syncCurrentSettings(Lcom/jmgo/projectionsync/IProjectionSettingsSyncCallback;)J

    goto :goto_1

    :cond_1
    const-string p1, "mService == null , not Sync data"

    .line 6
    invoke-static {v2, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/jmgo/setting/data/ImageOverlayData;->mService:Lcom/jmgo/projectionsync/IProjectionSyncService;

    if-eqz p1, :cond_3

    iget-object v1, p0, Lcom/jmgo/setting/data/ImageOverlayData;->mDisplayControlCallback:Lcom/jmgo/projectionsync/IProjectionDisplayControlCallback;

    invoke-interface {p1, v0, v1}, Lcom/jmgo/projectionsync/IProjectionSyncService;->setPeerDisplaySuppressed(ZLcom/jmgo/projectionsync/IProjectionDisplayControlCallback;)J

    goto :goto_2

    :cond_3
    const-string p1, "mService == null , not open light"

    .line 8
    invoke-static {v2, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_2
    return-void
.end method

.method public final onSettingsShow()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/jmgo/setting/data/ImageOverlayData;->isImageOverlaping()Z

    move-result v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSettingsShow isImageOverlaping = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ImageOverlayData"

    invoke-static {v2, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_1

    .line 3
    iget-object v0, p0, Lcom/jmgo/setting/data/ImageOverlayData;->mService:Lcom/jmgo/projectionsync/IProjectionSyncService;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/jmgo/setting/data/ImageOverlayData;->mDisplayControlCallback:Lcom/jmgo/projectionsync/IProjectionDisplayControlCallback;

    invoke-interface {v0, v1, v2}, Lcom/jmgo/projectionsync/IProjectionSyncService;->setPeerDisplaySuppressed(ZLcom/jmgo/projectionsync/IProjectionDisplayControlCallback;)J

    goto :goto_0

    :cond_0
    const-string v0, "mService == null , not close light"

    .line 4
    invoke-static {v2, v0}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final setImageOverlayDataChange(Z)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/data/ImageOverlay;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/ImageOverlay;->setImageOverlayDataChange(Z)V

    .line 2
    :goto_0
    invoke-virtual {p0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/lifecycle/LiveData;->postValue(Ljava/lang/Object;)V

    return-void
.end method
