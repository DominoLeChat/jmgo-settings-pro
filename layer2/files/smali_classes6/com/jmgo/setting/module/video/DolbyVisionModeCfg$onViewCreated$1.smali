.class final Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$onViewCreated$1;
.super Lkotlin/jvm/internal/Lambda;
.source "DolbyVisionModeCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;->onViewCreated(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function3<",
        "Ljava/lang/String;",
        "Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H\n\u00a2\u0006\u0002\u0008\u0007"
    }
    d2 = {
        "<anonymous>",
        "",
        "group",
        "",
        "checkedId",
        "",
        "<anonymous parameter 2>",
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
.field final synthetic this$0:Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$onViewCreated$1;->invoke(Ljava/lang/String;II)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Ljava/lang/String;II)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string p3, "group"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "dolby_vision_mode"

    .line 2
    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sparse-switch p2, :sswitch_data_0

    goto :goto_0

    .line 3
    :sswitch_0
    sget-object p1, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    iget-object p2, p0, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;

    invoke-virtual {p2}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object p1

    sget-object p2, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;->DOLBY_VISION_DARK:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->setPictureMode(Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;)V

    goto :goto_0

    .line 4
    :sswitch_1
    sget-object p1, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    iget-object p2, p0, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;

    invoke-virtual {p2}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object p1

    sget-object p2, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;->DOLBY_VISION_BRIGHT:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->setPictureMode(Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;)V

    goto :goto_0

    .line 5
    :sswitch_2
    sget-object p1, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    iget-object p2, p0, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;

    invoke-virtual {p2}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object p1

    sget-object p2, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;->DOLBY_VISION_GAME:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->setPictureMode(Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;)V

    goto :goto_0

    .line 6
    :sswitch_3
    sget-object p1, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    iget-object p2, p0, Lcom/jmgo/setting/module/video/DolbyVisionModeCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/DolbyVisionModeCfg;

    invoke-virtual {p2}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object p1

    sget-object p2, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;->DOLBY_VISION_VIVID:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    invoke-virtual {p1, p2}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->setPictureMode(Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;)V

    :cond_0
    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f0a02bb -> :sswitch_3
        0x7f0a02bd -> :sswitch_1
        0x7f0a02be -> :sswitch_0
        0x7f0a0931 -> :sswitch_2
    .end sparse-switch
.end method
