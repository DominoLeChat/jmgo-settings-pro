.class public final Lcom/jmgo/setting/module/video/VideoPage$onViewCreated$1$3$1;
.super Ljava/lang/Object;
.source "VideoPage.kt"

# interfaces
.implements Lcom/jmgo/setting/widget/CommonDialog$DialogClickListen;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/VideoPage$onViewCreated$1;->invoke(Lcom/jmgo/setting/widget/ConfigItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0008\u0010\u0004\u001a\u00020\u0003H\u0016\u00a8\u0006\u0005"
    }
    d2 = {
        "com/jmgo/setting/module/video/VideoPage$onViewCreated$1$3$1",
        "Lcom/jmgo/setting/widget/CommonDialog$DialogClickListen;",
        "onCancelClick",
        "",
        "onOkClick",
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


# instance fields
.field final synthetic $td:Lcom/jmgo/setting/widget/CommonDialog;

.field final synthetic this$0:Lcom/jmgo/setting/module/video/VideoPage;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/widget/CommonDialog;Lcom/jmgo/setting/module/video/VideoPage;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/video/VideoPage$onViewCreated$1$3$1;->$td:Lcom/jmgo/setting/widget/CommonDialog;

    iput-object p2, p0, Lcom/jmgo/setting/module/video/VideoPage$onViewCreated$1$3$1;->this$0:Lcom/jmgo/setting/module/video/VideoPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelClick()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/module/video/VideoPage$onViewCreated$1$3$1;->$td:Lcom/jmgo/setting/widget/CommonDialog;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget/CommonDialog;->dismiss()V

    .line 2
    sget-object v0, Lcom/jmgo/setting/App;->Companion:Lcom/jmgo/setting/App$Companion;

    invoke-virtual {v0}, Lcom/jmgo/setting/App$Companion;->getContext()Landroid/app/Application;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x6

    invoke-static {v0, v1, v1, v2, v1}, Lcom/jmgo/setting/ConfigParseKt;->startSetting$default(Landroid/app/Application;Ljava/lang/String;Lcom/jmgo/setting/event/value/Entrance;ILjava/lang/Object;)V

    return-void
.end method

.method public onOkClick()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/module/video/VideoPage$onViewCreated$1$3$1;->$td:Lcom/jmgo/setting/widget/CommonDialog;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget/CommonDialog;->dismiss()V

    .line 2
    sget-object v0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    iget-object v1, p0, Lcom/jmgo/setting/module/video/VideoPage$onViewCreated$1$3$1;->this$0:Lcom/jmgo/setting/module/video/VideoPage;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->getPictureModeBean()Lcom/jmgo/setting/data/video/PictureModeBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/PictureModeBean;->getPictureMode()Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    move-result-object v0

    sget-object v1, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;->OFFICEOVERLAP:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 3
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lcom/jmgo/setting/module/video/VideoPage$onViewCreated$1$3$1$onOkClick$1;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/VideoPage$onViewCreated$1$3$1;->this$0:Lcom/jmgo/setting/module/video/VideoPage;

    invoke-direct {v6, v0, v2}, Lcom/jmgo/setting/module/video/VideoPage$onViewCreated$1$3$1$onOkClick$1;-><init>(Lcom/jmgo/setting/module/video/VideoPage;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_0

    .line 4
    :cond_0
    sget-object v0, Lcom/jmgo/setting/data/light/LightData;->Companion:Lcom/jmgo/setting/data/light/LightData$Companion;

    iget-object v1, p0, Lcom/jmgo/setting/module/video/VideoPage$onViewCreated$1$3$1;->this$0:Lcom/jmgo/setting/module/video/VideoPage;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/light/LightData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/light/LightData;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/light/LightData;->changDarkNight(Z)V

    .line 5
    sget-object v0, Lcom/jmgo/setting/App;->Companion:Lcom/jmgo/setting/App$Companion;

    invoke-virtual {v0}, Lcom/jmgo/setting/App$Companion;->getContext()Landroid/app/Application;

    move-result-object v0

    const/4 v1, 0x4

    const-string v3, "android.settings.DLP_LUMINANCE"

    invoke-static {v0, v3, v2, v1, v2}, Lcom/jmgo/setting/ConfigParseKt;->startSetting$default(Landroid/app/Application;Ljava/lang/String;Lcom/jmgo/setting/event/value/Entrance;ILjava/lang/Object;)V

    :goto_0
    return-void
.end method
